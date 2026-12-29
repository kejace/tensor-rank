module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized50 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1231273212570628142573272 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r495 col / rDen col % 65536) + 1232578693750907851087774 * (r980 col / rDen col % 65536))) + (1147281519188393142183292 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r505 col / rDen col % 65536) + 1326113715475382978988416 * (r990 col / rDen col % 65536))) + (1195309154374412762038171 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r515 col / rDen col % 65536) + 1173350369921288811806696 * (r1000 col / rDen col % 65536))) + (1251673268872075887520594 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r525 col / rDen col % 65536) + 1261315208175013630045828 * (r1010 col / rDen col % 65536))) + (1202012513726515218685916 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r535 col / rDen col % 65536) + 1222458368995825658024576 * (r1020 col / rDen col % 65536))) + (1191904928889169091903301 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r545 col / rDen col % 65536) + 1137560296000557839487451 * (r1030 col / rDen col % 65536))) + (1168110873473065262110353 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r555 col / rDen col % 65536) + 1141271449266086371596017 * (r1040 col / rDen col % 65536))) + (1178742132755341167675338 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r565 col / rDen col % 65536) + 1290851700615160691509984 * (r1050 col / rDen col % 65536))) + (1156289437990523526380381 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r575 col / rDen col % 65536) + 1148368163152675105880338 * (r1060 col / rDen col % 65536))) + (1210093443765515655225600 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r585 col / rDen col % 65536) + 1202481865359597121236864 * (r1070 col / rDen col % 65536))) + (1316310864127065014683976 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r595 col / rDen col % 65536) + 1269707039834545513380376 * (r1080 col / rDen col % 65536))) + (1174719941869472061243016 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r605 col / rDen col % 65536) + 1256916748401051930096664 * (r1090 col / rDen col % 65536))) + (1213803104688171827804886 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r615 col / rDen col % 65536) + 1195381217030349541042594 * (r1100 col / rDen col % 65536))) + (1187213961556990600001549 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r625 col / rDen col % 65536) + 1183710938479699864178532 * (r1110 col / rDen col % 65536))) + (1269442952162796819115120 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r635 col / rDen col % 65536) + 1208856621911318814773392 * (r1120 col / rDen col % 65536))) + (1219601564354629762741880 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r645 col / rDen col % 65536) + 1219151388404408444693936 * (r1130 col / rDen col % 65536))) + (1220059439108427015033502 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r655 col / rDen col % 65536) + 1199112257951937971558136 * (r1140 col / rDen col % 65536))) + (1205614120849112789026692 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r665 col / rDen col % 65536) + 1237463014210234615985920 * (r1150 col / rDen col % 65536))) + (1268194904118645862916176 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r675 col / rDen col % 65536) + 1272399709775640197126176 * (r1160 col / rDen col % 65536))) + (1234629286784505818810080 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r685 col / rDen col % 65536) + 1208178736338077578181440 * (r1170 col / rDen col % 65536))) + (1174961998609646846816201 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r695 col / rDen col % 65536) + 904982622641831436662101 * (r1180 col / rDen col % 65536))) + (1260273457027710320472758 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r705 col / rDen col % 65536) + 1224029220576103969428396 * (r1190 col / rDen col % 65536))) + (1116905881192594445510109 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r715 col / rDen col % 65536) + 1452036104030739024355335 * (r1200 col / rDen col % 65536))) + (1169102794801259744311712 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r725 col / rDen col % 65536) + 1195807690839427857382056 * (r1210 col / rDen col % 65536))) + (1200961068443608143448567 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r735 col / rDen col % 65536) + 1201871745084982857004464 * (r1220 col / rDen col % 65536))) + (1228427731729564031976484 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r745 col / rDen col % 65536) + 1157461471652317584989188 * (r1230 col / rDen col % 65536))) + (1257680370442110658775256 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r755 col / rDen col % 65536) + 1124160573510276592428256 * (r1240 col / rDen col % 65536))) + (1170261766106016814229458 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r765 col / rDen col % 65536) + 1197908897244981413596276 * (r1250 col / rDen col % 65536))) + (1345876257443476042699861 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r775 col / rDen col % 65536) + 1228621917292545290928907 * (r1260 col / rDen col % 65536))) + (1200125658534154271274338 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r785 col / rDen col % 65536) + 1275957827467663442830014 * (r1270 col / rDen col % 65536))) + (1193969534748967082511770 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r795 col / rDen col % 65536) + 1205656779274838907993354 * (r1280 col / rDen col % 65536))) + (1204901649370284282995048 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r805 col / rDen col % 65536) + 1158968079435518645380328 * (r1290 col / rDen col % 65536))) + (1343345572221644941172290 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r815 col / rDen col % 65536) + 1505901203245988375933166 * (r1300 col / rDen col % 65536))) + (1250788144691525917360874 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r825 col / rDen col % 65536) + 1253469940459463019659972 * (r1310 col / rDen col % 65536))) + (1287672821543978344862756 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r835 col / rDen col % 65536) + 1204081734061320044494916 * (r1320 col / rDen col % 65536))) + (1285107189691148395529376 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r845 col / rDen col % 65536) + 1146684605238640511103776 * (r1330 col / rDen col % 65536))) + (1189654904465448519686144 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r855 col / rDen col % 65536) + 1096909304789202982172624 * (r1340 col / rDen col % 65536))) + (1045919294373231867170277 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r865 col / rDen col % 65536) + 1054611917700731468005601 * (r1350 col / rDen col % 65536))) + (1475206717123345599322399 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r875 col / rDen col % 65536) + 1255138290853437113171205 * (r1360 col / rDen col % 65536))) + (1020650871194405561475520 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r885 col / rDen col % 65536) + 1263562664345698671896448 * (r1370 col / rDen col % 65536))) + (1172299655010158293837068 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r895 col / rDen col % 65536) + 1277426158364989782258500 * (r1380 col / rDen col % 65536))) + (1220074294003379060121984 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r905 col / rDen col % 65536) + 1152273677195185256370256 * (r1390 col / rDen col % 65536))) + (1249173145733818653478898 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r915 col / rDen col % 65536) + 1231068601708717790196244 * (r1400 col / rDen col % 65536))) + (1215768062250540572207836 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r925 col / rDen col % 65536) + 1191653312724808502924116 * (r1410 col / rDen col % 65536))) + (1209152388330382345125103 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r935 col / rDen col % 65536) + 1208644092566636465458663 * (r1420 col / rDen col % 65536))) + (1055787992848680149392885 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r945 col / rDen col % 65536) + 1009097636276743161209884 * (r1430 col / rDen col % 65536))) + (1154934666336388994845555 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r955 col / rDen col % 65536) + 907233559760060863720156 * (r1440 col / rDen col % 65536))) + (1232808555613774322956077 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r965 col / rDen col % 65536) + 1302029410525798470812349 * (r1450 col / rDen col % 65536))) + (1184849379304044275109698 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r975 col / rDen col % 65536) + 1232720528298675182524601 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179392563258825875825399310 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_50 (col : Nat) : specialized50 col = jrNat 50 col := by
  rfl

def alphaSpecial50 (b : Nat) : Nat :=
  sumNat (fun j => (specialized50 (20*b+j) - if 50 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_50 (b : Nat) : alphaPart 50 b = alphaSpecial50 b := by
  unfold alphaPart alphaSpecial50
  simp only [specialized_correct_50]

theorem alpha_part_50_0 : alphaPart 50 0 = 5348010827560047985404232 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_1 : alphaPart 50 1 = 5675837492617656032835613 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_2 : alphaPart 50 2 = 5211447543046594476354759 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_3 : alphaPart 50 3 = 6158128156813856931267566 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_4 : alphaPart 50 4 = 4535763407228347523800332 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_5 : alphaPart 50 5 = 4879768564455869604827764 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_6 : alphaPart 50 6 = 5449028285078467356212246 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_7 : alphaPart 50 7 = 4777873677122739832435969 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_8 : alphaPart 50 8 = 5104980525989440746602725 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_9 : alphaPart 50 9 = 5771899654126276896577531 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_10 : alphaPart 50 10 = 5366643766115007188759084 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_11 : alphaPart 50 11 = 5896018029816795028694626 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_12 : alphaPart 50 12 = 5497669305892366157182406 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_13 : alphaPart 50 13 = 4755837613277153177774735 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_14 : alphaPart 50 14 = 4631632808447829718586056 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_15 : alphaPart 50 15 = 4632414193072680188057283 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_16 : alphaPart 50 16 = 6665123972948262753368935 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_17 : alphaPart 50 17 = 6362828366310764688592200 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_18 : alphaPart 50 18 = 5358600218600799955647868 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_19 : alphaPart 50 19 = 4809710721607747530768313 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_20 : alphaPart 50 20 = 4451473270075042406939072 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_21 : alphaPart 50 21 = 5203361748601620944014110 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_22 : alphaPart 50 22 = 6401393201167319243017215 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_23 : alphaPart 50 23 = 4105460042017152277092828 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_24 : alphaPart 50 24 = 5744008680119522814905804 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_25 : alphaPart 50 25 = 5129924906017253025185596 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_26 : alphaPart 50 26 = 5270581528260887037607285 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_27 : alphaPart 50 27 = 4999733529521753242102090 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_28 : alphaPart 50 28 = 6558208564709213855343100 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_29 : alphaPart 50 29 = 4948427486320863783428995 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_30 : alphaPart 50 30 = 5266125363931404665164200 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_31 : alphaPart 50 31 = 5083452612703219079920347 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_32 : alphaPart 50 32 = 5469903766467102227209792 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_33 : alphaPart 50 33 = 7439464242374374133284608 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_34 : alphaPart 50 34 = 5555392075816340591518233 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_35 : alphaPart 50 35 = 6141257590929725578884021 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_36 : alphaPart 50 36 = 5006242846917190681406346 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_37 : alphaPart 50 37 = 6110048231464387703884141 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_38 : alphaPart 50 38 = 5949942633551527798557182 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_39 : alphaPart 50 39 = 7208160798384900757144290 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_40 : alphaPart 50 40 = 5117403667103869451180621 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_41 : alphaPart 50 41 = 5642588237841033477211076 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_42 : alphaPart 50 42 = 5331981499525237888300368 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_43 : alphaPart 50 43 = 4470210809890163157271210 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_44 : alphaPart 50 44 = 5263292190262488428727912 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_45 : alphaPart 50 45 = 5233778948234731709332811 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_46 : alphaPart 50 46 = 6033354961893068950239556 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_47 : alphaPart 50 47 = 4377443831592487365005083 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_48 : alphaPart 50 48 = 4635471918939118226747829 := by
  rw [alpha_special_eq_50]
  decide +kernel
theorem alpha_part_50_49 : alphaPart 50 49 = 5912772046718204152463836 := by
  rw [alpha_special_eq_50]
  decide +kernel

def alphaValues50 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5348010827560047985404232 else (if b < 2 then 5675837492617656032835613 else 5211447543046594476354759)) else (if b < 4 then 6158128156813856931267566 else (if b < 5 then 4535763407228347523800332 else 4879768564455869604827764))) else (if b < 9 then (if b < 7 then 5449028285078467356212246 else (if b < 8 then 4777873677122739832435969 else 5104980525989440746602725)) else (if b < 10 then 5771899654126276896577531 else (if b < 11 then 5366643766115007188759084 else 5896018029816795028694626)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5497669305892366157182406 else (if b < 14 then 4755837613277153177774735 else 4631632808447829718586056)) else (if b < 16 then 4632414193072680188057283 else (if b < 17 then 6665123972948262753368935 else 6362828366310764688592200))) else (if b < 21 then (if b < 19 then 5358600218600799955647868 else (if b < 20 then 4809710721607747530768313 else 4451473270075042406939072)) else (if b < 23 then (if b < 22 then 5203361748601620944014110 else 6401393201167319243017215) else (if b < 24 then 4105460042017152277092828 else 5744008680119522814905804))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5129924906017253025185596 else (if b < 27 then 5270581528260887037607285 else 4999733529521753242102090)) else (if b < 29 then 6558208564709213855343100 else (if b < 30 then 4948427486320863783428995 else 5266125363931404665164200))) else (if b < 34 then (if b < 32 then 5083452612703219079920347 else (if b < 33 then 5469903766467102227209792 else 7439464242374374133284608)) else (if b < 35 then 5555392075816340591518233 else (if b < 36 then 6141257590929725578884021 else 5006242846917190681406346)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6110048231464387703884141 else (if b < 39 then 5949942633551527798557182 else 7208160798384900757144290)) else (if b < 41 then 5117403667103869451180621 else (if b < 42 then 5642588237841033477211076 else 5331981499525237888300368))) else (if b < 46 then (if b < 44 then 4470210809890163157271210 else (if b < 45 then 5263292190262488428727912 else 5233778948234731709332811)) else (if b < 48 then (if b < 47 then 6033354961893068950239556 else 4377443831592487365005083) else (if b < 49 then 4635471918939118226747829 else 5912772046718204152463836))))))

theorem alpha_row_50 : alphaRow 50 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 50 380000000000000000000000000 alphaValues50
  · intro b
    fin_cases b
    · exact alpha_part_50_0
    · exact alpha_part_50_1
    · exact alpha_part_50_2
    · exact alpha_part_50_3
    · exact alpha_part_50_4
    · exact alpha_part_50_5
    · exact alpha_part_50_6
    · exact alpha_part_50_7
    · exact alpha_part_50_8
    · exact alpha_part_50_9
    · exact alpha_part_50_10
    · exact alpha_part_50_11
    · exact alpha_part_50_12
    · exact alpha_part_50_13
    · exact alpha_part_50_14
    · exact alpha_part_50_15
    · exact alpha_part_50_16
    · exact alpha_part_50_17
    · exact alpha_part_50_18
    · exact alpha_part_50_19
    · exact alpha_part_50_20
    · exact alpha_part_50_21
    · exact alpha_part_50_22
    · exact alpha_part_50_23
    · exact alpha_part_50_24
    · exact alpha_part_50_25
    · exact alpha_part_50_26
    · exact alpha_part_50_27
    · exact alpha_part_50_28
    · exact alpha_part_50_29
    · exact alpha_part_50_30
    · exact alpha_part_50_31
    · exact alpha_part_50_32
    · exact alpha_part_50_33
    · exact alpha_part_50_34
    · exact alpha_part_50_35
    · exact alpha_part_50_36
    · exact alpha_part_50_37
    · exact alpha_part_50_38
    · exact alpha_part_50_39
    · exact alpha_part_50_40
    · exact alpha_part_50_41
    · exact alpha_part_50_42
    · exact alpha_part_50_43
    · exact alpha_part_50_44
    · exact alpha_part_50_45
    · exact alpha_part_50_46
    · exact alpha_part_50_47
    · exact alpha_part_50_48
    · exact alpha_part_50_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
