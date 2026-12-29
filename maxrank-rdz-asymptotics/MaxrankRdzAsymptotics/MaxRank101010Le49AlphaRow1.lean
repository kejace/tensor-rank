module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized1 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177053774512655875135941118 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_1 (col : Nat) : specialized1 col = jrNat 1 col := by
  rfl

def alphaSpecial1 (b : Nat) : Nat :=
  sumNat (fun j => (specialized1 (20*b+j) - if 1 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_1 (b : Nat) : alphaPart 1 b = alphaSpecial1 b := by
  unfold alphaPart alphaSpecial1
  simp only [specialized_correct_1]

theorem alpha_part_1_0 : alphaPart 1 0 = 5489005367231279036173147 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_1 : alphaPart 1 1 = 5482139135670084500088691 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_2 : alphaPart 1 2 = 3314659167285815605390493 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_3 : alphaPart 1 3 = 5507736128006513500461066 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_4 : alphaPart 1 4 = 5296359544820883022596654 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_5 : alphaPart 1 5 = 5196697289858899380594252 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_6 : alphaPart 1 6 = 6876238509126378107365554 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_7 : alphaPart 1 7 = 6221563253658651232654667 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_8 : alphaPart 1 8 = 5243272887863618302379030 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_9 : alphaPart 1 9 = 5186487679643342512353958 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_10 : alphaPart 1 10 = 4580778841524563728654301 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_11 : alphaPart 1 11 = 5138247317472473868150199 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_12 : alphaPart 1 12 = 4531536998454703578813238 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_13 : alphaPart 1 13 = 5134531473011912679163757 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_14 : alphaPart 1 14 = 5491936436335636984943492 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_15 : alphaPart 1 15 = 4725818869811054697437730 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_16 : alphaPart 1 16 = 5781415101145707883507124 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_17 : alphaPart 1 17 = 5414227963173108316609835 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_18 : alphaPart 1 18 = 5397777643734842080562698 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_19 : alphaPart 1 19 = 5607998751870565851946104 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_20 : alphaPart 1 20 = 4881439352245433452774368 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_21 : alphaPart 1 21 = 6287279457016858493971772 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_22 : alphaPart 1 22 = 5095650653832679489960886 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_23 : alphaPart 1 23 = 5559395887866173596612381 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_24 : alphaPart 1 24 = 5154808363505740992573211 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_25 : alphaPart 1 25 = 5407818969140125849462356 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_26 : alphaPart 1 26 = 5545142969456032806961853 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_27 : alphaPart 1 27 = 5847543697916184535398409 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_28 : alphaPart 1 28 = 4830755420351877704736976 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_29 : alphaPart 1 29 = 4886625140072516649545775 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_30 : alphaPart 1 30 = 5648817126582571383920373 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_31 : alphaPart 1 31 = 5603451643104815122325287 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_32 : alphaPart 1 32 = 5540959878694692216448882 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_33 : alphaPart 1 33 = 5244134741404992665832804 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_34 : alphaPart 1 34 = 5214821736793324502411677 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_35 : alphaPart 1 35 = 6018648141294790637984448 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_36 : alphaPart 1 36 = 5169077243035443981740630 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_37 : alphaPart 1 37 = 4096826271607287875324982 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_38 : alphaPart 1 38 = 6084339610591076913276865 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_39 : alphaPart 1 39 = 6418852172051942930385726 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_40 : alphaPart 1 40 = 5045039876818618788699423 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_41 : alphaPart 1 41 = 4314215545256404409197442 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_42 : alphaPart 1 42 = 5716302416159678413868636 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_43 : alphaPart 1 43 = 5515920081649139044148306 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_44 : alphaPart 1 44 = 5901846297451559417303536 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_45 : alphaPart 1 45 = 6375870588052156592871135 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_46 : alphaPart 1 46 = 4643934598515536171706328 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_47 : alphaPart 1 47 = 5513082460883480124827204 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_48 : alphaPart 1 48 = 5506019087741952266504362 := by
  rw [alpha_special_eq_1]
  decide +kernel
theorem alpha_part_1_49 : alphaPart 1 49 = 4258101289633113775167251 := by
  rw [alpha_special_eq_1]
  decide +kernel

def alphaValues1 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5489005367231279036173147 else (if b < 2 then 5482139135670084500088691 else 3314659167285815605390493)) else (if b < 4 then 5507736128006513500461066 else (if b < 5 then 5296359544820883022596654 else 5196697289858899380594252))) else (if b < 9 then (if b < 7 then 6876238509126378107365554 else (if b < 8 then 6221563253658651232654667 else 5243272887863618302379030)) else (if b < 10 then 5186487679643342512353958 else (if b < 11 then 4580778841524563728654301 else 5138247317472473868150199)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4531536998454703578813238 else (if b < 14 then 5134531473011912679163757 else 5491936436335636984943492)) else (if b < 16 then 4725818869811054697437730 else (if b < 17 then 5781415101145707883507124 else 5414227963173108316609835))) else (if b < 21 then (if b < 19 then 5397777643734842080562698 else (if b < 20 then 5607998751870565851946104 else 4881439352245433452774368)) else (if b < 23 then (if b < 22 then 6287279457016858493971772 else 5095650653832679489960886) else (if b < 24 then 5559395887866173596612381 else 5154808363505740992573211))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5407818969140125849462356 else (if b < 27 then 5545142969456032806961853 else 5847543697916184535398409)) else (if b < 29 then 4830755420351877704736976 else (if b < 30 then 4886625140072516649545775 else 5648817126582571383920373))) else (if b < 34 then (if b < 32 then 5603451643104815122325287 else (if b < 33 then 5540959878694692216448882 else 5244134741404992665832804)) else (if b < 35 then 5214821736793324502411677 else (if b < 36 then 6018648141294790637984448 else 5169077243035443981740630)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4096826271607287875324982 else (if b < 39 then 6084339610591076913276865 else 6418852172051942930385726)) else (if b < 41 then 5045039876818618788699423 else (if b < 42 then 4314215545256404409197442 else 5716302416159678413868636))) else (if b < 46 then (if b < 44 then 5515920081649139044148306 else (if b < 45 then 5901846297451559417303536 else 6375870588052156592871135)) else (if b < 48 then (if b < 47 then 4643934598515536171706328 else 5513082460883480124827204) else (if b < 49 then 5506019087741952266504362 else 4258101289633113775167251))))))

theorem alpha_row_1 : alphaRow 1 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 1 380000000000000000000000000 alphaValues1
  · intro b
    fin_cases b
    · exact alpha_part_1_0
    · exact alpha_part_1_1
    · exact alpha_part_1_2
    · exact alpha_part_1_3
    · exact alpha_part_1_4
    · exact alpha_part_1_5
    · exact alpha_part_1_6
    · exact alpha_part_1_7
    · exact alpha_part_1_8
    · exact alpha_part_1_9
    · exact alpha_part_1_10
    · exact alpha_part_1_11
    · exact alpha_part_1_12
    · exact alpha_part_1_13
    · exact alpha_part_1_14
    · exact alpha_part_1_15
    · exact alpha_part_1_16
    · exact alpha_part_1_17
    · exact alpha_part_1_18
    · exact alpha_part_1_19
    · exact alpha_part_1_20
    · exact alpha_part_1_21
    · exact alpha_part_1_22
    · exact alpha_part_1_23
    · exact alpha_part_1_24
    · exact alpha_part_1_25
    · exact alpha_part_1_26
    · exact alpha_part_1_27
    · exact alpha_part_1_28
    · exact alpha_part_1_29
    · exact alpha_part_1_30
    · exact alpha_part_1_31
    · exact alpha_part_1_32
    · exact alpha_part_1_33
    · exact alpha_part_1_34
    · exact alpha_part_1_35
    · exact alpha_part_1_36
    · exact alpha_part_1_37
    · exact alpha_part_1_38
    · exact alpha_part_1_39
    · exact alpha_part_1_40
    · exact alpha_part_1_41
    · exact alpha_part_1_42
    · exact alpha_part_1_43
    · exact alpha_part_1_44
    · exact alpha_part_1_45
    · exact alpha_part_1_46
    · exact alpha_part_1_47
    · exact alpha_part_1_48
    · exact alpha_part_1_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
