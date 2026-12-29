module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized6 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176528675491067233699561014 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_6 (col : Nat) : specialized6 col = jrNat 6 col := by
  rfl

def alphaSpecial6 (b : Nat) : Nat :=
  sumNat (fun j => (specialized6 (20*b+j) - if 6 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_6 (b : Nat) : alphaPart 6 b = alphaSpecial6 b := by
  unfold alphaPart alphaSpecial6
  simp only [specialized_correct_6]

theorem alpha_part_6_0 : alphaPart 6 0 = 5322090827736916932246418 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_1 : alphaPart 6 1 = 4404900458670104480674376 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_2 : alphaPart 6 2 = 3776301994244972621231948 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_3 : alphaPart 6 3 = 4583106741737704429486895 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_4 : alphaPart 6 4 = 6507973912942849777146464 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_5 : alphaPart 6 5 = 4589180218355786452154362 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_6 : alphaPart 6 6 = 5458010852873101033392592 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_7 : alphaPart 6 7 = 4798061196906992825672198 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_8 : alphaPart 6 8 = 3941658956080869700397677 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_9 : alphaPart 6 9 = 5631878499286104155129354 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_10 : alphaPart 6 10 = 5207899642236616474999191 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_11 : alphaPart 6 11 = 5334356808141492699813303 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_12 : alphaPart 6 12 = 4263579756359833787398775 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_13 : alphaPart 6 13 = 4969573342362740116794352 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_14 : alphaPart 6 14 = 3201887548201106948956152 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_15 : alphaPart 6 15 = 5046013457041303745529340 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_16 : alphaPart 6 16 = 4810020973032047348827056 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_17 : alphaPart 6 17 = 4844406185311498383643837 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_18 : alphaPart 6 18 = 5716806438946176389565046 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_19 : alphaPart 6 19 = 6206836194384348930345713 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_20 : alphaPart 6 20 = 4650768378737635969428179 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_21 : alphaPart 6 21 = 6264551894012680542771030 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_22 : alphaPart 6 22 = 5299918799206900587730006 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_23 : alphaPart 6 23 = 3968678084063114597376624 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_24 : alphaPart 6 24 = 5731620366971846301039716 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_25 : alphaPart 6 25 = 4140219552141706884079462 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_26 : alphaPart 6 26 = 6114490978946263100993678 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_27 : alphaPart 6 27 = 5740682914771484378234648 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_28 : alphaPart 6 28 = 6243821104791136966445767 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_29 : alphaPart 6 29 = 4067986844102609563757063 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_30 : alphaPart 6 30 = 4763013426405087614975882 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_31 : alphaPart 6 31 = 4823816946091891892845601 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_32 : alphaPart 6 32 = 6083809618305374612175468 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_33 : alphaPart 6 33 = 6769110326903605328018339 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_34 : alphaPart 6 34 = 4873579059756952067867635 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_35 : alphaPart 6 35 = 3200662771863326147992182 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_36 : alphaPart 6 36 = 5899481019436965297171017 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_37 : alphaPart 6 37 = 3978986971016118221351760 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_38 : alphaPart 6 38 = 5393981987326369907621975 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_39 : alphaPart 6 39 = 4057721559923240187720093 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_40 : alphaPart 6 40 = 5069466239590235713405569 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_41 : alphaPart 6 41 = 5522162374617521812275675 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_42 : alphaPart 6 42 = 6200283319208124499774991 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_43 : alphaPart 6 43 = 4286981619789516687014099 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_44 : alphaPart 6 44 = 5107891140056558583365923 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_45 : alphaPart 6 45 = 5645321089011298894928069 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_46 : alphaPart 6 46 = 4334992869359321762262889 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_47 : alphaPart 6 47 = 4116872793339927691421113 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_48 : alphaPart 6 48 = 4151504208441251564149212 := by
  rw [alpha_special_eq_6]
  decide +kernel
theorem alpha_part_6_49 : alphaPart 6 49 = 4855109945715046168904502 := by
  rw [alpha_special_eq_6]
  decide +kernel

def alphaValues6 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5322090827736916932246418 else (if b < 2 then 4404900458670104480674376 else 3776301994244972621231948)) else (if b < 4 then 4583106741737704429486895 else (if b < 5 then 6507973912942849777146464 else 4589180218355786452154362))) else (if b < 9 then (if b < 7 then 5458010852873101033392592 else (if b < 8 then 4798061196906992825672198 else 3941658956080869700397677)) else (if b < 10 then 5631878499286104155129354 else (if b < 11 then 5207899642236616474999191 else 5334356808141492699813303)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4263579756359833787398775 else (if b < 14 then 4969573342362740116794352 else 3201887548201106948956152)) else (if b < 16 then 5046013457041303745529340 else (if b < 17 then 4810020973032047348827056 else 4844406185311498383643837))) else (if b < 21 then (if b < 19 then 5716806438946176389565046 else (if b < 20 then 6206836194384348930345713 else 4650768378737635969428179)) else (if b < 23 then (if b < 22 then 6264551894012680542771030 else 5299918799206900587730006) else (if b < 24 then 3968678084063114597376624 else 5731620366971846301039716))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4140219552141706884079462 else (if b < 27 then 6114490978946263100993678 else 5740682914771484378234648)) else (if b < 29 then 6243821104791136966445767 else (if b < 30 then 4067986844102609563757063 else 4763013426405087614975882))) else (if b < 34 then (if b < 32 then 4823816946091891892845601 else (if b < 33 then 6083809618305374612175468 else 6769110326903605328018339)) else (if b < 35 then 4873579059756952067867635 else (if b < 36 then 3200662771863326147992182 else 5899481019436965297171017)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3978986971016118221351760 else (if b < 39 then 5393981987326369907621975 else 4057721559923240187720093)) else (if b < 41 then 5069466239590235713405569 else (if b < 42 then 5522162374617521812275675 else 6200283319208124499774991))) else (if b < 46 then (if b < 44 then 4286981619789516687014099 else (if b < 45 then 5107891140056558583365923 else 5645321089011298894928069)) else (if b < 48 then (if b < 47 then 4334992869359321762262889 else 4116872793339927691421113) else (if b < 49 then 4151504208441251564149212 else 4855109945715046168904502))))))

theorem alpha_row_6 : alphaRow 6 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 6 380000000000000000000000000 alphaValues6
  · intro b
    fin_cases b
    · exact alpha_part_6_0
    · exact alpha_part_6_1
    · exact alpha_part_6_2
    · exact alpha_part_6_3
    · exact alpha_part_6_4
    · exact alpha_part_6_5
    · exact alpha_part_6_6
    · exact alpha_part_6_7
    · exact alpha_part_6_8
    · exact alpha_part_6_9
    · exact alpha_part_6_10
    · exact alpha_part_6_11
    · exact alpha_part_6_12
    · exact alpha_part_6_13
    · exact alpha_part_6_14
    · exact alpha_part_6_15
    · exact alpha_part_6_16
    · exact alpha_part_6_17
    · exact alpha_part_6_18
    · exact alpha_part_6_19
    · exact alpha_part_6_20
    · exact alpha_part_6_21
    · exact alpha_part_6_22
    · exact alpha_part_6_23
    · exact alpha_part_6_24
    · exact alpha_part_6_25
    · exact alpha_part_6_26
    · exact alpha_part_6_27
    · exact alpha_part_6_28
    · exact alpha_part_6_29
    · exact alpha_part_6_30
    · exact alpha_part_6_31
    · exact alpha_part_6_32
    · exact alpha_part_6_33
    · exact alpha_part_6_34
    · exact alpha_part_6_35
    · exact alpha_part_6_36
    · exact alpha_part_6_37
    · exact alpha_part_6_38
    · exact alpha_part_6_39
    · exact alpha_part_6_40
    · exact alpha_part_6_41
    · exact alpha_part_6_42
    · exact alpha_part_6_43
    · exact alpha_part_6_44
    · exact alpha_part_6_45
    · exact alpha_part_6_46
    · exact alpha_part_6_47
    · exact alpha_part_6_48
    · exact alpha_part_6_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
