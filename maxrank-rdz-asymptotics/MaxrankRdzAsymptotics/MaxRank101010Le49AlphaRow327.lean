module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized327 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196499233780094813192508 * (r3 col / rDen col % 65536) + 1153395965165147370665440 * (r492 col / rDen col % 65536) + 1221157195392814999490824 * (r987 col / rDen col % 65536))) + (1156431404331235163336216 * (r13 col / rDen col % 65536) + 1218835514117634823910252 * (r502 col / rDen col % 65536) + 1155205522885076477060936 * (r997 col / rDen col % 65536))) + (1121810978041651172222476 * (r23 col / rDen col % 65536) + 1246909984563998201764846 * (r512 col / rDen col % 65536) + 1127635311832335358200616 * (r1007 col / rDen col % 65536))) + (1206901872431511464128796 * (r33 col / rDen col % 65536) + 1205667234099386776032820 * (r522 col / rDen col % 65536) + 1220622456018235263192331 * (r1017 col / rDen col % 65536))) + (1175946453227529516593776 * (r43 col / rDen col % 65536) + 1217493278832855800774252 * (r532 col / rDen col % 65536) + 1204453707934641350272276 * (r1027 col / rDen col % 65536))) + (1134532673686705201197124 * (r53 col / rDen col % 65536) + 1151145396105484152544276 * (r542 col / rDen col % 65536) + 1350790942311945805380501 * (r1037 col / rDen col % 65536))) + (1328028145327392971966351 * (r63 col / rDen col % 65536) + 1047371646036744882261376 * (r552 col / rDen col % 65536) + 1105460148240311991862912 * (r1047 col / rDen col % 65536))) + (1167817781056082371268701 * (r73 col / rDen col % 65536) + 1332872466699952944970971 * (r562 col / rDen col % 65536) + 1169543869115811823661431 * (r1057 col / rDen col % 65536))) + (1215776009430730539695536 * (r83 col / rDen col % 65536) + 1183655747670054332477751 * (r572 col / rDen col % 65536) + 1188729972228788767986256 * (r1067 col / rDen col % 65536))) + (1207550302679144841820465 * (r93 col / rDen col % 65536) + 1198545992600055173804950 * (r582 col / rDen col % 65536) + 1256551636466914245248422 * (r1077 col / rDen col % 65536))) + (1137568793114566908367906 * (r103 col / rDen col % 65536) + 1133170263734690116305220 * (r592 col / rDen col % 65536) + 1343400209922597595873096 * (r1087 col / rDen col % 65536))) + (1268750460357687432634288 * (r113 col / rDen col % 65536) + 810323529820837000610013 * (r602 col / rDen col % 65536) + 1154858128600863096159472 * (r1097 col / rDen col % 65536))) + (1338263402566256174176564 * (r123 col / rDen col % 65536) + 1247788371676617608429596 * (r612 col / rDen col % 65536) + 1269115555658277234246291 * (r1107 col / rDen col % 65536))) + (1204741706977827193868976 * (r133 col / rDen col % 65536) + 1183975926968605093278890 * (r622 col / rDen col % 65536) + 1225687511663478217880376 * (r1117 col / rDen col % 65536))) + (947386305953627633901528 * (r143 col / rDen col % 65536) + 1130383189942154609216965 * (r632 col / rDen col % 65536) + 1284053027248996702892344 * (r1127 col / rDen col % 65536))) + (1172467375675998660807679 * (r153 col / rDen col % 65536) + 1163465204814193702152217 * (r642 col / rDen col % 65536) + 1359099126444165284989759 * (r1137 col / rDen col % 65536))) + (1285564488504261598569312 * (r163 col / rDen col % 65536) + 1291587331141700054214016 * (r652 col / rDen col % 65536) + 1281219156305378686144516 * (r1147 col / rDen col % 65536))) + (1242424612347611028197929 * (r173 col / rDen col % 65536) + 1190301839214338148619141 * (r662 col / rDen col % 65536) + 1165564405404727900633821 * (r1157 col / rDen col % 65536))) + (796861011139469010967474 * (r183 col / rDen col % 65536) + 1114656623241319917458890 * (r672 col / rDen col % 65536) + 1288783773178283718779349 * (r1167 col / rDen col % 65536))) + (1352578110847712191285648 * (r193 col / rDen col % 65536) + 1205187754736079748710152 * (r682 col / rDen col % 65536) + 1205117824520323793727304 * (r1177 col / rDen col % 65536))) + (1221825125641808260980764 * (r203 col / rDen col % 65536) + 1343055104045458416651292 * (r692 col / rDen col % 65536) + 1273333892952021552200473 * (r1187 col / rDen col % 65536))) + (1017368615495963355409336 * (r213 col / rDen col % 65536) + 1305201486673079045324980 * (r702 col / rDen col % 65536) + 1148613808578145519345366 * (r1197 col / rDen col % 65536))) + (1233466809008005694054132 * (r223 col / rDen col % 65536) + 1210052602894457921845544 * (r712 col / rDen col % 65536) + 1216738412028575410387634 * (r1207 col / rDen col % 65536))) + (873122511274533214961758 * (r233 col / rDen col % 65536) + 1224132591389626613453569 * (r722 col / rDen col % 65536) + 1193159874395078114118302 * (r1217 col / rDen col % 65536))) + (1461607029270683612555357 * (r243 col / rDen col % 65536) + 1123889685536265620571529 * (r732 col / rDen col % 65536) + 1115736198651996064837909 * (r1227 col / rDen col % 65536))) + (1229781998247409816211579 * (r253 col / rDen col % 65536) + 1231174720142184768832840 * (r742 col / rDen col % 65536) + 1297315969305731723452504 * (r1237 col / rDen col % 65536))) + (1210774663578441947404288 * (r263 col / rDen col % 65536) + 1272227269394725936056832 * (r752 col / rDen col % 65536) + 1215766599868455073144444 * (r1247 col / rDen col % 65536))) + (1031387934935361836571223 * (r273 col / rDen col % 65536) + 1235903834287445379715099 * (r762 col / rDen col % 65536) + 1151368745663176021188877 * (r1257 col / rDen col % 65536))) + (1228132839586843672460794 * (r283 col / rDen col % 65536) + 1220079162305873996348335 * (r772 col / rDen col % 65536) + 1386826850957258250476374 * (r1267 col / rDen col % 65536))) + (1201251944576798545532486 * (r293 col / rDen col % 65536) + 968011093761138273072344 * (r782 col / rDen col % 65536) + 1228958746282590663064196 * (r1277 col / rDen col % 65536))) + (1257433640708460782991030 * (r303 col / rDen col % 65536) + 1200594226478618228233882 * (r792 col / rDen col % 65536) + 1195292967161046592098127 * (r1287 col / rDen col % 65536))) + (1214821108878593970534274 * (r313 col / rDen col % 65536) + 1212798046684241667487672 * (r802 col / rDen col % 65536) + 1296856075519844338507964 * (r1297 col / rDen col % 65536))) + (1253755920897642712700901 * (r323 col / rDen col % 65536) + 1203175297450439913593926 * (r812 col / rDen col % 65536) + 1196131965144631731834766 * (r1307 col / rDen col % 65536))) + (1238595996226264511233808 * (r333 col / rDen col % 65536) + 1178318608460563018598454 * (r822 col / rDen col % 65536) + 1184567416737241283881752 * (r1317 col / rDen col % 65536))) + (1208961217387629534413643 * (r343 col / rDen col % 65536) + 1215937272905046329375025 * (r832 col / rDen col % 65536) + 1209626353504535491399499 * (r1327 col / rDen col % 65536))) + (1268837100117398796553120 * (r353 col / rDen col % 65536) + 1236709807553817259486704 * (r842 col / rDen col % 65536) + 1241098829097155134378438 * (r1337 col / rDen col % 65536))) + (1040132346126495274000032 * (r363 col / rDen col % 65536) + 1145692657204492670276964 * (r852 col / rDen col % 65536) + 1241020226504602958516384 * (r1347 col / rDen col % 65536))) + (1415149944814373091720880 * (r373 col / rDen col % 65536) + 1110301979534152343847211 * (r862 col / rDen col % 65536) + 1135786070151820723585936 * (r1357 col / rDen col % 65536))) + (1204677014360284071405601 * (r383 col / rDen col % 65536) + 1279051983303286275949401 * (r872 col / rDen col % 65536) + 1204636295992372198171633 * (r1367 col / rDen col % 65536))) + (1161490355634414202412242 * (r393 col / rDen col % 65536) + 1142076737984747858882518 * (r882 col / rDen col % 65536) + 1229913137449050133984908 * (r1377 col / rDen col % 65536))) + (1226333488702185994330164 * (r403 col / rDen col % 65536) + 1250282254744413647736276 * (r892 col / rDen col % 65536) + 1246271341573288247356001 * (r1387 col / rDen col % 65536))) + (1173092438708154973794326 * (r413 col / rDen col % 65536) + 1189237613525905147888001 * (r902 col / rDen col % 65536) + 1230620981606326837541414 * (r1397 col / rDen col % 65536))) + (1027177528127134310560000 * (r423 col / rDen col % 65536) + 1243677602550624838428036 * (r912 col / rDen col % 65536) + 1189154276177041361790016 * (r1407 col / rDen col % 65536))) + (1263029712141078758224151 * (r433 col / rDen col % 65536) + 1188813121254696463720580 * (r922 col / rDen col % 65536) + 1121501479332430678073276 * (r1417 col / rDen col % 65536))) + (1192635257494539943344208 * (r443 col / rDen col % 65536) + 1228644513164542836405955 * (r932 col / rDen col % 65536) + 1202558764061759168334064 * (r1427 col / rDen col % 65536))) + (1212949106843073539658496 * (r453 col / rDen col % 65536) + 1175727611239634970158611 * (r942 col / rDen col % 65536) + 1205929724868896800647424 * (r1437 col / rDen col % 65536))) + (1212908653374216151793103 * (r463 col / rDen col % 65536) + 1313168166240999369162137 * (r952 col / rDen col % 65536) + 1224316455420841143485103 * (r1447 col / rDen col % 65536))) + (1214989232750288962251858 * (r473 col / rDen col % 65536) + 1276676112985882142914480 * (r962 col / rDen col % 65536) + 1212416865498443452495384 * (r1457 col / rDen col % 65536))) + (1253602372376521415514476 * (r483 col / rDen col % 65536) + 1363328640769774115150946 * (r972 col / rDen col % 65536) + 1273809542074270873624536 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176968243442342278224753997 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_327 (col : Nat) : specialized327 col = jrNat 327 col := by
  rfl

def alphaSpecial327 (b : Nat) : Nat :=
  sumNat (fun j => (specialized327 (20*b+j) - if 327 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_327 (b : Nat) : alphaPart 327 b = alphaSpecial327 b := by
  unfold alphaPart alphaSpecial327
  simp only [specialized_correct_327]

theorem alpha_part_327_0 : alphaPart 327 0 = 5729259223445321257323516 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_1 : alphaPart 327 1 = 6092755055405796353369328 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_2 : alphaPart 327 2 = 7596441366801680618221838 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_3 : alphaPart 327 3 = 6470427883473180741731273 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_4 : alphaPart 327 4 = 5819337611321424304433071 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_5 : alphaPart 327 5 = 4662290892542521911257501 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_6 : alphaPart 327 6 = 5109431687028818389436286 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_7 : alphaPart 327 7 = 4984806416027290010552507 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_8 : alphaPart 327 8 = 4972827020366814753142305 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_9 : alphaPart 327 9 = 5602813985570639841010550 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_10 : alphaPart 327 10 = 6092821367791947406051901 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_11 : alphaPart 327 11 = 3686331815691475592696139 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_12 : alphaPart 327 12 = 7656848887877520391201123 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_13 : alphaPart 327 13 = 4874590484995602832258910 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_14 : alphaPart 327 14 = 5660524524602528628024856 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_15 : alphaPart 327 15 = 4192328479539670709473570 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_16 : alphaPart 327 16 = 5603276528284011985410784 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_17 : alphaPart 327 17 = 4736169399440848300008462 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_18 : alphaPart 327 18 = 6504376467790329285938855 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_19 : alphaPart 327 19 = 5647832850403700305159407 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_20 : alphaPart 327 20 = 5835016646613875694351512 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_21 : alphaPart 327 21 = 5437707709524468744007503 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_22 : alphaPart 327 22 = 6214736712823846592907349 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_23 : alphaPart 327 23 = 4251407899935092616631159 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_24 : alphaPart 327 24 = 5011764826275382854214354 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_25 : alphaPart 327 25 = 5237083923331067798796990 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_26 : alphaPart 327 26 = 6550854508805279930627000 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_27 : alphaPart 327 27 = 4354458840883977966663740 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_28 : alphaPart 327 28 = 5194378898434550646366382 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_29 : alphaPart 327 29 = 4832562339641085765695306 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_30 : alphaPart 327 30 = 4982612132915628788947922 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_31 : alphaPart 327 31 = 6826709532564757994945461 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_32 : alphaPart 327 32 = 6495747957758398297725007 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_33 : alphaPart 327 33 = 5266341601944552398467964 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_34 : alphaPart 327 34 = 6829206513268443618453130 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_35 : alphaPart 327 35 = 5914829894164819018469333 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_36 : alphaPart 327 36 = 5322598398345883663390346 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_37 : alphaPart 327 37 = 6789406147938410023269696 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_38 : alphaPart 327 38 = 5682689216335591379596254 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_39 : alphaPart 327 39 = 6408743428920719915936119 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_40 : alphaPart 327 40 = 4104688642817355392046778 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_41 : alphaPart 327 41 = 4266796633871957588142685 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_42 : alphaPart 327 42 = 5426356595119856490284952 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_43 : alphaPart 327 43 = 5613047300498441947335947 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_44 : alphaPart 327 44 = 4818356507151555822445256 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_45 : alphaPart 327 45 = 4669967371726645530474048 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_46 : alphaPart 327 46 = 5473944511639628227468595 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_47 : alphaPart 327 47 = 3701553351633160234891968 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_48 : alphaPart 327 48 = 4119779964040358343903165 := by
  rw [alpha_special_eq_327]
  decide +kernel
theorem alpha_part_327_49 : alphaPart 327 49 = 5218759462680842192864552 := by
  rw [alpha_special_eq_327]
  decide +kernel

def alphaValues327 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5729259223445321257323516 else (if b < 2 then 6092755055405796353369328 else 7596441366801680618221838)) else (if b < 4 then 6470427883473180741731273 else (if b < 5 then 5819337611321424304433071 else 4662290892542521911257501))) else (if b < 9 then (if b < 7 then 5109431687028818389436286 else (if b < 8 then 4984806416027290010552507 else 4972827020366814753142305)) else (if b < 10 then 5602813985570639841010550 else (if b < 11 then 6092821367791947406051901 else 3686331815691475592696139)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7656848887877520391201123 else (if b < 14 then 4874590484995602832258910 else 5660524524602528628024856)) else (if b < 16 then 4192328479539670709473570 else (if b < 17 then 5603276528284011985410784 else 4736169399440848300008462))) else (if b < 21 then (if b < 19 then 6504376467790329285938855 else (if b < 20 then 5647832850403700305159407 else 5835016646613875694351512)) else (if b < 23 then (if b < 22 then 5437707709524468744007503 else 6214736712823846592907349) else (if b < 24 then 4251407899935092616631159 else 5011764826275382854214354))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5237083923331067798796990 else (if b < 27 then 6550854508805279930627000 else 4354458840883977966663740)) else (if b < 29 then 5194378898434550646366382 else (if b < 30 then 4832562339641085765695306 else 4982612132915628788947922))) else (if b < 34 then (if b < 32 then 6826709532564757994945461 else (if b < 33 then 6495747957758398297725007 else 5266341601944552398467964)) else (if b < 35 then 6829206513268443618453130 else (if b < 36 then 5914829894164819018469333 else 5322598398345883663390346)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6789406147938410023269696 else (if b < 39 then 5682689216335591379596254 else 6408743428920719915936119)) else (if b < 41 then 4104688642817355392046778 else (if b < 42 then 4266796633871957588142685 else 5426356595119856490284952))) else (if b < 46 then (if b < 44 then 5613047300498441947335947 else (if b < 45 then 4818356507151555822445256 else 4669967371726645530474048)) else (if b < 48 then (if b < 47 then 5473944511639628227468595 else 3701553351633160234891968) else (if b < 49 then 4119779964040358343903165 else 5218759462680842192864552))))))

theorem alpha_row_327 : alphaRow 327 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 327 380000000000000000000000000 alphaValues327
  · intro b
    fin_cases b
    · exact alpha_part_327_0
    · exact alpha_part_327_1
    · exact alpha_part_327_2
    · exact alpha_part_327_3
    · exact alpha_part_327_4
    · exact alpha_part_327_5
    · exact alpha_part_327_6
    · exact alpha_part_327_7
    · exact alpha_part_327_8
    · exact alpha_part_327_9
    · exact alpha_part_327_10
    · exact alpha_part_327_11
    · exact alpha_part_327_12
    · exact alpha_part_327_13
    · exact alpha_part_327_14
    · exact alpha_part_327_15
    · exact alpha_part_327_16
    · exact alpha_part_327_17
    · exact alpha_part_327_18
    · exact alpha_part_327_19
    · exact alpha_part_327_20
    · exact alpha_part_327_21
    · exact alpha_part_327_22
    · exact alpha_part_327_23
    · exact alpha_part_327_24
    · exact alpha_part_327_25
    · exact alpha_part_327_26
    · exact alpha_part_327_27
    · exact alpha_part_327_28
    · exact alpha_part_327_29
    · exact alpha_part_327_30
    · exact alpha_part_327_31
    · exact alpha_part_327_32
    · exact alpha_part_327_33
    · exact alpha_part_327_34
    · exact alpha_part_327_35
    · exact alpha_part_327_36
    · exact alpha_part_327_37
    · exact alpha_part_327_38
    · exact alpha_part_327_39
    · exact alpha_part_327_40
    · exact alpha_part_327_41
    · exact alpha_part_327_42
    · exact alpha_part_327_43
    · exact alpha_part_327_44
    · exact alpha_part_327_45
    · exact alpha_part_327_46
    · exact alpha_part_327_47
    · exact alpha_part_327_48
    · exact alpha_part_327_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
