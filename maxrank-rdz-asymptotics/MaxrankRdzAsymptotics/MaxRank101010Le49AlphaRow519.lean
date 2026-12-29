module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized519 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1098783679404934149570610 * (r5 col / rDen col % 65536) + 1291147678257655880142482 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r989 col / rDen col % 65536))) + (1252205739920007469161446 * (r15 col / rDen col % 65536) + 1170379316562403208583036 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r999 col / rDen col % 65536))) + (1214229669820351617085471 * (r25 col / rDen col % 65536) + 1239161717818149188904561 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1009 col / rDen col % 65536))) + (1342863093300986195878247 * (r35 col / rDen col % 65536) + 1275775767694140378513727 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1019 col / rDen col % 65536))) + (1317510655657695431775159 * (r45 col / rDen col % 65536) + 1243408459020553307967367 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1029 col / rDen col % 65536))) + (1349809648540588824080413 * (r55 col / rDen col % 65536) + 1442959990159734500081116 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1039 col / rDen col % 65536))) + (1204253700513422520381920 * (r65 col / rDen col % 65536) + 1230021822975051707681538 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1049 col / rDen col % 65536))) + (1134662230158458529998812 * (r75 col / rDen col % 65536) + 1304598367084759831120576 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1059 col / rDen col % 65536))) + (1382567767444179310403880 * (r85 col / rDen col % 65536) + 1329854604690353196443584 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1069 col / rDen col % 65536))) + (1138038343365757930442986 * (r95 col / rDen col % 65536) + 1211148567039177642144526 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1079 col / rDen col % 65536))) + (1206870500498338630881988 * (r105 col / rDen col % 65536) + 1218762652276720449460896 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1089 col / rDen col % 65536))) + (1188533790831222705723186 * (r115 col / rDen col % 65536) + 1157640554771538252911611 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1099 col / rDen col % 65536))) + (1164249072242350975039582 * (r125 col / rDen col % 65536) + 1227140914510141734188898 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1109 col / rDen col % 65536))) + (1205034907955400309355486 * (r135 col / rDen col % 65536) + 1226973897936341902504933 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1119 col / rDen col % 65536))) + (1369856490816426835522351 * (r145 col / rDen col % 65536) + 1257567471288864185626351 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1129 col / rDen col % 65536))) + (1203167097215050871373328 * (r155 col / rDen col % 65536) + 1247410523177108475383168 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1139 col / rDen col % 65536))) + (1315266603364301927659598 * (r165 col / rDen col % 65536) + 1414779647285903682730128 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1149 col / rDen col % 65536))) + (1201913370063129328434800 * (r175 col / rDen col % 65536) + 1198817560760355251816512 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1159 col / rDen col % 65536))) + (1209475397342711140311001 * (r185 col / rDen col % 65536) + 1214696098498632447523921 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1169 col / rDen col % 65536))) + (1145256546506032800283504 * (r195 col / rDen col % 65536) + 1187977318742196723764272 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1179 col / rDen col % 65536))) + (1212516845111205642697765 * (r205 col / rDen col % 65536) + 1208354692469774373180958 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1189 col / rDen col % 65536))) + (1106236083942237849019745 * (r215 col / rDen col % 65536) + 1143119155771733005489297 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1199 col / rDen col % 65536))) + (1311386295717336573638716 * (r225 col / rDen col % 65536) + 1156393778322471785859628 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1209 col / rDen col % 65536))) + (1331026656030601809565816 * (r235 col / rDen col % 65536) + 1127654237060773566580772 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1219 col / rDen col % 65536))) + (1379538906343512204643807 * (r245 col / rDen col % 65536) + 1043701446899551228899796 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1229 col / rDen col % 65536))) + (1238962754830448422216538 * (r255 col / rDen col % 65536) + 1246771782114823376379454 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1239 col / rDen col % 65536))) + (1386531011554814478078319 * (r265 col / rDen col % 65536) + 1208349303120037907797027 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1249 col / rDen col % 65536))) + (1296653805519749314911745 * (r275 col / rDen col % 65536) + 1333187385584427313530950 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1259 col / rDen col % 65536))) + (1191396553611751004752483 * (r285 col / rDen col % 65536) + 1245431941621241344727425 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1269 col / rDen col % 65536))) + (1215952215059016778141936 * (r295 col / rDen col % 65536) + 1195381630813496180350804 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1279 col / rDen col % 65536))) + (1145268206679132773328161 * (r305 col / rDen col % 65536) + 1218901508407621067666509 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1289 col / rDen col % 65536))) + (1398525474723204458112472 * (r315 col / rDen col % 65536) + 1447364844621285920306428 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1299 col / rDen col % 65536))) + (1125175077113534178118414 * (r325 col / rDen col % 65536) + 1241627070947496117273550 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1309 col / rDen col % 65536))) + (1251836248587165865837151 * (r335 col / rDen col % 65536) + 1257570858170228969236500 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1319 col / rDen col % 65536))) + (1141282749111758916169012 * (r345 col / rDen col % 65536) + 1345475729691046433059450 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1329 col / rDen col % 65536))) + (1098662563103924728277848 * (r355 col / rDen col % 65536) + 1365663284508008503839886 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1339 col / rDen col % 65536))) + (1295713098192186494833952 * (r365 col / rDen col % 65536) + 1198099699112106181732512 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1349 col / rDen col % 65536))) + (1209380136745696443989808 * (r375 col / rDen col % 65536) + 1212119437220331720495918 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1359 col / rDen col % 65536))) + (1063083729715972531927570 * (r385 col / rDen col % 65536) + 1292644576863256819664980 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1369 col / rDen col % 65536))) + (1302391872677871043689500 * (r395 col / rDen col % 65536) + 1127472546855025478973412 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1379 col / rDen col % 65536))) + (1205844099461736194349166 * (r405 col / rDen col % 65536) + 1195815671633845983054586 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1389 col / rDen col % 65536))) + (1110330661600458571859482 * (r415 col / rDen col % 65536) + 1118263541493575799974193 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1399 col / rDen col % 65536))) + (1186677950822354107333801 * (r425 col / rDen col % 65536) + 1195188937695630446767426 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1409 col / rDen col % 65536))) + (1182228471004444304308801 * (r435 col / rDen col % 65536) + 1148719664857623576830425 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1419 col / rDen col % 65536))) + (1318573636338603909674848 * (r445 col / rDen col % 65536) + 1208545504544409634322560 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1429 col / rDen col % 65536))) + (1091248537806215843427020 * (r455 col / rDen col % 65536) + 1211903979974965042144302 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1439 col / rDen col % 65536))) + (1250289678424369179298632 * (r465 col / rDen col % 65536) + 1204061383004930364319288 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1449 col / rDen col % 65536))) + (1225326857786269640676951 * (r475 col / rDen col % 65536) + 1270743003348984077303301 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1459 col / rDen col % 65536))) + (1207778105547554968838239 * (r485 col / rDen col % 65536) + 1192037959051752279635962 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 180464471830099099278945382 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_519 (col : Nat) : specialized519 col = jrNat 519 col := by
  rfl

def alphaSpecial519 (b : Nat) : Nat :=
  sumNat (fun j => (specialized519 (20*b+j) - if 519 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_519 (b : Nat) : alphaPart 519 b = alphaSpecial519 b := by
  unfold alphaPart alphaSpecial519
  simp only [specialized_correct_519]

theorem alpha_part_519_0 : alphaPart 519 0 = 4606749401402347016319782 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_1 : alphaPart 519 1 = 5202489032368074583510361 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_2 : alphaPart 519 2 = 5188981466325474462997124 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_3 : alphaPart 519 3 = 4604844120287860272592187 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_4 : alphaPart 519 4 = 4630344367316796944329101 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_5 : alphaPart 519 5 = 5530757933248852411771920 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_6 : alphaPart 519 6 = 3387127811956108608359851 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_7 : alphaPart 519 7 = 4996853929462292278438253 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_8 : alphaPart 519 8 = 5460271444575883138921071 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_9 : alphaPart 519 9 = 4624976982508468755930143 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_10 : alphaPart 519 10 = 5986468215516676036741175 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_11 : alphaPart 519 11 = 4800478643057710064600993 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_12 : alphaPart 519 12 = 4057643370070046101091722 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_13 : alphaPart 519 13 = 5098808919166613134696217 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_14 : alphaPart 519 14 = 6580485699632352967707451 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_15 : alphaPart 519 15 = 6236239344904550442798656 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_16 : alphaPart 519 16 = 4835695562713680641027963 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_17 : alphaPart 519 17 = 4549463312015964963834995 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_18 : alphaPart 519 18 = 6185422054344491775325326 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_19 : alphaPart 519 19 = 4716592388951725715508102 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_20 : alphaPart 519 20 = 3788054871176234737093211 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_21 : alphaPart 519 21 = 4198352108918650601617776 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_22 : alphaPart 519 22 = 5538830479968290818971955 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_23 : alphaPart 519 23 = 5797167488924145142153421 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_24 : alphaPart 519 24 = 5402765559774301053954398 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_25 : alphaPart 519 25 = 5098620806467772858365995 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_26 : alphaPart 519 26 = 4507055731117293689743303 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_27 : alphaPart 519 27 = 4690487114690102467832235 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_28 : alphaPart 519 28 = 4930571896143386846965033 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_29 : alphaPart 519 29 = 5826326375941163457568020 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_30 : alphaPart 519 30 = 6796907947489186075247592 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_31 : alphaPart 519 31 = 6028543405832169834575727 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_32 : alphaPart 519 32 = 4906099994649704654157348 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_33 : alphaPart 519 33 = 5557711858088558432771139 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_34 : alphaPart 519 34 = 4319189117719674843024961 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_35 : alphaPart 519 35 = 5896534361233857620949279 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_36 : alphaPart 519 36 = 4752707136335521475502354 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_37 : alphaPart 519 37 = 5125777100827216474559818 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_38 : alphaPart 519 38 = 3790592447209494124368165 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_39 : alphaPart 519 39 = 4418951673898223136936923 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_40 : alphaPart 519 40 = 4786172981316114282330431 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_41 : alphaPart 519 41 = 5665877260161530192808156 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_42 : alphaPart 519 42 = 4751468537555382264046619 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_43 : alphaPart 519 43 = 6026437121437683342816963 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_44 : alphaPart 519 44 = 5507953000169539333701772 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_45 : alphaPart 519 45 = 3872725990140772832354178 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_46 : alphaPart 519 46 = 3624170340049839229810051 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_47 : alphaPart 519 47 = 4475958112988918178640585 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_48 : alphaPart 519 48 = 5514105878746071192063769 := by
  rw [alpha_special_eq_519]
  decide +kernel
theorem alpha_part_519_49 : alphaPart 519 49 = 5007611147430941951721656 := by
  rw [alpha_special_eq_519]
  decide +kernel

def alphaValues519 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4606749401402347016319782 else (if b < 2 then 5202489032368074583510361 else 5188981466325474462997124)) else (if b < 4 then 4604844120287860272592187 else (if b < 5 then 4630344367316796944329101 else 5530757933248852411771920))) else (if b < 9 then (if b < 7 then 3387127811956108608359851 else (if b < 8 then 4996853929462292278438253 else 5460271444575883138921071)) else (if b < 10 then 4624976982508468755930143 else (if b < 11 then 5986468215516676036741175 else 4800478643057710064600993)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4057643370070046101091722 else (if b < 14 then 5098808919166613134696217 else 6580485699632352967707451)) else (if b < 16 then 6236239344904550442798656 else (if b < 17 then 4835695562713680641027963 else 4549463312015964963834995))) else (if b < 21 then (if b < 19 then 6185422054344491775325326 else (if b < 20 then 4716592388951725715508102 else 3788054871176234737093211)) else (if b < 23 then (if b < 22 then 4198352108918650601617776 else 5538830479968290818971955) else (if b < 24 then 5797167488924145142153421 else 5402765559774301053954398))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5098620806467772858365995 else (if b < 27 then 4507055731117293689743303 else 4690487114690102467832235)) else (if b < 29 then 4930571896143386846965033 else (if b < 30 then 5826326375941163457568020 else 6796907947489186075247592))) else (if b < 34 then (if b < 32 then 6028543405832169834575727 else (if b < 33 then 4906099994649704654157348 else 5557711858088558432771139)) else (if b < 35 then 4319189117719674843024961 else (if b < 36 then 5896534361233857620949279 else 4752707136335521475502354)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5125777100827216474559818 else (if b < 39 then 3790592447209494124368165 else 4418951673898223136936923)) else (if b < 41 then 4786172981316114282330431 else (if b < 42 then 5665877260161530192808156 else 4751468537555382264046619))) else (if b < 46 then (if b < 44 then 6026437121437683342816963 else (if b < 45 then 5507953000169539333701772 else 3872725990140772832354178)) else (if b < 48 then (if b < 47 then 3624170340049839229810051 else 4475958112988918178640585) else (if b < 49 then 5514105878746071192063769 else 5007611147430941951721656))))))

theorem alpha_row_519 : alphaRow 519 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 519 380000000000000000000000000 alphaValues519
  · intro b
    fin_cases b
    · exact alpha_part_519_0
    · exact alpha_part_519_1
    · exact alpha_part_519_2
    · exact alpha_part_519_3
    · exact alpha_part_519_4
    · exact alpha_part_519_5
    · exact alpha_part_519_6
    · exact alpha_part_519_7
    · exact alpha_part_519_8
    · exact alpha_part_519_9
    · exact alpha_part_519_10
    · exact alpha_part_519_11
    · exact alpha_part_519_12
    · exact alpha_part_519_13
    · exact alpha_part_519_14
    · exact alpha_part_519_15
    · exact alpha_part_519_16
    · exact alpha_part_519_17
    · exact alpha_part_519_18
    · exact alpha_part_519_19
    · exact alpha_part_519_20
    · exact alpha_part_519_21
    · exact alpha_part_519_22
    · exact alpha_part_519_23
    · exact alpha_part_519_24
    · exact alpha_part_519_25
    · exact alpha_part_519_26
    · exact alpha_part_519_27
    · exact alpha_part_519_28
    · exact alpha_part_519_29
    · exact alpha_part_519_30
    · exact alpha_part_519_31
    · exact alpha_part_519_32
    · exact alpha_part_519_33
    · exact alpha_part_519_34
    · exact alpha_part_519_35
    · exact alpha_part_519_36
    · exact alpha_part_519_37
    · exact alpha_part_519_38
    · exact alpha_part_519_39
    · exact alpha_part_519_40
    · exact alpha_part_519_41
    · exact alpha_part_519_42
    · exact alpha_part_519_43
    · exact alpha_part_519_44
    · exact alpha_part_519_45
    · exact alpha_part_519_46
    · exact alpha_part_519_47
    · exact alpha_part_519_48
    · exact alpha_part_519_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
