module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized518 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1107586017572579207611696 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r988 col / rDen col % 65536))) + (1153455350509536762407850 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r998 col / rDen col % 65536))) + (1182881406995022150150472 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1008 col / rDen col % 65536))) + (1240278608607085122251382 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1018 col / rDen col % 65536))) + (1354636440213031015835549 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1028 col / rDen col % 65536))) + (1362691675392685677465748 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1038 col / rDen col % 65536))) + (1214744756851553725662992 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1048 col / rDen col % 65536))) + (1081574922871803986196772 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1058 col / rDen col % 65536))) + (1314154960548557545295599 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1068 col / rDen col % 65536))) + (857237802852386522164369 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1078 col / rDen col % 65536))) + (1222465289765754991456756 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1088 col / rDen col % 65536))) + (1177850051700467697578856 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1098 col / rDen col % 65536))) + (1169637590724168895049953 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1108 col / rDen col % 65536))) + (1226981933994448186288676 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1118 col / rDen col % 65536))) + (1228453337814554955261985 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1128 col / rDen col % 65536))) + (1271843387173697437042681 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1138 col / rDen col % 65536))) + (1127812136732504747111865 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1148 col / rDen col % 65536))) + (1205519258415985128226457 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1158 col / rDen col % 65536))) + (1210674903590825668335481 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1168 col / rDen col % 65536))) + (1216656036537026551317112 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1178 col / rDen col % 65536))) + (1181904143855091577643063 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1188 col / rDen col % 65536))) + (1205301585330392283409267 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1198 col / rDen col % 65536))) + (1163330644290913175928436 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1208 col / rDen col % 65536))) + (1205111301138315254085556 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1218 col / rDen col % 65536))) + (1014351683276980352219647 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1228 col / rDen col % 65536))) + (1363495431615464066745488 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1238 col / rDen col % 65536))) + (1362192436420017192225517 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1248 col / rDen col % 65536))) + (1131104292046592764463434 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1258 col / rDen col % 65536))) + (1246556218986818610442243 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1268 col / rDen col % 65536))) + (1251583846335224726724216 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1278 col / rDen col % 65536))) + (1217147170705212931074891 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1288 col / rDen col % 65536))) + (1422749020053201922139518 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1298 col / rDen col % 65536))) + (1207103491359864379398107 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1308 col / rDen col % 65536))) + (1230981186279942097313126 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1318 col / rDen col % 65536))) + (1216588426285461116994708 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1328 col / rDen col % 65536))) + (1342859624113935845248272 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1338 col / rDen col % 65536))) + (1103533111849185085394854 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1348 col / rDen col % 65536))) + (1208843360506813362763464 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1358 col / rDen col % 65536))) + (1175490959453586388321027 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1368 col / rDen col % 65536))) + (1231274359860013725844129 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1378 col / rDen col % 65536))) + (1217815489179449607315376 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1388 col / rDen col % 65536))) + (1191056640487398069156814 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1398 col / rDen col % 65536))) + (1232124828386456277799726 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1408 col / rDen col % 65536))) + (1342429461957963713932301 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1418 col / rDen col % 65536))) + (1379984368281947328122653 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1428 col / rDen col % 65536))) + (1069453279180186657458958 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1438 col / rDen col % 65536))) + (981740703208465675420613 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1448 col / rDen col % 65536))) + (1180980209665322730387074 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1458 col / rDen col % 65536))) + (1230969647499645140682782 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178936608918279786174559939 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_518 (col : Nat) : specialized518 col = jrNat 518 col := by
  rfl

def alphaSpecial518 (b : Nat) : Nat :=
  sumNat (fun j => (specialized518 (20*b+j) - if 518 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_518 (b : Nat) : alphaPart 518 b = alphaSpecial518 b := by
  unfold alphaPart alphaSpecial518
  simp only [specialized_correct_518]

theorem alpha_part_518_0 : alphaPart 518 0 = 6757721555953409069260379 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_1 : alphaPart 518 1 = 6106315266165427964639255 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_2 : alphaPart 518 2 = 7058364399053662435974292 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_3 : alphaPart 518 3 = 5336450802270915229469264 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_4 : alphaPart 518 4 = 4697398020833959029676210 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_5 : alphaPart 518 5 = 6045387959694638637504975 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_6 : alphaPart 518 6 = 5276420938368232023568449 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_7 : alphaPart 518 7 = 4976698171593835888842074 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_8 : alphaPart 518 8 = 4785081056612368085990458 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_9 : alphaPart 518 9 = 6130173809450807265802902 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_10 : alphaPart 518 10 = 6888174901296520716224715 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_11 : alphaPart 518 11 = 6954557813003325016067844 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_12 : alphaPart 518 12 = 6267752836531015457217355 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_13 : alphaPart 518 13 = 7588574170341221992262615 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_14 : alphaPart 518 14 = 6441031525188567232146708 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_15 : alphaPart 518 15 = 6194567454434877449180940 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_16 : alphaPart 518 16 = 8446411911452848067908784 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_17 : alphaPart 518 17 = 6266916832724887431490549 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_18 : alphaPart 518 18 = 7258142414375314833657561 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_19 : alphaPart 518 19 = 6437021476875189103744506 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_20 : alphaPart 518 20 = 6151218367327299506923857 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_21 : alphaPart 518 21 = 6283978765716427973332845 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_22 : alphaPart 518 22 = 5589784883364378139783755 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_23 : alphaPart 518 23 = 6162383084597134305356306 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_24 : alphaPart 518 24 = 6257534609500237984964443 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_25 : alphaPart 518 25 = 5812827009438548515670853 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_26 : alphaPart 518 26 = 6102574954594067206503421 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_27 : alphaPart 518 27 = 7476391565825510579995268 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_28 : alphaPart 518 28 = 5983954686013856863091872 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_29 : alphaPart 518 29 = 4880003699036118064219275 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_30 : alphaPart 518 30 = 4479926973176475758485218 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_31 : alphaPart 518 31 = 7623209671175274165854393 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_32 : alphaPart 518 32 = 6180356340710745461961707 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_33 : alphaPart 518 33 = 7728143526066581525544031 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_34 : alphaPart 518 34 = 6344676648124603119042883 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_35 : alphaPart 518 35 = 5705672769069073843406176 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_36 : alphaPart 518 36 = 6720516662058471905390321 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_37 : alphaPart 518 37 = 4942523299820583431178498 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_38 : alphaPart 518 38 = 4487463983566325342035039 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_39 : alphaPart 518 39 = 6451590864469777522922419 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_40 : alphaPart 518 40 = 4885832729035655452285608 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_41 : alphaPart 518 41 = 5490132057890252725767142 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_42 : alphaPart 518 42 = 7509472424384185149011601 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_43 : alphaPart 518 43 = 7577886250996335947285357 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_44 : alphaPart 518 44 = 5433571501576262613775487 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_45 : alphaPart 518 45 = 5081146676613985776490137 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_46 : alphaPart 518 46 = 4674664136440644834205077 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_47 : alphaPart 518 47 = 7091046678086278224377730 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_48 : alphaPart 518 48 = 7725373864849682224403015 := by
  rw [alpha_special_eq_518]
  decide +kernel
theorem alpha_part_518_49 : alphaPart 518 49 = 7688347872378216496904565 := by
  rw [alpha_special_eq_518]
  decide +kernel

def alphaValues518 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6757721555953409069260379 else (if b < 2 then 6106315266165427964639255 else 7058364399053662435974292)) else (if b < 4 then 5336450802270915229469264 else (if b < 5 then 4697398020833959029676210 else 6045387959694638637504975))) else (if b < 9 then (if b < 7 then 5276420938368232023568449 else (if b < 8 then 4976698171593835888842074 else 4785081056612368085990458)) else (if b < 10 then 6130173809450807265802902 else (if b < 11 then 6888174901296520716224715 else 6954557813003325016067844)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6267752836531015457217355 else (if b < 14 then 7588574170341221992262615 else 6441031525188567232146708)) else (if b < 16 then 6194567454434877449180940 else (if b < 17 then 8446411911452848067908784 else 6266916832724887431490549))) else (if b < 21 then (if b < 19 then 7258142414375314833657561 else (if b < 20 then 6437021476875189103744506 else 6151218367327299506923857)) else (if b < 23 then (if b < 22 then 6283978765716427973332845 else 5589784883364378139783755) else (if b < 24 then 6162383084597134305356306 else 6257534609500237984964443))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5812827009438548515670853 else (if b < 27 then 6102574954594067206503421 else 7476391565825510579995268)) else (if b < 29 then 5983954686013856863091872 else (if b < 30 then 4880003699036118064219275 else 4479926973176475758485218))) else (if b < 34 then (if b < 32 then 7623209671175274165854393 else (if b < 33 then 6180356340710745461961707 else 7728143526066581525544031)) else (if b < 35 then 6344676648124603119042883 else (if b < 36 then 5705672769069073843406176 else 6720516662058471905390321)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4942523299820583431178498 else (if b < 39 then 4487463983566325342035039 else 6451590864469777522922419)) else (if b < 41 then 4885832729035655452285608 else (if b < 42 then 5490132057890252725767142 else 7509472424384185149011601))) else (if b < 46 then (if b < 44 then 7577886250996335947285357 else (if b < 45 then 5433571501576262613775487 else 5081146676613985776490137)) else (if b < 48 then (if b < 47 then 4674664136440644834205077 else 7091046678086278224377730) else (if b < 49 then 7725373864849682224403015 else 7688347872378216496904565))))))

theorem alpha_row_518 : alphaRow 518 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 518 380000000000000000000000000 alphaValues518
  · intro b
    fin_cases b
    · exact alpha_part_518_0
    · exact alpha_part_518_1
    · exact alpha_part_518_2
    · exact alpha_part_518_3
    · exact alpha_part_518_4
    · exact alpha_part_518_5
    · exact alpha_part_518_6
    · exact alpha_part_518_7
    · exact alpha_part_518_8
    · exact alpha_part_518_9
    · exact alpha_part_518_10
    · exact alpha_part_518_11
    · exact alpha_part_518_12
    · exact alpha_part_518_13
    · exact alpha_part_518_14
    · exact alpha_part_518_15
    · exact alpha_part_518_16
    · exact alpha_part_518_17
    · exact alpha_part_518_18
    · exact alpha_part_518_19
    · exact alpha_part_518_20
    · exact alpha_part_518_21
    · exact alpha_part_518_22
    · exact alpha_part_518_23
    · exact alpha_part_518_24
    · exact alpha_part_518_25
    · exact alpha_part_518_26
    · exact alpha_part_518_27
    · exact alpha_part_518_28
    · exact alpha_part_518_29
    · exact alpha_part_518_30
    · exact alpha_part_518_31
    · exact alpha_part_518_32
    · exact alpha_part_518_33
    · exact alpha_part_518_34
    · exact alpha_part_518_35
    · exact alpha_part_518_36
    · exact alpha_part_518_37
    · exact alpha_part_518_38
    · exact alpha_part_518_39
    · exact alpha_part_518_40
    · exact alpha_part_518_41
    · exact alpha_part_518_42
    · exact alpha_part_518_43
    · exact alpha_part_518_44
    · exact alpha_part_518_45
    · exact alpha_part_518_46
    · exact alpha_part_518_47
    · exact alpha_part_518_48
    · exact alpha_part_518_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
