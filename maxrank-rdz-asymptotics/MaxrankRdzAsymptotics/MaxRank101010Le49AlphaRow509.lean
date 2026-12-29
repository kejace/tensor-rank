module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized509 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1364490877155513382092071 * (r5 col / rDen col % 65536) + 1291147678257655880142482 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r989 col / rDen col % 65536))) + (1070998961469332429391496 * (r15 col / rDen col % 65536) + 1170379316562403208583036 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r999 col / rDen col % 65536))) + (1221140699531738393753581 * (r25 col / rDen col % 65536) + 1239161717818149188904561 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1009 col / rDen col % 65536))) + (1112647507714363981364845 * (r35 col / rDen col % 65536) + 1275775767694140378513727 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1019 col / rDen col % 65536))) + (1114575720044100798435829 * (r45 col / rDen col % 65536) + 1243408459020553307967367 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1029 col / rDen col % 65536))) + (1110462768518875075664320 * (r55 col / rDen col % 65536) + 1442959990159734500081116 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1039 col / rDen col % 65536))) + (1226434988016247337789422 * (r65 col / rDen col % 65536) + 1230021822975051707681538 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1049 col / rDen col % 65536))) + (1166006785167358846672522 * (r75 col / rDen col % 65536) + 1304598367084759831120576 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1059 col / rDen col % 65536))) + (980609183043720652104544 * (r85 col / rDen col % 65536) + 1329854604690353196443584 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1069 col / rDen col % 65536))) + (1202233081398231841068986 * (r95 col / rDen col % 65536) + 1211148567039177642144526 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1079 col / rDen col % 65536))) + (1218207765182047081716206 * (r105 col / rDen col % 65536) + 1218762652276720449460896 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1089 col / rDen col % 65536))) + (1193970179125016817350916 * (r115 col / rDen col % 65536) + 1157640554771538252911611 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1099 col / rDen col % 65536))) + (1181899479756549902400098 * (r125 col / rDen col % 65536) + 1227140914510141734188898 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1109 col / rDen col % 65536))) + (1245993614490306694272373 * (r135 col / rDen col % 65536) + 1226973897936341902504933 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1119 col / rDen col % 65536))) + (1281036024485779692612676 * (r145 col / rDen col % 65536) + 1257567471288864185626351 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1129 col / rDen col % 65536))) + (1178855581120397254904448 * (r155 col / rDen col % 65536) + 1247410523177108475383168 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1139 col / rDen col % 65536))) + (1135350131712094147908498 * (r165 col / rDen col % 65536) + 1414779647285903682730128 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1149 col / rDen col % 65536))) + (1188891800286286906048768 * (r175 col / rDen col % 65536) + 1198817560760355251816512 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1159 col / rDen col % 65536))) + (1204776260082387423961936 * (r185 col / rDen col % 65536) + 1214696098498632447523921 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1169 col / rDen col % 65536))) + (1242323938435819682929504 * (r195 col / rDen col % 65536) + 1187977318742196723764272 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1179 col / rDen col % 65536))) + (1206471835495426554867910 * (r205 col / rDen col % 65536) + 1208354692469774373180958 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1189 col / rDen col % 65536))) + (1091709432168429234466760 * (r215 col / rDen col % 65536) + 1143119155771733005489297 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1199 col / rDen col % 65536))) + (1244769380955309768633694 * (r225 col / rDen col % 65536) + 1156393778322471785859628 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1209 col / rDen col % 65536))) + (1252294533567466665609230 * (r235 col / rDen col % 65536) + 1127654237060773566580772 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1219 col / rDen col % 65536))) + (1155320144156096466772471 * (r245 col / rDen col % 65536) + 1043701446899551228899796 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1229 col / rDen col % 65536))) + (1225842034136332266743724 * (r255 col / rDen col % 65536) + 1246771782114823376379454 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1239 col / rDen col % 65536))) + (1294780266208098635532370 * (r265 col / rDen col % 65536) + 1208349303120037907797027 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1249 col / rDen col % 65536))) + (1235065365489008875539435 * (r275 col / rDen col % 65536) + 1333187385584427313530950 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1259 col / rDen col % 65536))) + (1236214358218038414377194 * (r285 col / rDen col % 65536) + 1245431941621241344727425 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1269 col / rDen col % 65536))) + (1210404363049212392809360 * (r295 col / rDen col % 65536) + 1195381630813496180350804 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1279 col / rDen col % 65536))) + (1268824809185700854832529 * (r305 col / rDen col % 65536) + 1218901508407621067666509 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1289 col / rDen col % 65536))) + (1128585149595783530521784 * (r315 col / rDen col % 65536) + 1447364844621285920306428 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1299 col / rDen col % 65536))) + (1196887393805899746493384 * (r325 col / rDen col % 65536) + 1241627070947496117273550 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1309 col / rDen col % 65536))) + (1135556991479332750847038 * (r335 col / rDen col % 65536) + 1257570858170228969236500 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1319 col / rDen col % 65536))) + (1101316821200715962382304 * (r345 col / rDen col % 65536) + 1345475729691046433059450 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1329 col / rDen col % 65536))) + (1333636198797871151220184 * (r355 col / rDen col % 65536) + 1365663284508008503839886 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1339 col / rDen col % 65536))) + (1161873978890766628824960 * (r365 col / rDen col % 65536) + 1198099699112106181732512 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1349 col / rDen col % 65536))) + (1211270192594595745451082 * (r375 col / rDen col % 65536) + 1212119437220331720495918 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1359 col / rDen col % 65536))) + (1492241723395968165596878 * (r385 col / rDen col % 65536) + 1292644576863256819664980 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1369 col / rDen col % 65536))) + (906673692285452963453088 * (r395 col / rDen col % 65536) + 1127472546855025478973412 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1379 col / rDen col % 65536))) + (1218083313727331733089236 * (r405 col / rDen col % 65536) + 1195815671633845983054586 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1389 col / rDen col % 65536))) + (1107491699893255887335188 * (r415 col / rDen col % 65536) + 1118263541493575799974193 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1399 col / rDen col % 65536))) + (1182723874610517004282801 * (r425 col / rDen col % 65536) + 1195188937695630446767426 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1409 col / rDen col % 65536))) + (1178228550097741900232233 * (r435 col / rDen col % 65536) + 1148719664857623576830425 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1419 col / rDen col % 65536))) + (1117434877751297466133184 * (r445 col / rDen col % 65536) + 1208545504544409634322560 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1429 col / rDen col % 65536))) + (1148337515057656857096092 * (r455 col / rDen col % 65536) + 1211903979974965042144302 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1439 col / rDen col % 65536))) + (1205986243083345282245208 * (r465 col / rDen col % 65536) + 1204061383004930364319288 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1449 col / rDen col % 65536))) + (1092441152128007814755476 * (r475 col / rDen col % 65536) + 1270743003348984077303301 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1459 col / rDen col % 65536))) + (1223215292721452108996356 * (r485 col / rDen col % 65536) + 1192037959051752279635962 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177735932179693481346629403 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_509 (col : Nat) : specialized509 col = jrNat 509 col := by
  rfl

def alphaSpecial509 (b : Nat) : Nat :=
  sumNat (fun j => (specialized509 (20*b+j) - if 509 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_509 (b : Nat) : alphaPart 509 b = alphaSpecial509 b := by
  unfold alphaPart alphaSpecial509
  simp only [specialized_correct_509]

theorem alpha_part_509_0 : alphaPart 509 0 = 5024482996977699968062287 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_1 : alphaPart 509 1 = 6774357166154412342980979 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_2 : alphaPart 509 2 = 5704045896914018454773740 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_3 : alphaPart 509 3 = 5242124382293773665595825 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_4 : alphaPart 509 4 = 5207673176848525024773068 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_5 : alphaPart 509 5 = 5061907939264375269640607 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_6 : alphaPart 509 6 = 6178113109383325943811395 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_7 : alphaPart 509 7 = 5532694308148080442132151 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_8 : alphaPart 509 8 = 5175699025971967082431390 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_9 : alphaPart 509 9 = 5153607691614059219996191 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_10 : alphaPart 509 10 = 4704087192742607061581698 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_11 : alphaPart 509 11 = 6082357649954384690631128 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_12 : alphaPart 509 12 = 4927996148056821637678705 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_13 : alphaPart 509 13 = 4737496747772843362449550 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_14 : alphaPart 509 14 = 6253833152074983184595479 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_15 : alphaPart 509 15 = 5424471741148693021033193 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_16 : alphaPart 509 16 = 4932059461260385077704090 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_17 : alphaPart 509 17 = 5110979373334877526072805 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_18 : alphaPart 509 18 = 6766205131472069157648580 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_19 : alphaPart 509 19 = 5605173969811181964660875 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_20 : alphaPart 509 20 = 5969259659384715071076924 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_21 : alphaPart 509 21 = 6131906594963510080774169 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_22 : alphaPart 509 22 = 6432962733686516546385527 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_23 : alphaPart 509 23 = 3998679860320148568568575 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_24 : alphaPart 509 24 = 6434195957874186240032063 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_25 : alphaPart 509 25 = 6260850428059205909416532 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_26 : alphaPart 509 26 = 5612717344394020953195139 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_27 : alphaPart 509 27 = 6115180534205593932304777 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_28 : alphaPart 509 28 = 5559996262607680020235660 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_29 : alphaPart 509 29 = 4636359730856470351104999 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_30 : alphaPart 509 30 = 4736392738815494963689168 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_31 : alphaPart 509 31 = 5358380751258041591927328 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_32 : alphaPart 509 32 = 7945583912579202371627580 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_33 : alphaPart 509 33 = 5455350976637295841683128 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_34 : alphaPart 509 34 = 5087562479278593129875640 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_35 : alphaPart 509 35 = 4613857563567427413537567 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_36 : alphaPart 509 36 = 4258087473145849644155373 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_37 : alphaPart 509 37 = 6302001836084376847777793 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_38 : alphaPart 509 38 = 5027155705482349373081859 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_39 : alphaPart 509 39 = 5695922195197785861986258 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_40 : alphaPart 509 40 = 4887299421011875519685910 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_41 : alphaPart 509 41 = 4202186569315303072078578 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_42 : alphaPart 509 42 = 4957371948004237689262677 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_43 : alphaPart 509 43 = 6378161726709830479412339 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_44 : alphaPart 509 44 = 5285115793150616507822292 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_45 : alphaPart 509 45 = 6992475430297659477034137 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_46 : alphaPart 509 46 = 5862936866073075774343105 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_47 : alphaPart 509 47 = 6342793247381888744685026 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_48 : alphaPart 509 48 = 5724514871193383473078948 := by
  rw [alpha_special_eq_509]
  decide +kernel
theorem alpha_part_509_49 : alphaPart 509 49 = 4087841177721828987252106 := by
  rw [alpha_special_eq_509]
  decide +kernel

def alphaValues509 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5024482996977699968062287 else (if b < 2 then 6774357166154412342980979 else 5704045896914018454773740)) else (if b < 4 then 5242124382293773665595825 else (if b < 5 then 5207673176848525024773068 else 5061907939264375269640607))) else (if b < 9 then (if b < 7 then 6178113109383325943811395 else (if b < 8 then 5532694308148080442132151 else 5175699025971967082431390)) else (if b < 10 then 5153607691614059219996191 else (if b < 11 then 4704087192742607061581698 else 6082357649954384690631128)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4927996148056821637678705 else (if b < 14 then 4737496747772843362449550 else 6253833152074983184595479)) else (if b < 16 then 5424471741148693021033193 else (if b < 17 then 4932059461260385077704090 else 5110979373334877526072805))) else (if b < 21 then (if b < 19 then 6766205131472069157648580 else (if b < 20 then 5605173969811181964660875 else 5969259659384715071076924)) else (if b < 23 then (if b < 22 then 6131906594963510080774169 else 6432962733686516546385527) else (if b < 24 then 3998679860320148568568575 else 6434195957874186240032063))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6260850428059205909416532 else (if b < 27 then 5612717344394020953195139 else 6115180534205593932304777)) else (if b < 29 then 5559996262607680020235660 else (if b < 30 then 4636359730856470351104999 else 4736392738815494963689168))) else (if b < 34 then (if b < 32 then 5358380751258041591927328 else (if b < 33 then 7945583912579202371627580 else 5455350976637295841683128)) else (if b < 35 then 5087562479278593129875640 else (if b < 36 then 4613857563567427413537567 else 4258087473145849644155373)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6302001836084376847777793 else (if b < 39 then 5027155705482349373081859 else 5695922195197785861986258)) else (if b < 41 then 4887299421011875519685910 else (if b < 42 then 4202186569315303072078578 else 4957371948004237689262677))) else (if b < 46 then (if b < 44 then 6378161726709830479412339 else (if b < 45 then 5285115793150616507822292 else 6992475430297659477034137)) else (if b < 48 then (if b < 47 then 5862936866073075774343105 else 6342793247381888744685026) else (if b < 49 then 5724514871193383473078948 else 4087841177721828987252106))))))

theorem alpha_row_509 : alphaRow 509 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 509 380000000000000000000000000 alphaValues509
  · intro b
    fin_cases b
    · exact alpha_part_509_0
    · exact alpha_part_509_1
    · exact alpha_part_509_2
    · exact alpha_part_509_3
    · exact alpha_part_509_4
    · exact alpha_part_509_5
    · exact alpha_part_509_6
    · exact alpha_part_509_7
    · exact alpha_part_509_8
    · exact alpha_part_509_9
    · exact alpha_part_509_10
    · exact alpha_part_509_11
    · exact alpha_part_509_12
    · exact alpha_part_509_13
    · exact alpha_part_509_14
    · exact alpha_part_509_15
    · exact alpha_part_509_16
    · exact alpha_part_509_17
    · exact alpha_part_509_18
    · exact alpha_part_509_19
    · exact alpha_part_509_20
    · exact alpha_part_509_21
    · exact alpha_part_509_22
    · exact alpha_part_509_23
    · exact alpha_part_509_24
    · exact alpha_part_509_25
    · exact alpha_part_509_26
    · exact alpha_part_509_27
    · exact alpha_part_509_28
    · exact alpha_part_509_29
    · exact alpha_part_509_30
    · exact alpha_part_509_31
    · exact alpha_part_509_32
    · exact alpha_part_509_33
    · exact alpha_part_509_34
    · exact alpha_part_509_35
    · exact alpha_part_509_36
    · exact alpha_part_509_37
    · exact alpha_part_509_38
    · exact alpha_part_509_39
    · exact alpha_part_509_40
    · exact alpha_part_509_41
    · exact alpha_part_509_42
    · exact alpha_part_509_43
    · exact alpha_part_509_44
    · exact alpha_part_509_45
    · exact alpha_part_509_46
    · exact alpha_part_509_47
    · exact alpha_part_509_48
    · exact alpha_part_509_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
