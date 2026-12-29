module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized695 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r499 col / rDen col % 65536) + 1481513395679091381631714 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r509 col / rDen col % 65536) + 1109198275934841049860320 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r519 col / rDen col % 65536) + 1183113926158540764589114 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r529 col / rDen col % 65536) + 1123031300199152638136224 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r539 col / rDen col % 65536) + 1143656203954285636815436 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r549 col / rDen col % 65536) + 1231788660034926653590598 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r559 col / rDen col % 65536) + 1120142359558872127142999 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r569 col / rDen col % 65536) + 1188405104812911460203010 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r579 col / rDen col % 65536) + 1022857654018769056901986 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r589 col / rDen col % 65536) + 1236687140124362829902299 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r599 col / rDen col % 65536) + 1259322266074163846155976 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r609 col / rDen col % 65536) + 1237853926875454596940124 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r619 col / rDen col % 65536) + 1164386199159206642491646 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r629 col / rDen col % 65536) + 1491921837522808293899748 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r639 col / rDen col % 65536) + 1155492885519971267448365 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r649 col / rDen col % 65536) + 1167887301184844267600631 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r659 col / rDen col % 65536) + 1203283640765054370680752 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r669 col / rDen col % 65536) + 1247377747742457172122920 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r679 col / rDen col % 65536) + 1204166359793364735820276 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r689 col / rDen col % 65536) + 1192401716202375356856256 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r699 col / rDen col % 65536) + 1162564037028713472340639 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r709 col / rDen col % 65536) + 1211473604794206200787900 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r719 col / rDen col % 65536) + 1207808980761214299191952 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r729 col / rDen col % 65536) + 1255228075603353850935145 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r739 col / rDen col % 65536) + 1211366304938641374405628 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r749 col / rDen col % 65536) + 1396163840301560651932726 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r759 col / rDen col % 65536) + 1202227744650362405029369 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r769 col / rDen col % 65536) + 1216261418094788545449076 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r779 col / rDen col % 65536) + 1238061949720118504948839 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r789 col / rDen col % 65536) + 1232593692012953576355117 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r799 col / rDen col % 65536) + 1191140504691149324246436 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r809 col / rDen col % 65536) + 1239373750811407203614917 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r819 col / rDen col % 65536) + 1216303920551274677765680 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r829 col / rDen col % 65536) + 1097418398821207829348126 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r839 col / rDen col % 65536) + 1168365945344404137556081 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r849 col / rDen col % 65536) + 1256690446413658527299776 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r859 col / rDen col % 65536) + 1353727725269172715253728 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r869 col / rDen col % 65536) + 1183087734820766632973956 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r879 col / rDen col % 65536) + 1195059664283629870606864 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r889 col / rDen col % 65536) + 1185080424728607987016162 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r899 col / rDen col % 65536) + 1231339580756754801396628 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r909 col / rDen col % 65536) + 1206854773702686831370585 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r919 col / rDen col % 65536) + 1211104747100319402752788 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r929 col / rDen col % 65536) + 1256211732007788859922056 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r939 col / rDen col % 65536) + 1314502701054513475554612 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r949 col / rDen col % 65536) + 1230304492664836481762321 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r959 col / rDen col % 65536) + 1215753903998270832467736 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r969 col / rDen col % 65536) + 894395143021049752742847 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r979 col / rDen col % 65536) + 1224215075387684666168672 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177476877327459005762676050 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_695 (col : Nat) : specialized695 col = jrNat 695 col := by
  rfl

def alphaSpecial695 (b : Nat) : Nat :=
  sumNat (fun j => (specialized695 (20*b+j) - if 695 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_695 (b : Nat) : alphaPart 695 b = alphaSpecial695 b := by
  unfold alphaPart alphaSpecial695
  simp only [specialized_correct_695]

theorem alpha_part_695_0 : alphaPart 695 0 = 4087369192161776284083192 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_1 : alphaPart 695 1 = 4453314019113409971215365 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_2 : alphaPart 695 2 = 5526964591389157339995337 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_3 : alphaPart 695 3 = 6276156756498260958943666 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_4 : alphaPart 695 4 = 5680776433878730699541987 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_5 : alphaPart 695 5 = 6412584796046777049285552 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_6 : alphaPart 695 6 = 5605961565091681419085380 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_7 : alphaPart 695 7 = 4997857847255407890999339 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_8 : alphaPart 695 8 = 5406793134798823475859770 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_9 : alphaPart 695 9 = 4879703235638753972735938 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_10 : alphaPart 695 10 = 6699576140950590789611723 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_11 : alphaPart 695 11 = 7316126717981025310564969 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_12 : alphaPart 695 12 = 5775464882588389957326204 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_13 : alphaPart 695 13 = 6477393139176451197252539 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_14 : alphaPart 695 14 = 5901539031931033552502491 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_15 : alphaPart 695 15 = 5890266117180382510249539 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_16 : alphaPart 695 16 = 8561477680058177898926410 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_17 : alphaPart 695 17 = 5889089786478504367096964 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_18 : alphaPart 695 18 = 5845523840335378508135222 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_19 : alphaPart 695 19 = 4698691524113382588108724 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_20 : alphaPart 695 20 = 5099780877109980914427984 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_21 : alphaPart 695 21 = 4444222926094330615586142 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_22 : alphaPart 695 22 = 5751903155248299414549804 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_23 : alphaPart 695 23 = 5558757571384885388586371 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_24 : alphaPart 695 24 = 5403356682327833621363961 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_25 : alphaPart 695 25 = 5250783275664335478599600 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_26 : alphaPart 695 26 = 3332005075375079194125064 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_27 : alphaPart 695 27 = 4131082907546888936170398 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_28 : alphaPart 695 28 = 4974278388129875449736170 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_29 : alphaPart 695 29 = 6076209150336593031957800 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_30 : alphaPart 695 30 = 6300153835410969897980502 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_31 : alphaPart 695 31 = 4423712501569953766747473 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_32 : alphaPart 695 32 = 5364086784845713110286114 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_33 : alphaPart 695 33 = 5564408647996336336511285 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_34 : alphaPart 695 34 = 6587668016595890346337975 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_35 : alphaPart 695 35 = 5433857042709784167182138 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_36 : alphaPart 695 36 = 5458775540140318578429945 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_37 : alphaPart 695 37 = 4491916844290681740885374 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_38 : alphaPart 695 38 = 7078674194668881184688413 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_39 : alphaPart 695 39 = 3745052472344833189402810 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_40 : alphaPart 695 40 = 3965629855638119989684782 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_41 : alphaPart 695 41 = 4661064065902263469969144 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_42 : alphaPart 695 42 = 4835000339096632074744305 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_43 : alphaPart 695 43 = 5865104062468494477104928 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_44 : alphaPart 695 44 = 4558453623143554514106928 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_45 : alphaPart 695 45 = 6796154306866335506428495 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_46 : alphaPart 695 46 = 6492562090400512518147822 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_47 : alphaPart 695 47 = 6064517220686844884102080 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_48 : alphaPart 695 48 = 4820472417177432027698354 := by
  rw [alpha_special_eq_695]
  decide +kernel
theorem alpha_part_695_49 : alphaPart 695 49 = 5635811761424905248517906 := by
  rw [alpha_special_eq_695]
  decide +kernel

def alphaValues695 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4087369192161776284083192 else (if b < 2 then 4453314019113409971215365 else 5526964591389157339995337)) else (if b < 4 then 6276156756498260958943666 else (if b < 5 then 5680776433878730699541987 else 6412584796046777049285552))) else (if b < 9 then (if b < 7 then 5605961565091681419085380 else (if b < 8 then 4997857847255407890999339 else 5406793134798823475859770)) else (if b < 10 then 4879703235638753972735938 else (if b < 11 then 6699576140950590789611723 else 7316126717981025310564969)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5775464882588389957326204 else (if b < 14 then 6477393139176451197252539 else 5901539031931033552502491)) else (if b < 16 then 5890266117180382510249539 else (if b < 17 then 8561477680058177898926410 else 5889089786478504367096964))) else (if b < 21 then (if b < 19 then 5845523840335378508135222 else (if b < 20 then 4698691524113382588108724 else 5099780877109980914427984)) else (if b < 23 then (if b < 22 then 4444222926094330615586142 else 5751903155248299414549804) else (if b < 24 then 5558757571384885388586371 else 5403356682327833621363961))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5250783275664335478599600 else (if b < 27 then 3332005075375079194125064 else 4131082907546888936170398)) else (if b < 29 then 4974278388129875449736170 else (if b < 30 then 6076209150336593031957800 else 6300153835410969897980502))) else (if b < 34 then (if b < 32 then 4423712501569953766747473 else (if b < 33 then 5364086784845713110286114 else 5564408647996336336511285)) else (if b < 35 then 6587668016595890346337975 else (if b < 36 then 5433857042709784167182138 else 5458775540140318578429945)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4491916844290681740885374 else (if b < 39 then 7078674194668881184688413 else 3745052472344833189402810)) else (if b < 41 then 3965629855638119989684782 else (if b < 42 then 4661064065902263469969144 else 4835000339096632074744305))) else (if b < 46 then (if b < 44 then 5865104062468494477104928 else (if b < 45 then 4558453623143554514106928 else 6796154306866335506428495)) else (if b < 48 then (if b < 47 then 6492562090400512518147822 else 6064517220686844884102080) else (if b < 49 then 4820472417177432027698354 else 5635811761424905248517906))))))

theorem alpha_row_695 : alphaRow 695 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 695 380000000000000000000000000 alphaValues695
  · intro b
    fin_cases b
    · exact alpha_part_695_0
    · exact alpha_part_695_1
    · exact alpha_part_695_2
    · exact alpha_part_695_3
    · exact alpha_part_695_4
    · exact alpha_part_695_5
    · exact alpha_part_695_6
    · exact alpha_part_695_7
    · exact alpha_part_695_8
    · exact alpha_part_695_9
    · exact alpha_part_695_10
    · exact alpha_part_695_11
    · exact alpha_part_695_12
    · exact alpha_part_695_13
    · exact alpha_part_695_14
    · exact alpha_part_695_15
    · exact alpha_part_695_16
    · exact alpha_part_695_17
    · exact alpha_part_695_18
    · exact alpha_part_695_19
    · exact alpha_part_695_20
    · exact alpha_part_695_21
    · exact alpha_part_695_22
    · exact alpha_part_695_23
    · exact alpha_part_695_24
    · exact alpha_part_695_25
    · exact alpha_part_695_26
    · exact alpha_part_695_27
    · exact alpha_part_695_28
    · exact alpha_part_695_29
    · exact alpha_part_695_30
    · exact alpha_part_695_31
    · exact alpha_part_695_32
    · exact alpha_part_695_33
    · exact alpha_part_695_34
    · exact alpha_part_695_35
    · exact alpha_part_695_36
    · exact alpha_part_695_37
    · exact alpha_part_695_38
    · exact alpha_part_695_39
    · exact alpha_part_695_40
    · exact alpha_part_695_41
    · exact alpha_part_695_42
    · exact alpha_part_695_43
    · exact alpha_part_695_44
    · exact alpha_part_695_45
    · exact alpha_part_695_46
    · exact alpha_part_695_47
    · exact alpha_part_695_48
    · exact alpha_part_695_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
