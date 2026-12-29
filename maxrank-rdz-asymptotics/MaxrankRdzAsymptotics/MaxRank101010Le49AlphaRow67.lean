module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized67 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r0 col / rDen col % 65536) + 1144956968264942947268584 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r10 col / rDen col % 65536) + 1232642298176386367831936 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r20 col / rDen col % 65536) + 1235420858501757067668056 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r30 col / rDen col % 65536) + 1222104572696917066029112 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r40 col / rDen col % 65536) + 1273665824775965780585856 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r50 col / rDen col % 65536) + 1263610346058345987950692 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r60 col / rDen col % 65536) + 1341348208727040008051151 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r70 col / rDen col % 65536) + 1105741909763017234051936 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r80 col / rDen col % 65536) + 1178832838275303522585106 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r90 col / rDen col % 65536) + 1200716071509131703282504 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r100 col / rDen col % 65536) + 1189625343557649816984898 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r110 col / rDen col % 65536) + 1087039019374961517931585 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r120 col / rDen col % 65536) + 1076444133723026634506980 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r130 col / rDen col % 65536) + 1232478797956443359820920 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r140 col / rDen col % 65536) + 1209202528372719114431278 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r150 col / rDen col % 65536) + 1224801743726819275476696 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r160 col / rDen col % 65536) + 1146684550773347556237056 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r170 col / rDen col % 65536) + 1271857424490166789644160 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r180 col / rDen col % 65536) + 1599880781034056611782364 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r190 col / rDen col % 65536) + 1203625120976408371702024 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r200 col / rDen col % 65536) + 1290643544524235716298092 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r210 col / rDen col % 65536) + 1091884548088884090486696 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r220 col / rDen col % 65536) + 1183911021321918943782164 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r230 col / rDen col % 65536) + 1161550550590276865374546 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r240 col / rDen col % 65536) + 1306117495675773322132752 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r250 col / rDen col % 65536) + 1186542975506337424700629 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r260 col / rDen col % 65536) + 1183595439606355160817664 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r270 col / rDen col % 65536) + 1219315805083177011075526 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r280 col / rDen col % 65536) + 1210160625140238391571613 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r290 col / rDen col % 65536) + 1098981859450995640852238 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r300 col / rDen col % 65536) + 1230881306951700664296734 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r310 col / rDen col % 65536) + 1203777359270289720880858 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r320 col / rDen col % 65536) + 1145445260418568469538426 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r330 col / rDen col % 65536) + 1312938368875440236027004 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r340 col / rDen col % 65536) + 1208603336045548073838453 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r350 col / rDen col % 65536) + 1183917981483415289433824 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r360 col / rDen col % 65536) + 1094936770380000485940102 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r370 col / rDen col % 65536) + 1524550113614098389119701 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r380 col / rDen col % 65536) + 1180118439357155173539251 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r390 col / rDen col % 65536) + 1287523344608126382460504 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r400 col / rDen col % 65536) + 1180461225450483327221684 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r410 col / rDen col % 65536) + 1183519023894443957001676 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r420 col / rDen col % 65536) + 989694464022463018846120 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r430 col / rDen col % 65536) + 1197744975149425123199406 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r440 col / rDen col % 65536) + 1259756160852185756100733 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r450 col / rDen col % 65536) + 1294349492612433647000636 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r460 col / rDen col % 65536) + 1300815618982978962115796 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r470 col / rDen col % 65536) + 1098278904513333649544318 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r480 col / rDen col % 65536) + 1126983485038853108997551 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177970848892063566078977324 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_67 (col : Nat) : specialized67 col = jrNat 67 col := by
  rfl

def alphaSpecial67 (b : Nat) : Nat :=
  sumNat (fun j => (specialized67 (20*b+j) - if 67 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_67 (b : Nat) : alphaPart 67 b = alphaSpecial67 b := by
  unfold alphaPart alphaSpecial67
  simp only [specialized_correct_67]

theorem alpha_part_67_0 : alphaPart 67 0 = 5754518346362587135610242 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_1 : alphaPart 67 1 = 5926344875705716696693413 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_2 : alphaPart 67 2 = 5444596406993479874822452 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_3 : alphaPart 67 3 = 5083600393381927593668249 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_4 : alphaPart 67 4 = 4136278650385904742017684 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_5 : alphaPart 67 5 = 5319891443578779523335184 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_6 : alphaPart 67 6 = 4381110959381625137070374 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_7 : alphaPart 67 7 = 5575706839355452524002838 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_8 : alphaPart 67 8 = 4777362885639127331015380 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_9 : alphaPart 67 9 = 6518559468286618919593113 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_10 : alphaPart 67 10 = 5493280548400674473987237 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_11 : alphaPart 67 11 = 4850325346118846657054355 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_12 : alphaPart 67 12 = 5115101688650148369266793 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_13 : alphaPart 67 13 = 5780467666767882490492623 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_14 : alphaPart 67 14 = 3939559056372344739230639 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_15 : alphaPart 67 15 = 3704873958888077473524737 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_16 : alphaPart 67 16 = 4221317063083520182057205 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_17 : alphaPart 67 17 = 5381426436612227365252564 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_18 : alphaPart 67 18 = 5156214335892112277810228 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_19 : alphaPart 67 19 = 6659489115840850447292880 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_20 : alphaPart 67 20 = 4812904074009760123209152 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_21 : alphaPart 67 21 = 4742882284234853625024433 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_22 : alphaPart 67 22 = 5200330027061597873797423 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_23 : alphaPart 67 23 = 4918264582573836117302979 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_24 : alphaPart 67 24 = 4213395363201897183979486 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_25 : alphaPart 67 25 = 5439225869891398374649227 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_26 : alphaPart 67 26 = 5082877487390699574884101 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_27 : alphaPart 67 27 = 5594730872426526804356755 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_28 : alphaPart 67 28 = 5371906193676645234199891 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_29 : alphaPart 67 29 = 5585478846670609595219631 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_30 : alphaPart 67 30 = 5401652580348820485133073 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_31 : alphaPart 67 31 = 4024299709214705906960671 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_32 : alphaPart 67 32 = 3225626616334202158126890 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_33 : alphaPart 67 33 = 5841349823651937257678811 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_34 : alphaPart 67 34 = 4012787611769568221365520 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_35 : alphaPart 67 35 = 4761446948564624785343725 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_36 : alphaPart 67 36 = 4645445909259893963760874 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_37 : alphaPart 67 37 = 4687076997954381792601359 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_38 : alphaPart 67 38 = 4888142052051731288219878 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_39 : alphaPart 67 39 = 6632798180503056707656821 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_40 : alphaPart 67 40 = 4867671672276342661106379 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_41 : alphaPart 67 41 = 3865169689771746810578254 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_42 : alphaPart 67 42 = 5921211941967055002254739 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_43 : alphaPart 67 43 = 4706851425118841352056604 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_44 : alphaPart 67 44 = 5074459331615015403074085 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_45 : alphaPart 67 45 = 4363295958443412152049741 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_46 : alphaPart 67 46 = 4091394043353208842590901 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_47 : alphaPart 67 47 = 6393386113359587186266536 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_48 : alphaPart 67 48 = 5503261157331839546912270 := by
  rw [alpha_special_eq_67]
  decide +kernel
theorem alpha_part_67_49 : alphaPart 67 49 = 4344140013799045289483052 := by
  rw [alpha_special_eq_67]
  decide +kernel

def alphaValues67 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5754518346362587135610242 else (if b < 2 then 5926344875705716696693413 else 5444596406993479874822452)) else (if b < 4 then 5083600393381927593668249 else (if b < 5 then 4136278650385904742017684 else 5319891443578779523335184))) else (if b < 9 then (if b < 7 then 4381110959381625137070374 else (if b < 8 then 5575706839355452524002838 else 4777362885639127331015380)) else (if b < 10 then 6518559468286618919593113 else (if b < 11 then 5493280548400674473987237 else 4850325346118846657054355)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5115101688650148369266793 else (if b < 14 then 5780467666767882490492623 else 3939559056372344739230639)) else (if b < 16 then 3704873958888077473524737 else (if b < 17 then 4221317063083520182057205 else 5381426436612227365252564))) else (if b < 21 then (if b < 19 then 5156214335892112277810228 else (if b < 20 then 6659489115840850447292880 else 4812904074009760123209152)) else (if b < 23 then (if b < 22 then 4742882284234853625024433 else 5200330027061597873797423) else (if b < 24 then 4918264582573836117302979 else 4213395363201897183979486))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5439225869891398374649227 else (if b < 27 then 5082877487390699574884101 else 5594730872426526804356755)) else (if b < 29 then 5371906193676645234199891 else (if b < 30 then 5585478846670609595219631 else 5401652580348820485133073))) else (if b < 34 then (if b < 32 then 4024299709214705906960671 else (if b < 33 then 3225626616334202158126890 else 5841349823651937257678811)) else (if b < 35 then 4012787611769568221365520 else (if b < 36 then 4761446948564624785343725 else 4645445909259893963760874)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4687076997954381792601359 else (if b < 39 then 4888142052051731288219878 else 6632798180503056707656821)) else (if b < 41 then 4867671672276342661106379 else (if b < 42 then 3865169689771746810578254 else 5921211941967055002254739))) else (if b < 46 then (if b < 44 then 4706851425118841352056604 else (if b < 45 then 5074459331615015403074085 else 4363295958443412152049741)) else (if b < 48 then (if b < 47 then 4091394043353208842590901 else 6393386113359587186266536) else (if b < 49 then 5503261157331839546912270 else 4344140013799045289483052))))))

theorem alpha_row_67 : alphaRow 67 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 67 380000000000000000000000000 alphaValues67
  · intro b
    fin_cases b
    · exact alpha_part_67_0
    · exact alpha_part_67_1
    · exact alpha_part_67_2
    · exact alpha_part_67_3
    · exact alpha_part_67_4
    · exact alpha_part_67_5
    · exact alpha_part_67_6
    · exact alpha_part_67_7
    · exact alpha_part_67_8
    · exact alpha_part_67_9
    · exact alpha_part_67_10
    · exact alpha_part_67_11
    · exact alpha_part_67_12
    · exact alpha_part_67_13
    · exact alpha_part_67_14
    · exact alpha_part_67_15
    · exact alpha_part_67_16
    · exact alpha_part_67_17
    · exact alpha_part_67_18
    · exact alpha_part_67_19
    · exact alpha_part_67_20
    · exact alpha_part_67_21
    · exact alpha_part_67_22
    · exact alpha_part_67_23
    · exact alpha_part_67_24
    · exact alpha_part_67_25
    · exact alpha_part_67_26
    · exact alpha_part_67_27
    · exact alpha_part_67_28
    · exact alpha_part_67_29
    · exact alpha_part_67_30
    · exact alpha_part_67_31
    · exact alpha_part_67_32
    · exact alpha_part_67_33
    · exact alpha_part_67_34
    · exact alpha_part_67_35
    · exact alpha_part_67_36
    · exact alpha_part_67_37
    · exact alpha_part_67_38
    · exact alpha_part_67_39
    · exact alpha_part_67_40
    · exact alpha_part_67_41
    · exact alpha_part_67_42
    · exact alpha_part_67_43
    · exact alpha_part_67_44
    · exact alpha_part_67_45
    · exact alpha_part_67_46
    · exact alpha_part_67_47
    · exact alpha_part_67_48
    · exact alpha_part_67_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
