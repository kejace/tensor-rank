module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized127 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196499233780094813192508 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r987 col / rDen col % 65536))) + (1156431404331235163336216 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r997 col / rDen col % 65536))) + (1121810978041651172222476 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1007 col / rDen col % 65536))) + (1206901872431511464128796 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1017 col / rDen col % 65536))) + (1175946453227529516593776 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1027 col / rDen col % 65536))) + (1134532673686705201197124 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1037 col / rDen col % 65536))) + (1328028145327392971966351 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1047 col / rDen col % 65536))) + (1167817781056082371268701 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1057 col / rDen col % 65536))) + (1215776009430730539695536 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1067 col / rDen col % 65536))) + (1207550302679144841820465 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1077 col / rDen col % 65536))) + (1137568793114566908367906 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1087 col / rDen col % 65536))) + (1268750460357687432634288 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1097 col / rDen col % 65536))) + (1338263402566256174176564 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1107 col / rDen col % 65536))) + (1204741706977827193868976 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1117 col / rDen col % 65536))) + (947386305953627633901528 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1127 col / rDen col % 65536))) + (1172467375675998660807679 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1137 col / rDen col % 65536))) + (1285564488504261598569312 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1147 col / rDen col % 65536))) + (1242424612347611028197929 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1157 col / rDen col % 65536))) + (796861011139469010967474 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1167 col / rDen col % 65536))) + (1352578110847712191285648 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1177 col / rDen col % 65536))) + (1221825125641808260980764 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1187 col / rDen col % 65536))) + (1017368615495963355409336 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1197 col / rDen col % 65536))) + (1233466809008005694054132 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1207 col / rDen col % 65536))) + (873122511274533214961758 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1217 col / rDen col % 65536))) + (1461607029270683612555357 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1227 col / rDen col % 65536))) + (1229781998247409816211579 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1237 col / rDen col % 65536))) + (1210774663578441947404288 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1247 col / rDen col % 65536))) + (1031387934935361836571223 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1257 col / rDen col % 65536))) + (1228132839586843672460794 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1267 col / rDen col % 65536))) + (1201251944576798545532486 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1277 col / rDen col % 65536))) + (1257433640708460782991030 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1287 col / rDen col % 65536))) + (1214821108878593970534274 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1297 col / rDen col % 65536))) + (1253755920897642712700901 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1307 col / rDen col % 65536))) + (1238595996226264511233808 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1317 col / rDen col % 65536))) + (1208961217387629534413643 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1327 col / rDen col % 65536))) + (1268837100117398796553120 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1337 col / rDen col % 65536))) + (1040132346126495274000032 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1347 col / rDen col % 65536))) + (1415149944814373091720880 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1357 col / rDen col % 65536))) + (1204677014360284071405601 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1367 col / rDen col % 65536))) + (1161490355634414202412242 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1377 col / rDen col % 65536))) + (1226333488702185994330164 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1387 col / rDen col % 65536))) + (1173092438708154973794326 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1397 col / rDen col % 65536))) + (1027177528127134310560000 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1407 col / rDen col % 65536))) + (1263029712141078758224151 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1417 col / rDen col % 65536))) + (1192635257494539943344208 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1427 col / rDen col % 65536))) + (1212949106843073539658496 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1437 col / rDen col % 65536))) + (1212908653374216151793103 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1447 col / rDen col % 65536))) + (1214989232750288962251858 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1457 col / rDen col % 65536))) + (1253602372376521415514476 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176376583436079285828984468 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_127 (col : Nat) : specialized127 col = jrNat 127 col := by
  rfl

def alphaSpecial127 (b : Nat) : Nat :=
  sumNat (fun j => (specialized127 (20*b+j) - if 127 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_127 (b : Nat) : alphaPart 127 b = alphaSpecial127 b := by
  unfold alphaPart alphaSpecial127
  simp only [specialized_correct_127]

theorem alpha_part_127_0 : alphaPart 127 0 = 5896224825477388827178953 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_1 : alphaPart 127 1 = 6298558605248001387733585 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_2 : alphaPart 127 2 = 5228158940247705591744696 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_3 : alphaPart 127 3 = 4836132244007293098822270 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_4 : alphaPart 127 4 = 6933735412295634267998253 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_5 : alphaPart 127 5 = 6422248761158270601832192 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_6 : alphaPart 127 6 = 4343590161707804867612441 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_7 : alphaPart 127 7 = 7002848353133509510123138 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_8 : alphaPart 127 8 = 6788104313021860069256900 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_9 : alphaPart 127 9 = 5854552981896473997051270 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_10 : alphaPart 127 10 = 5754447218789484954117508 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_11 : alphaPart 127 11 = 5778797953487157846200705 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_12 : alphaPart 127 12 = 4949947276076844296873287 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_13 : alphaPart 127 13 = 4306126996586714763747751 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_14 : alphaPart 127 14 = 5782427001497183843545247 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_15 : alphaPart 127 15 = 5834413842726766060015503 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_16 : alphaPart 127 16 = 5397161296774289110308976 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_17 : alphaPart 127 17 = 5425051240236004465202963 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_18 : alphaPart 127 18 = 4441690724936220668491918 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_19 : alphaPart 127 19 = 6464039624363334830409757 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_20 : alphaPart 127 20 = 5939069211159342184217309 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_21 : alphaPart 127 21 = 4742182756710679505491309 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_22 : alphaPart 127 22 = 5318200782572722171334983 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_23 : alphaPart 127 23 = 5051006935893489904273443 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_24 : alphaPart 127 24 = 7802574966920296863374786 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_25 : alphaPart 127 25 = 6682914779548127401473044 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_26 : alphaPart 127 26 = 5885372966484958191026939 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_27 : alphaPart 127 27 = 5898359874138016212943826 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_28 : alphaPart 127 28 = 4255520306271135699285179 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_29 : alphaPart 127 29 = 4754301257124236420237339 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_30 : alphaPart 127 30 = 6579222534545579345797270 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_31 : alphaPart 127 31 = 6442512585076343863808878 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_32 : alphaPart 127 32 = 6433132617892332335048382 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_33 : alphaPart 127 33 = 6492305562180875623418975 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_34 : alphaPart 127 34 = 4813707954809354324154429 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_35 : alphaPart 127 35 = 6612065883126703300638687 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_36 : alphaPart 127 36 = 6458234505326427022697028 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_37 : alphaPart 127 37 = 6975023211789584841602344 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_38 : alphaPart 127 38 = 4733985502365579021139594 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_39 : alphaPart 127 39 = 5137731460313363857713125 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_40 : alphaPart 127 40 = 5795935015400501357579838 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_41 : alphaPart 127 41 = 5201207979169454529011770 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_42 : alphaPart 127 42 = 5832966980271878744914828 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_43 : alphaPart 127 43 = 4303297537360687233925155 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_44 : alphaPart 127 44 = 5451814847541059957192701 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_45 : alphaPart 127 45 = 6149237832706218233966439 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_46 : alphaPart 127 46 = 6253808896454119818248928 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_47 : alphaPart 127 47 = 5617690334977289234368730 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_48 : alphaPart 127 48 = 6329804458832189921772359 := by
  rw [alpha_special_eq_127]
  decide +kernel
theorem alpha_part_127_49 : alphaPart 127 49 = 7269392587226386300596961 := by
  rw [alpha_special_eq_127]
  decide +kernel

def alphaValues127 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5896224825477388827178953 else (if b < 2 then 6298558605248001387733585 else 5228158940247705591744696)) else (if b < 4 then 4836132244007293098822270 else (if b < 5 then 6933735412295634267998253 else 6422248761158270601832192))) else (if b < 9 then (if b < 7 then 4343590161707804867612441 else (if b < 8 then 7002848353133509510123138 else 6788104313021860069256900)) else (if b < 10 then 5854552981896473997051270 else (if b < 11 then 5754447218789484954117508 else 5778797953487157846200705)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4949947276076844296873287 else (if b < 14 then 4306126996586714763747751 else 5782427001497183843545247)) else (if b < 16 then 5834413842726766060015503 else (if b < 17 then 5397161296774289110308976 else 5425051240236004465202963))) else (if b < 21 then (if b < 19 then 4441690724936220668491918 else (if b < 20 then 6464039624363334830409757 else 5939069211159342184217309)) else (if b < 23 then (if b < 22 then 4742182756710679505491309 else 5318200782572722171334983) else (if b < 24 then 5051006935893489904273443 else 7802574966920296863374786))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6682914779548127401473044 else (if b < 27 then 5885372966484958191026939 else 5898359874138016212943826)) else (if b < 29 then 4255520306271135699285179 else (if b < 30 then 4754301257124236420237339 else 6579222534545579345797270))) else (if b < 34 then (if b < 32 then 6442512585076343863808878 else (if b < 33 then 6433132617892332335048382 else 6492305562180875623418975)) else (if b < 35 then 4813707954809354324154429 else (if b < 36 then 6612065883126703300638687 else 6458234505326427022697028)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6975023211789584841602344 else (if b < 39 then 4733985502365579021139594 else 5137731460313363857713125)) else (if b < 41 then 5795935015400501357579838 else (if b < 42 then 5201207979169454529011770 else 5832966980271878744914828))) else (if b < 46 then (if b < 44 then 4303297537360687233925155 else (if b < 45 then 5451814847541059957192701 else 6149237832706218233966439)) else (if b < 48 then (if b < 47 then 6253808896454119818248928 else 5617690334977289234368730) else (if b < 49 then 6329804458832189921772359 else 7269392587226386300596961))))))

theorem alpha_row_127 : alphaRow 127 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 127 380000000000000000000000000 alphaValues127
  · intro b
    fin_cases b
    · exact alpha_part_127_0
    · exact alpha_part_127_1
    · exact alpha_part_127_2
    · exact alpha_part_127_3
    · exact alpha_part_127_4
    · exact alpha_part_127_5
    · exact alpha_part_127_6
    · exact alpha_part_127_7
    · exact alpha_part_127_8
    · exact alpha_part_127_9
    · exact alpha_part_127_10
    · exact alpha_part_127_11
    · exact alpha_part_127_12
    · exact alpha_part_127_13
    · exact alpha_part_127_14
    · exact alpha_part_127_15
    · exact alpha_part_127_16
    · exact alpha_part_127_17
    · exact alpha_part_127_18
    · exact alpha_part_127_19
    · exact alpha_part_127_20
    · exact alpha_part_127_21
    · exact alpha_part_127_22
    · exact alpha_part_127_23
    · exact alpha_part_127_24
    · exact alpha_part_127_25
    · exact alpha_part_127_26
    · exact alpha_part_127_27
    · exact alpha_part_127_28
    · exact alpha_part_127_29
    · exact alpha_part_127_30
    · exact alpha_part_127_31
    · exact alpha_part_127_32
    · exact alpha_part_127_33
    · exact alpha_part_127_34
    · exact alpha_part_127_35
    · exact alpha_part_127_36
    · exact alpha_part_127_37
    · exact alpha_part_127_38
    · exact alpha_part_127_39
    · exact alpha_part_127_40
    · exact alpha_part_127_41
    · exact alpha_part_127_42
    · exact alpha_part_127_43
    · exact alpha_part_127_44
    · exact alpha_part_127_45
    · exact alpha_part_127_46
    · exact alpha_part_127_47
    · exact alpha_part_127_48
    · exact alpha_part_127_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
