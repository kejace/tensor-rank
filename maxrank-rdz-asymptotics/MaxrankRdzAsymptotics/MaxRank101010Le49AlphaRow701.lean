module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized701 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r7 col / rDen col % 65536) + 953059736774110392261640 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r17 col / rDen col % 65536) + 1182875791893788262636856 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r27 col / rDen col % 65536) + 1349358219236126805268524 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r37 col / rDen col % 65536) + 1105957643766422638997364 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r47 col / rDen col % 65536) + 1388316412297080031937095 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r57 col / rDen col % 65536) + 1187328551139841208893906 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r67 col / rDen col % 65536) + 947008291089681366292771 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r77 col / rDen col % 65536) + 1196020531809320943063438 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r87 col / rDen col % 65536) + 990021162570377603034288 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r97 col / rDen col % 65536) + 1208502353084797630504378 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r107 col / rDen col % 65536) + 1216864522891335844381999 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r117 col / rDen col % 65536) + 1213626400589177705191614 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r127 col / rDen col % 65536) + 1212382637671837589955246 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r137 col / rDen col % 65536) + 1181125492719684277326215 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r147 col / rDen col % 65536) + 1198786962641424862838716 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r157 col / rDen col % 65536) + 1203247460215747024125498 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r167 col / rDen col % 65536) + 1267837499738675084413526 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r177 col / rDen col % 65536) + 1183255721861883810799028 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r187 col / rDen col % 65536) + 1267807807638466624709788 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r197 col / rDen col % 65536) + 1063067015173322357325376 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r207 col / rDen col % 65536) + 1203823801579762196811630 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r217 col / rDen col % 65536) + 1180294705140178482296960 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r227 col / rDen col % 65536) + 1393456807403429368012656 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r237 col / rDen col % 65536) + 1297390289953401985882300 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r247 col / rDen col % 65536) + 1090661875876729882133041 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r257 col / rDen col % 65536) + 1175509609169277727910536 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r267 col / rDen col % 65536) + 1211704087795996512515984 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r277 col / rDen col % 65536) + 1211425488561399811594115 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r287 col / rDen col % 65536) + 1209336351869729879115433 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r297 col / rDen col % 65536) + 1195859047786046124445696 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r307 col / rDen col % 65536) + 1155769728620799920362736 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r317 col / rDen col % 65536) + 1228711953474287076240205 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r327 col / rDen col % 65536) + 1000495356100905056339707 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r337 col / rDen col % 65536) + 1114112720758353815668747 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r347 col / rDen col % 65536) + 1145297016580463894164768 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r357 col / rDen col % 65536) + 1211577758734829244695632 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r367 col / rDen col % 65536) + 1248263199159625834448366 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r377 col / rDen col % 65536) + 1238868149737211723889004 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r387 col / rDen col % 65536) + 1211296149597669026353936 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r397 col / rDen col % 65536) + 1204908505951760478707752 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r407 col / rDen col % 65536) + 1498603320608930936824864 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r417 col / rDen col % 65536) + 1358749803618455368322147 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r427 col / rDen col % 65536) + 1224418530732280372915303 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r437 col / rDen col % 65536) + 1129809217477948079358342 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r447 col / rDen col % 65536) + 1394996468744493733427065 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r457 col / rDen col % 65536) + 1208279942390607137835598 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r467 col / rDen col % 65536) + 1208639413349744765707250 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r477 col / rDen col % 65536) + 1227882032101648543051620 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r487 col / rDen col % 65536) + 1268531133548479351017520 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 179017263275684041843398500 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_701 (col : Nat) : specialized701 col = jrNat 701 col := by
  rfl

def alphaSpecial701 (b : Nat) : Nat :=
  sumNat (fun j => (specialized701 (20*b+j) - if 701 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_701 (b : Nat) : alphaPart 701 b = alphaSpecial701 b := by
  unfold alphaPart alphaSpecial701
  simp only [specialized_correct_701]

theorem alpha_part_701_0 : alphaPart 701 0 = 3655609066967708537356693 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_1 : alphaPart 701 1 = 7453219601088845058737847 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_2 : alphaPart 701 2 = 4714261513937190552233924 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_3 : alphaPart 701 3 = 5013605499583385060324998 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_4 : alphaPart 701 4 = 6341100075179492951797875 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_5 : alphaPart 701 5 = 5200261649295997757179465 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_6 : alphaPart 701 6 = 6234761405210238919228516 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_7 : alphaPart 701 7 = 5143314440183805597916006 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_8 : alphaPart 701 8 = 5597414659259359251735203 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_9 : alphaPart 701 9 = 5960457003075627795165201 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_10 : alphaPart 701 10 = 6684132829225385048402104 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_11 : alphaPart 701 11 = 5852753980140677504983628 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_12 : alphaPart 701 12 = 5633054661410666341184497 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_13 : alphaPart 701 13 = 5890309870492965420460427 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_14 : alphaPart 701 14 = 6029787374148858835719261 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_15 : alphaPart 701 15 = 5011251349182403669585795 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_16 : alphaPart 701 16 = 4801641395985626006639625 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_17 : alphaPart 701 17 = 5742091825000238564755299 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_18 : alphaPart 701 18 = 5325552965507300280471043 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_19 : alphaPart 701 19 = 6135040931723126908571769 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_20 : alphaPart 701 20 = 4126184141532742728232483 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_21 : alphaPart 701 21 = 5345315905300831164799106 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_22 : alphaPart 701 22 = 6156295705177677609866851 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_23 : alphaPart 701 23 = 6300631116704158452851423 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_24 : alphaPart 701 24 = 4538532502185826081166229 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_25 : alphaPart 701 25 = 4369678209488176182517372 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_26 : alphaPart 701 26 = 6163545014667078772804719 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_27 : alphaPart 701 27 = 5799174075050854906632641 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_28 : alphaPart 701 28 = 7007349963592878157292729 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_29 : alphaPart 701 29 = 5060184177804657398407898 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_30 : alphaPart 701 30 = 4909974679311473894825172 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_31 : alphaPart 701 31 = 7039496484510154491713473 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_32 : alphaPart 701 32 = 5695163239422950794804167 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_33 : alphaPart 701 33 = 5285152325396061340486666 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_34 : alphaPart 701 34 = 4149136650904956663332159 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_35 : alphaPart 701 35 = 6367199916885472295327660 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_36 : alphaPart 701 36 = 5497607793799567459017521 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_37 : alphaPart 701 37 = 3194558993962326691680099 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_38 : alphaPart 701 38 = 5865499181678930356094150 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_39 : alphaPart 701 39 = 5333487152472063556280605 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_40 : alphaPart 701 40 = 4349845011377203206815468 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_41 : alphaPart 701 41 = 4756994100616422894364624 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_42 : alphaPart 701 42 = 5147808090039484827920618 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_43 : alphaPart 701 43 = 6803134610826506196393460 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_44 : alphaPart 701 44 = 5565470752468903995729694 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_45 : alphaPart 701 45 = 6118029963325741072479843 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_46 : alphaPart 701 46 = 6811774677428411627106859 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_47 : alphaPart 701 47 = 5425961739764878821110203 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_48 : alphaPart 701 48 = 6339643030964425605549312 := by
  rw [alpha_special_eq_701]
  decide +kernel
theorem alpha_part_701_49 : alphaPart 701 49 = 5216762896477133195317415 := by
  rw [alpha_special_eq_701]
  decide +kernel

def alphaValues701 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3655609066967708537356693 else (if b < 2 then 7453219601088845058737847 else 4714261513937190552233924)) else (if b < 4 then 5013605499583385060324998 else (if b < 5 then 6341100075179492951797875 else 5200261649295997757179465))) else (if b < 9 then (if b < 7 then 6234761405210238919228516 else (if b < 8 then 5143314440183805597916006 else 5597414659259359251735203)) else (if b < 10 then 5960457003075627795165201 else (if b < 11 then 6684132829225385048402104 else 5852753980140677504983628)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5633054661410666341184497 else (if b < 14 then 5890309870492965420460427 else 6029787374148858835719261)) else (if b < 16 then 5011251349182403669585795 else (if b < 17 then 4801641395985626006639625 else 5742091825000238564755299))) else (if b < 21 then (if b < 19 then 5325552965507300280471043 else (if b < 20 then 6135040931723126908571769 else 4126184141532742728232483)) else (if b < 23 then (if b < 22 then 5345315905300831164799106 else 6156295705177677609866851) else (if b < 24 then 6300631116704158452851423 else 4538532502185826081166229))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4369678209488176182517372 else (if b < 27 then 6163545014667078772804719 else 5799174075050854906632641)) else (if b < 29 then 7007349963592878157292729 else (if b < 30 then 5060184177804657398407898 else 4909974679311473894825172))) else (if b < 34 then (if b < 32 then 7039496484510154491713473 else (if b < 33 then 5695163239422950794804167 else 5285152325396061340486666)) else (if b < 35 then 4149136650904956663332159 else (if b < 36 then 6367199916885472295327660 else 5497607793799567459017521)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3194558993962326691680099 else (if b < 39 then 5865499181678930356094150 else 5333487152472063556280605)) else (if b < 41 then 4349845011377203206815468 else (if b < 42 then 4756994100616422894364624 else 5147808090039484827920618))) else (if b < 46 then (if b < 44 then 6803134610826506196393460 else (if b < 45 then 5565470752468903995729694 else 6118029963325741072479843)) else (if b < 48 then (if b < 47 then 6811774677428411627106859 else 5425961739764878821110203) else (if b < 49 then 6339643030964425605549312 else 5216762896477133195317415))))))

theorem alpha_row_701 : alphaRow 701 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 701 380000000000000000000000000 alphaValues701
  · intro b
    fin_cases b
    · exact alpha_part_701_0
    · exact alpha_part_701_1
    · exact alpha_part_701_2
    · exact alpha_part_701_3
    · exact alpha_part_701_4
    · exact alpha_part_701_5
    · exact alpha_part_701_6
    · exact alpha_part_701_7
    · exact alpha_part_701_8
    · exact alpha_part_701_9
    · exact alpha_part_701_10
    · exact alpha_part_701_11
    · exact alpha_part_701_12
    · exact alpha_part_701_13
    · exact alpha_part_701_14
    · exact alpha_part_701_15
    · exact alpha_part_701_16
    · exact alpha_part_701_17
    · exact alpha_part_701_18
    · exact alpha_part_701_19
    · exact alpha_part_701_20
    · exact alpha_part_701_21
    · exact alpha_part_701_22
    · exact alpha_part_701_23
    · exact alpha_part_701_24
    · exact alpha_part_701_25
    · exact alpha_part_701_26
    · exact alpha_part_701_27
    · exact alpha_part_701_28
    · exact alpha_part_701_29
    · exact alpha_part_701_30
    · exact alpha_part_701_31
    · exact alpha_part_701_32
    · exact alpha_part_701_33
    · exact alpha_part_701_34
    · exact alpha_part_701_35
    · exact alpha_part_701_36
    · exact alpha_part_701_37
    · exact alpha_part_701_38
    · exact alpha_part_701_39
    · exact alpha_part_701_40
    · exact alpha_part_701_41
    · exact alpha_part_701_42
    · exact alpha_part_701_43
    · exact alpha_part_701_44
    · exact alpha_part_701_45
    · exact alpha_part_701_46
    · exact alpha_part_701_47
    · exact alpha_part_701_48
    · exact alpha_part_701_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
