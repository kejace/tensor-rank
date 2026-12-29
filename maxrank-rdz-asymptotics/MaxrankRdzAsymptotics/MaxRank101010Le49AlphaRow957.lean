module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized957 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r9 col / rDen col % 65536) + 1210461373974876249313504 * (r495 col / rDen col % 65536) + 1208358038995687106829544 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r19 col / rDen col % 65536) + 1155745508365756746875392 * (r505 col / rDen col % 65536) + 946151193936237972789760 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r29 col / rDen col % 65536) + 1227613534538239865218731 * (r515 col / rDen col % 65536) + 1183833429111613532805021 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r39 col / rDen col % 65536) + 1214249229322557690916748 * (r525 col / rDen col % 65536) + 1230087926371877346877130 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r49 col / rDen col % 65536) + 1153541872057451238091148 * (r535 col / rDen col % 65536) + 1197348959165277411474036 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r59 col / rDen col % 65536) + 1223626616217265343614348 * (r545 col / rDen col % 65536) + 1189740684160070713216601 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r69 col / rDen col % 65536) + 1042661117372352272538426 * (r555 col / rDen col % 65536) + 1293870169409138103337286 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r79 col / rDen col % 65536) + 1366728147294352361977756 * (r565 col / rDen col % 65536) + 1083634049437595903038540 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r89 col / rDen col % 65536) + 1199454837671108077422256 * (r575 col / rDen col % 65536) + 1189866874792049723305648 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r99 col / rDen col % 65536) + 1211869690599270738877312 * (r585 col / rDen col % 65536) + 1211236508044283120453632 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r109 col / rDen col % 65536) + 1060117273947880722286318 * (r595 col / rDen col % 65536) + 1677554933118043753742376 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r119 col / rDen col % 65536) + 1142327072403250459785221 * (r605 col / rDen col % 65536) + 1235147984183734625322616 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r129 col / rDen col % 65536) + 1220185442738555202626392 * (r615 col / rDen col % 65536) + 1210076975862649188678348 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r139 col / rDen col % 65536) + 1196849165118283013835104 * (r625 col / rDen col % 65536) + 1221854605232046034922448 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r149 col / rDen col % 65536) + 1071350866008946434021627 * (r635 col / rDen col % 65536) + 1243329757127327222642984 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r159 col / rDen col % 65536) + 1216357371841367453184183 * (r645 col / rDen col % 65536) + 1213712429072594542885742 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r169 col / rDen col % 65536) + 1057832066639939080585984 * (r655 col / rDen col % 65536) + 1185102914181166906521112 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r179 col / rDen col % 65536) + 1227371523292261034950744 * (r665 col / rDen col % 65536) + 1217290275540113920713264 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r189 col / rDen col % 65536) + 1386439399996667169856810 * (r675 col / rDen col % 65536) + 1237746217397403992016176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r199 col / rDen col % 65536) + 1427318221298091816033188 * (r685 col / rDen col % 65536) + 1239706160501621755167392 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r209 col / rDen col % 65536) + 1204542913072876677460412 * (r695 col / rDen col % 65536) + 1225227725080142668105601 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r219 col / rDen col % 65536) + 1346652227265665275458308 * (r705 col / rDen col % 65536) + 1191153138827582453289278 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r229 col / rDen col % 65536) + 1194004776766362104019652 * (r715 col / rDen col % 65536) + 1353938340930232872864619 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r239 col / rDen col % 65536) + 1385238853229408618742811 * (r725 col / rDen col % 65536) + 1257746588917620929377916 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r249 col / rDen col % 65536) + 1443587647029473245483557 * (r735 col / rDen col % 65536) + 1191894299149790871362679 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r259 col / rDen col % 65536) + 1240913427674256275452309 * (r745 col / rDen col % 65536) + 1282474175833258566107908 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r269 col / rDen col % 65536) + 1175850410379297193255936 * (r755 col / rDen col % 65536) + 1098242710915932270660276 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r279 col / rDen col % 65536) + 1115286244528087891270144 * (r765 col / rDen col % 65536) + 1308215653327881993800704 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r289 col / rDen col % 65536) + 1231910788720147778297447 * (r775 col / rDen col % 65536) + 1575553751897992354072849 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r299 col / rDen col % 65536) + 1174769366973144406690638 * (r785 col / rDen col % 65536) + 1229750752592194678671614 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r309 col / rDen col % 65536) + 1308253415123296492200424 * (r795 col / rDen col % 65536) + 1194136536571754365681144 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r319 col / rDen col % 65536) + 1207598902682498606522464 * (r805 col / rDen col % 65536) + 1196050170022120498882944 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r329 col / rDen col % 65536) + 1200853779852092623243401 * (r815 col / rDen col % 65536) + 1246688516344553954495835 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r339 col / rDen col % 65536) + 1204281323191475043846048 * (r825 col / rDen col % 65536) + 1206936780682244075677280 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r349 col / rDen col % 65536) + 1200199140929012419992731 * (r835 col / rDen col % 65536) + 1077840759157686271425276 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r359 col / rDen col % 65536) + 1138061568192080827532656 * (r845 col / rDen col % 65536) + 1032554034047145729932176 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r369 col / rDen col % 65536) + 1533582119107347574151488 * (r855 col / rDen col % 65536) + 1527964073108950103537152 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r379 col / rDen col % 65536) + 1320157406517519644026924 * (r865 col / rDen col % 65536) + 1154542869640921845428732 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r389 col / rDen col % 65536) + 1186914206784926126574726 * (r875 col / rDen col % 65536) + 1244236598162377025969642 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r399 col / rDen col % 65536) + 1286009261232524514198418 * (r885 col / rDen col % 65536) + 1262510153617027544999584 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r409 col / rDen col % 65536) + 1236996186899926387539872 * (r895 col / rDen col % 65536) + 1141374191904724716536864 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r419 col / rDen col % 65536) + 1280904828080014776927426 * (r905 col / rDen col % 65536) + 1369424809085846811435576 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r429 col / rDen col % 65536) + 1314941287851704079717616 * (r915 col / rDen col % 65536) + 1198218056551104125220856 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r439 col / rDen col % 65536) + 1204092801145046418831072 * (r925 col / rDen col % 65536) + 1201459626423739883347264 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r449 col / rDen col % 65536) + 1140229151904435281312191 * (r935 col / rDen col % 65536) + 1209306570735509498134541 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r459 col / rDen col % 65536) + 1239424422589915982584061 * (r945 col / rDen col % 65536) + 1137581656889951599854949 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r469 col / rDen col % 65536) + 1175365241064169129124076 * (r955 col / rDen col % 65536) + 1319111790794390537650276 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r479 col / rDen col % 65536) + 1269789467277951662992500 * (r965 col / rDen col % 65536) + 1157712243996910271748782 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r489 col / rDen col % 65536) + 1196096138758900923694041 * (r975 col / rDen col % 65536) + 1212651348305650662802047 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178925267562111976150166924 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_957 (col : Nat) : specialized957 col = jrNat 957 col := by
  rfl

def alphaSpecial957 (b : Nat) : Nat :=
  sumNat (fun j => (specialized957 (20*b+j) - if 957 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_957 (b : Nat) : alphaPart 957 b = alphaSpecial957 b := by
  unfold alphaPart alphaSpecial957
  simp only [specialized_correct_957]

theorem alpha_part_957_0 : alphaPart 957 0 = 6889906979871863354303414 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_1 : alphaPart 957 1 = 5896889307215150594152050 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_2 : alphaPart 957 2 = 7811807092060316577175321 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_3 : alphaPart 957 3 = 5945392922783837573949127 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_4 : alphaPart 957 4 = 4232213371209404432485678 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_5 : alphaPart 957 5 = 5620489243768027551930283 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_6 : alphaPart 957 6 = 7000511539525809475559867 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_7 : alphaPart 957 7 = 5711889831656530379547398 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_8 : alphaPart 957 8 = 6926207776510122548699028 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_9 : alphaPart 957 9 = 5055285939067345710408784 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_10 : alphaPart 957 10 = 5933731823440423026186073 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_11 : alphaPart 957 11 = 6050479704776175356947219 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_12 : alphaPart 957 12 = 5929876718904942189194351 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_13 : alphaPart 957 13 = 5734414603479339535205397 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_14 : alphaPart 957 14 = 6823836795428543604337497 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_15 : alphaPart 957 15 = 4846816856056940831935523 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_16 : alphaPart 957 16 = 4696529647587447367380916 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_17 : alphaPart 957 17 = 6322424107967919282866382 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_18 : alphaPart 957 18 = 6175507981216347940080506 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_19 : alphaPart 957 19 = 5491639070099598068984868 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_20 : alphaPart 957 20 = 6758789206292270451263563 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_21 : alphaPart 957 21 = 4492949237702479408751965 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_22 : alphaPart 957 22 = 4939252298322245392781469 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_23 : alphaPart 957 23 = 4875386725268260308048846 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_24 : alphaPart 957 24 = 4938390746690748455360712 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_25 : alphaPart 957 25 = 6438835798308929174094643 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_26 : alphaPart 957 26 = 7003064053905405766857836 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_27 : alphaPart 957 27 = 6145948376890117178804883 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_28 : alphaPart 957 28 = 6140144651793984711583150 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_29 : alphaPart 957 29 = 5677162089794004390556431 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_30 : alphaPart 957 30 = 5905081257975899533178947 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_31 : alphaPart 957 31 = 6472620816477765956394058 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_32 : alphaPart 957 32 = 4165949482462774984806384 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_33 : alphaPart 957 33 = 4663444956948278174052681 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_34 : alphaPart 957 34 = 6203531055063583083850382 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_35 : alphaPart 957 35 = 5411911837064106515526418 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_36 : alphaPart 957 36 = 4110052308848973103515943 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_37 : alphaPart 957 37 = 5769512922551093443384159 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_38 : alphaPart 957 38 = 5537078950036651879047352 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_39 : alphaPart 957 39 = 5494624664862569288554394 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_40 : alphaPart 957 40 = 7047364432605240470465908 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_41 : alphaPart 957 41 = 6676120515786103785331232 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_42 : alphaPart 957 42 = 5172508580051139019870009 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_43 : alphaPart 957 43 = 5933790074735492036714198 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_44 : alphaPart 957 44 = 6217886089872322342435222 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_45 : alphaPart 957 45 = 4546732476264776060423495 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_46 : alphaPart 957 46 = 5804134898434331788912992 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_47 : alphaPart 957 47 = 4945554350100706775544297 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_48 : alphaPart 957 48 = 6652864396577729022985991 := by
  rw [alpha_special_eq_957]
  decide +kernel
theorem alpha_part_957_49 : alphaPart 957 49 = 6365742376668446493295262 := by
  rw [alpha_special_eq_957]
  decide +kernel

def alphaValues957 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6889906979871863354303414 else (if b < 2 then 5896889307215150594152050 else 7811807092060316577175321)) else (if b < 4 then 5945392922783837573949127 else (if b < 5 then 4232213371209404432485678 else 5620489243768027551930283))) else (if b < 9 then (if b < 7 then 7000511539525809475559867 else (if b < 8 then 5711889831656530379547398 else 6926207776510122548699028)) else (if b < 10 then 5055285939067345710408784 else (if b < 11 then 5933731823440423026186073 else 6050479704776175356947219)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5929876718904942189194351 else (if b < 14 then 5734414603479339535205397 else 6823836795428543604337497)) else (if b < 16 then 4846816856056940831935523 else (if b < 17 then 4696529647587447367380916 else 6322424107967919282866382))) else (if b < 21 then (if b < 19 then 6175507981216347940080506 else (if b < 20 then 5491639070099598068984868 else 6758789206292270451263563)) else (if b < 23 then (if b < 22 then 4492949237702479408751965 else 4939252298322245392781469) else (if b < 24 then 4875386725268260308048846 else 4938390746690748455360712))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6438835798308929174094643 else (if b < 27 then 7003064053905405766857836 else 6145948376890117178804883)) else (if b < 29 then 6140144651793984711583150 else (if b < 30 then 5677162089794004390556431 else 5905081257975899533178947))) else (if b < 34 then (if b < 32 then 6472620816477765956394058 else (if b < 33 then 4165949482462774984806384 else 4663444956948278174052681)) else (if b < 35 then 6203531055063583083850382 else (if b < 36 then 5411911837064106515526418 else 4110052308848973103515943)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5769512922551093443384159 else (if b < 39 then 5537078950036651879047352 else 5494624664862569288554394)) else (if b < 41 then 7047364432605240470465908 else (if b < 42 then 6676120515786103785331232 else 5172508580051139019870009))) else (if b < 46 then (if b < 44 then 5933790074735492036714198 else (if b < 45 then 6217886089872322342435222 else 4546732476264776060423495)) else (if b < 48 then (if b < 47 then 5804134898434331788912992 else 4945554350100706775544297) else (if b < 49 then 6652864396577729022985991 else 6365742376668446493295262))))))

theorem alpha_row_957 : alphaRow 957 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 957 380000000000000000000000000 alphaValues957
  · intro b
    fin_cases b
    · exact alpha_part_957_0
    · exact alpha_part_957_1
    · exact alpha_part_957_2
    · exact alpha_part_957_3
    · exact alpha_part_957_4
    · exact alpha_part_957_5
    · exact alpha_part_957_6
    · exact alpha_part_957_7
    · exact alpha_part_957_8
    · exact alpha_part_957_9
    · exact alpha_part_957_10
    · exact alpha_part_957_11
    · exact alpha_part_957_12
    · exact alpha_part_957_13
    · exact alpha_part_957_14
    · exact alpha_part_957_15
    · exact alpha_part_957_16
    · exact alpha_part_957_17
    · exact alpha_part_957_18
    · exact alpha_part_957_19
    · exact alpha_part_957_20
    · exact alpha_part_957_21
    · exact alpha_part_957_22
    · exact alpha_part_957_23
    · exact alpha_part_957_24
    · exact alpha_part_957_25
    · exact alpha_part_957_26
    · exact alpha_part_957_27
    · exact alpha_part_957_28
    · exact alpha_part_957_29
    · exact alpha_part_957_30
    · exact alpha_part_957_31
    · exact alpha_part_957_32
    · exact alpha_part_957_33
    · exact alpha_part_957_34
    · exact alpha_part_957_35
    · exact alpha_part_957_36
    · exact alpha_part_957_37
    · exact alpha_part_957_38
    · exact alpha_part_957_39
    · exact alpha_part_957_40
    · exact alpha_part_957_41
    · exact alpha_part_957_42
    · exact alpha_part_957_43
    · exact alpha_part_957_44
    · exact alpha_part_957_45
    · exact alpha_part_957_46
    · exact alpha_part_957_47
    · exact alpha_part_957_48
    · exact alpha_part_957_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
