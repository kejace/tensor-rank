module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized61 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 175921657654306098847436064 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_61 (col : Nat) : specialized61 col = jrNat 61 col := by
  rfl

def alphaSpecial61 (b : Nat) : Nat :=
  sumNat (fun j => (specialized61 (20*b+j) - if 61 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_61 (b : Nat) : alphaPart 61 b = alphaSpecial61 b := by
  unfold alphaPart alphaSpecial61
  simp only [specialized_correct_61]

theorem alpha_part_61_0 : alphaPart 61 0 = 5137699847223867522717688 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_1 : alphaPart 61 1 = 7011239409272106346329264 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_2 : alphaPart 61 2 = 5975208211471518213401542 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_3 : alphaPart 61 3 = 5621605413980423133389022 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_4 : alphaPart 61 4 = 5591196498724187525869040 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_5 : alphaPart 61 5 = 4688510392824025377206032 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_6 : alphaPart 61 6 = 6856644456778325638980448 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_7 : alphaPart 61 7 = 6915801580043742405544015 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_8 : alphaPart 61 8 = 5094806891022582736450636 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_9 : alphaPart 61 9 = 5087227189329099220732174 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_10 : alphaPart 61 10 = 5944855049493663006227539 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_11 : alphaPart 61 11 = 6956863775832022683255093 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_12 : alphaPart 61 12 = 5583097453853670826082002 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_13 : alphaPart 61 13 = 5511892053750278893400462 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_14 : alphaPart 61 14 = 7065893739260107030899958 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_15 : alphaPart 61 15 = 4984445489802336826273695 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_16 : alphaPart 61 16 = 5365804751955590692903558 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_17 : alphaPart 61 17 = 4912514353491700023750552 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_18 : alphaPart 61 18 = 5856106143005038029104140 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_19 : alphaPart 61 19 = 6781755563988207865258040 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_20 : alphaPart 61 20 = 6363514413629336605945656 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_21 : alphaPart 61 21 = 4331376574700543491124753 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_22 : alphaPart 61 22 = 5036652081060916195733360 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_23 : alphaPart 61 23 = 6084076930023137859601250 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_24 : alphaPart 61 24 = 6083453238486693470919710 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_25 : alphaPart 61 25 = 5647155417400137780643367 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_26 : alphaPart 61 26 = 5892432915909202888777277 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_27 : alphaPart 61 27 = 6473179417774661655555091 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_28 : alphaPart 61 28 = 3614014625893578293225700 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_29 : alphaPart 61 29 = 6351163402272657190976414 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_30 : alphaPart 61 30 = 5597667690260688790394269 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_31 : alphaPart 61 31 = 4324151986703086976430327 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_32 : alphaPart 61 32 = 6455280252266516875795554 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_33 : alphaPart 61 33 = 5154254807915307168791323 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_34 : alphaPart 61 34 = 5045841233035410854139484 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_35 : alphaPart 61 35 = 5694662864872463870088800 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_36 : alphaPart 61 36 = 5923908027049155704033642 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_37 : alphaPart 61 37 = 5591560451487171575653954 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_38 : alphaPart 61 38 = 6435494149226357612643733 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_39 : alphaPart 61 39 = 6021244819671095172373830 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_40 : alphaPart 61 40 = 5183689732951335624509453 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_41 : alphaPart 61 41 = 5379902593938682260618110 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_42 : alphaPart 61 42 = 6786912979617810663632733 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_43 : alphaPart 61 43 = 7072163636327595362897922 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_44 : alphaPart 61 44 = 4852185897806775931576021 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_45 : alphaPart 61 45 = 4851715621175746872395224 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_46 : alphaPart 61 46 = 5603397973863844506448840 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_47 : alphaPart 61 47 = 4619483804820327017428190 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_48 : alphaPart 61 48 = 5527782854980935385246370 := by
  rw [alpha_special_eq_61]
  decide +kernel
theorem alpha_part_61_49 : alphaPart 61 49 = 5571786976538866401646129 := by
  rw [alpha_special_eq_61]
  decide +kernel

def alphaValues61 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5137699847223867522717688 else (if b < 2 then 7011239409272106346329264 else 5975208211471518213401542)) else (if b < 4 then 5621605413980423133389022 else (if b < 5 then 5591196498724187525869040 else 4688510392824025377206032))) else (if b < 9 then (if b < 7 then 6856644456778325638980448 else (if b < 8 then 6915801580043742405544015 else 5094806891022582736450636)) else (if b < 10 then 5087227189329099220732174 else (if b < 11 then 5944855049493663006227539 else 6956863775832022683255093)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5583097453853670826082002 else (if b < 14 then 5511892053750278893400462 else 7065893739260107030899958)) else (if b < 16 then 4984445489802336826273695 else (if b < 17 then 5365804751955590692903558 else 4912514353491700023750552))) else (if b < 21 then (if b < 19 then 5856106143005038029104140 else (if b < 20 then 6781755563988207865258040 else 6363514413629336605945656)) else (if b < 23 then (if b < 22 then 4331376574700543491124753 else 5036652081060916195733360) else (if b < 24 then 6084076930023137859601250 else 6083453238486693470919710))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5647155417400137780643367 else (if b < 27 then 5892432915909202888777277 else 6473179417774661655555091)) else (if b < 29 then 3614014625893578293225700 else (if b < 30 then 6351163402272657190976414 else 5597667690260688790394269))) else (if b < 34 then (if b < 32 then 4324151986703086976430327 else (if b < 33 then 6455280252266516875795554 else 5154254807915307168791323)) else (if b < 35 then 5045841233035410854139484 else (if b < 36 then 5694662864872463870088800 else 5923908027049155704033642)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5591560451487171575653954 else (if b < 39 then 6435494149226357612643733 else 6021244819671095172373830)) else (if b < 41 then 5183689732951335624509453 else (if b < 42 then 5379902593938682260618110 else 6786912979617810663632733))) else (if b < 46 then (if b < 44 then 7072163636327595362897922 else (if b < 45 then 4852185897806775931576021 else 4851715621175746872395224)) else (if b < 48 then (if b < 47 then 5603397973863844506448840 else 4619483804820327017428190) else (if b < 49 then 5527782854980935385246370 else 5571786976538866401646129))))))

theorem alpha_row_61 : alphaRow 61 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 61 380000000000000000000000000 alphaValues61
  · intro b
    fin_cases b
    · exact alpha_part_61_0
    · exact alpha_part_61_1
    · exact alpha_part_61_2
    · exact alpha_part_61_3
    · exact alpha_part_61_4
    · exact alpha_part_61_5
    · exact alpha_part_61_6
    · exact alpha_part_61_7
    · exact alpha_part_61_8
    · exact alpha_part_61_9
    · exact alpha_part_61_10
    · exact alpha_part_61_11
    · exact alpha_part_61_12
    · exact alpha_part_61_13
    · exact alpha_part_61_14
    · exact alpha_part_61_15
    · exact alpha_part_61_16
    · exact alpha_part_61_17
    · exact alpha_part_61_18
    · exact alpha_part_61_19
    · exact alpha_part_61_20
    · exact alpha_part_61_21
    · exact alpha_part_61_22
    · exact alpha_part_61_23
    · exact alpha_part_61_24
    · exact alpha_part_61_25
    · exact alpha_part_61_26
    · exact alpha_part_61_27
    · exact alpha_part_61_28
    · exact alpha_part_61_29
    · exact alpha_part_61_30
    · exact alpha_part_61_31
    · exact alpha_part_61_32
    · exact alpha_part_61_33
    · exact alpha_part_61_34
    · exact alpha_part_61_35
    · exact alpha_part_61_36
    · exact alpha_part_61_37
    · exact alpha_part_61_38
    · exact alpha_part_61_39
    · exact alpha_part_61_40
    · exact alpha_part_61_41
    · exact alpha_part_61_42
    · exact alpha_part_61_43
    · exact alpha_part_61_44
    · exact alpha_part_61_45
    · exact alpha_part_61_46
    · exact alpha_part_61_47
    · exact alpha_part_61_48
    · exact alpha_part_61_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
