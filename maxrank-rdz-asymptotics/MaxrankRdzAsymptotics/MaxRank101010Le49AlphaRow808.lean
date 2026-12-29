module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized808 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r8 col / rDen col % 65536) + 1228903362544240903296016 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r18 col / rDen col % 65536) + 1419396611140494324508426 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r28 col / rDen col % 65536) + 1495436534715555516193088 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r38 col / rDen col % 65536) + 1176082761827107643007932 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r48 col / rDen col % 65536) + 1130483702841253368622069 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r58 col / rDen col % 65536) + 1037462016752933198016168 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r68 col / rDen col % 65536) + 1249562849813512843947951 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r78 col / rDen col % 65536) + 1274414907746261318512522 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r88 col / rDen col % 65536) + 1245521507335561057787581 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r98 col / rDen col % 65536) + 1112700314927243378327675 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r108 col / rDen col % 65536) + 1199880786680463231009096 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r118 col / rDen col % 65536) + 1223822501711979894121896 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r128 col / rDen col % 65536) + 1265728827814791155056286 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r138 col / rDen col % 65536) + 1138824362798375684894176 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r148 col / rDen col % 65536) + 1213888338299983794228379 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r158 col / rDen col % 65536) + 1416797275052404176138826 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r168 col / rDen col % 65536) + 1124461597358100769292585 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r178 col / rDen col % 65536) + 1193010457128892003591243 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r188 col / rDen col % 65536) + 1223077039114486603699258 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r198 col / rDen col % 65536) + 1201575516675353565704752 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r208 col / rDen col % 65536) + 1255830841568449501146473 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r218 col / rDen col % 65536) + 1208464016334243270263011 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r228 col / rDen col % 65536) + 1235273425966466844951244 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r238 col / rDen col % 65536) + 1211426974682952201787450 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r248 col / rDen col % 65536) + 1301578071154057217899102 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r258 col / rDen col % 65536) + 1252819896208232597724816 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r268 col / rDen col % 65536) + 1202222511523144837262386 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r278 col / rDen col % 65536) + 906608408792695394054952 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r288 col / rDen col % 65536) + 1132411305398571864192913 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r298 col / rDen col % 65536) + 1164677121483737941950042 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r308 col / rDen col % 65536) + 1212244941160210785641219 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r318 col / rDen col % 65536) + 1066100304320871913072873 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r328 col / rDen col % 65536) + 1209840284387567290939856 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r338 col / rDen col % 65536) + 1161520994854677548547094 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r348 col / rDen col % 65536) + 1196216257964394527215027 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r358 col / rDen col % 65536) + 763906650175623456695432 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r368 col / rDen col % 65536) + 1174546678037662662263449 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r378 col / rDen col % 65536) + 1208389996420826865898627 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r388 col / rDen col % 65536) + 1169557227423290274415438 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r398 col / rDen col % 65536) + 1239294620612447559993997 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r408 col / rDen col % 65536) + 1135998537509251144365376 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r418 col / rDen col % 65536) + 1191993095092623167700969 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r428 col / rDen col % 65536) + 1215571540054363511045926 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r438 col / rDen col % 65536) + 852678748499989357066376 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r448 col / rDen col % 65536) + 1082631900618156673879393 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r458 col / rDen col % 65536) + 1173992280414292197756439 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r468 col / rDen col % 65536) + 1262661735135405092640104 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r478 col / rDen col % 65536) + 1069027806843937132754178 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r488 col / rDen col % 65536) + 1127567225675244910021212 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176587467342509239153196626 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_808 (col : Nat) : specialized808 col = jrNat 808 col := by
  rfl

def alphaSpecial808 (b : Nat) : Nat :=
  sumNat (fun j => (specialized808 (20*b+j) - if 808 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_808 (b : Nat) : alphaPart 808 b = alphaSpecial808 b := by
  unfold alphaPart alphaSpecial808
  simp only [specialized_correct_808]

theorem alpha_part_808_0 : alphaPart 808 0 = 6474309669856551923779328 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_1 : alphaPart 808 1 = 6086903892151685139261570 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_2 : alphaPart 808 2 = 8775615209153850925004279 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_3 : alphaPart 808 3 = 4756959728383508556244983 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_4 : alphaPart 808 4 = 5919225784724651557803250 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_5 : alphaPart 808 5 = 7247720850515705904891024 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_6 : alphaPart 808 6 = 5758564963439899314305942 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_7 : alphaPart 808 7 = 5647852605079895639362712 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_8 : alphaPart 808 8 = 6360825559340197045815489 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_9 : alphaPart 808 9 = 6086817033195663841233714 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_10 : alphaPart 808 10 = 5330862020669948397593881 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_11 : alphaPart 808 11 = 8401528000372232620638355 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_12 : alphaPart 808 12 = 5882061181538351474863355 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_13 : alphaPart 808 13 = 7322854531514228225785292 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_14 : alphaPart 808 14 = 4690126974073253179565549 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_15 : alphaPart 808 15 = 5843625496291221588657428 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_16 : alphaPart 808 16 = 5474135982798404195355216 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_17 : alphaPart 808 17 = 5511719533873071188874818 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_18 : alphaPart 808 18 = 7376881663818903567584330 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_19 : alphaPart 808 19 = 6560447149932602950445946 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_20 : alphaPart 808 20 = 4997886851066323877658235 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_21 : alphaPart 808 21 = 7754346676930450996930269 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_22 : alphaPart 808 22 = 4985816234054623375174480 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_23 : alphaPart 808 23 = 7350873051468238133858494 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_24 : alphaPart 808 24 = 6648274084949191748365330 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_25 : alphaPart 808 25 = 3896709917710258750170054 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_26 : alphaPart 808 26 = 5074914139818830814118601 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_27 : alphaPart 808 27 = 5954066447123691996940600 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_28 : alphaPart 808 28 = 7665641203725069479698812 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_29 : alphaPart 808 29 = 4402843786020271481306028 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_30 : alphaPart 808 30 = 4435333943219676281703647 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_31 : alphaPart 808 31 = 5675142463753762718954910 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_32 : alphaPart 808 32 = 6232584820729849853144508 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_33 : alphaPart 808 33 = 5208395840953870557937314 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_34 : alphaPart 808 34 = 5669875716417999363941593 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_35 : alphaPart 808 35 = 5582726375756698142329755 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_36 : alphaPart 808 36 = 5207323894294812294135680 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_37 : alphaPart 808 37 = 5469974160085568813165512 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_38 : alphaPart 808 38 = 6189744222569409746817518 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_39 : alphaPart 808 39 = 4886889126195578968956127 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_40 : alphaPart 808 40 = 6168608403584780639867543 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_41 : alphaPart 808 41 = 4765715978833370403613584 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_42 : alphaPart 808 42 = 5883625495635405402184762 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_43 : alphaPart 808 43 = 5702727076560445954805663 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_44 : alphaPart 808 44 = 6119636938554824602089184 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_45 : alphaPart 808 45 = 5888427316690144044927951 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_46 : alphaPart 808 46 = 5992276141168147697588848 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_47 : alphaPart 808 47 = 5444153847813240553636240 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_48 : alphaPart 808 48 = 5990861690794255470380401 := by
  rw [alpha_special_eq_808]
  decide +kernel
theorem alpha_part_808_49 : alphaPart 808 49 = 5644231351505500891336053 := by
  rw [alpha_special_eq_808]
  decide +kernel

def alphaValues808 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6474309669856551923779328 else (if b < 2 then 6086903892151685139261570 else 8775615209153850925004279)) else (if b < 4 then 4756959728383508556244983 else (if b < 5 then 5919225784724651557803250 else 7247720850515705904891024))) else (if b < 9 then (if b < 7 then 5758564963439899314305942 else (if b < 8 then 5647852605079895639362712 else 6360825559340197045815489)) else (if b < 10 then 6086817033195663841233714 else (if b < 11 then 5330862020669948397593881 else 8401528000372232620638355)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5882061181538351474863355 else (if b < 14 then 7322854531514228225785292 else 4690126974073253179565549)) else (if b < 16 then 5843625496291221588657428 else (if b < 17 then 5474135982798404195355216 else 5511719533873071188874818))) else (if b < 21 then (if b < 19 then 7376881663818903567584330 else (if b < 20 then 6560447149932602950445946 else 4997886851066323877658235)) else (if b < 23 then (if b < 22 then 7754346676930450996930269 else 4985816234054623375174480) else (if b < 24 then 7350873051468238133858494 else 6648274084949191748365330))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3896709917710258750170054 else (if b < 27 then 5074914139818830814118601 else 5954066447123691996940600)) else (if b < 29 then 7665641203725069479698812 else (if b < 30 then 4402843786020271481306028 else 4435333943219676281703647))) else (if b < 34 then (if b < 32 then 5675142463753762718954910 else (if b < 33 then 6232584820729849853144508 else 5208395840953870557937314)) else (if b < 35 then 5669875716417999363941593 else (if b < 36 then 5582726375756698142329755 else 5207323894294812294135680)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5469974160085568813165512 else (if b < 39 then 6189744222569409746817518 else 4886889126195578968956127)) else (if b < 41 then 6168608403584780639867543 else (if b < 42 then 4765715978833370403613584 else 5883625495635405402184762))) else (if b < 46 then (if b < 44 then 5702727076560445954805663 else (if b < 45 then 6119636938554824602089184 else 5888427316690144044927951)) else (if b < 48 then (if b < 47 then 5992276141168147697588848 else 5444153847813240553636240) else (if b < 49 then 5990861690794255470380401 else 5644231351505500891336053))))))

theorem alpha_row_808 : alphaRow 808 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 808 380000000000000000000000000 alphaValues808
  · intro b
    fin_cases b
    · exact alpha_part_808_0
    · exact alpha_part_808_1
    · exact alpha_part_808_2
    · exact alpha_part_808_3
    · exact alpha_part_808_4
    · exact alpha_part_808_5
    · exact alpha_part_808_6
    · exact alpha_part_808_7
    · exact alpha_part_808_8
    · exact alpha_part_808_9
    · exact alpha_part_808_10
    · exact alpha_part_808_11
    · exact alpha_part_808_12
    · exact alpha_part_808_13
    · exact alpha_part_808_14
    · exact alpha_part_808_15
    · exact alpha_part_808_16
    · exact alpha_part_808_17
    · exact alpha_part_808_18
    · exact alpha_part_808_19
    · exact alpha_part_808_20
    · exact alpha_part_808_21
    · exact alpha_part_808_22
    · exact alpha_part_808_23
    · exact alpha_part_808_24
    · exact alpha_part_808_25
    · exact alpha_part_808_26
    · exact alpha_part_808_27
    · exact alpha_part_808_28
    · exact alpha_part_808_29
    · exact alpha_part_808_30
    · exact alpha_part_808_31
    · exact alpha_part_808_32
    · exact alpha_part_808_33
    · exact alpha_part_808_34
    · exact alpha_part_808_35
    · exact alpha_part_808_36
    · exact alpha_part_808_37
    · exact alpha_part_808_38
    · exact alpha_part_808_39
    · exact alpha_part_808_40
    · exact alpha_part_808_41
    · exact alpha_part_808_42
    · exact alpha_part_808_43
    · exact alpha_part_808_44
    · exact alpha_part_808_45
    · exact alpha_part_808_46
    · exact alpha_part_808_47
    · exact alpha_part_808_48
    · exact alpha_part_808_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
