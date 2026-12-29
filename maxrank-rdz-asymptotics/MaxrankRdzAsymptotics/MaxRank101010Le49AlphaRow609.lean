module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized609 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1364490877155513382092071 * (r6 col / rDen col % 65536) + 1056417762958009449462182 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r989 col / rDen col % 65536))) + (1070998961469332429391496 * (r16 col / rDen col % 65536) + 1380664286338763720713296 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r999 col / rDen col % 65536))) + (1221140699531738393753581 * (r26 col / rDen col % 65536) + 1189274767923627428575531 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1009 col / rDen col % 65536))) + (1112647507714363981364845 * (r36 col / rDen col % 65536) + 1486633029532191398903990 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1019 col / rDen col % 65536))) + (1114575720044100798435829 * (r46 col / rDen col % 65536) + 1052044937343087259435516 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1029 col / rDen col % 65536))) + (1110462768518875075664320 * (r56 col / rDen col % 65536) + 1360004743228496941994134 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1039 col / rDen col % 65536))) + (1226434988016247337789422 * (r66 col / rDen col % 65536) + 1199110186954249164636830 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1049 col / rDen col % 65536))) + (1166006785167358846672522 * (r76 col / rDen col % 65536) + 1203424479021681992646814 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1059 col / rDen col % 65536))) + (980609183043720652104544 * (r86 col / rDen col % 65536) + 1021409853613717466209136 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1069 col / rDen col % 65536))) + (1202233081398231841068986 * (r96 col / rDen col % 65536) + 1199244776189358246578246 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1079 col / rDen col % 65536))) + (1218207765182047081716206 * (r106 col / rDen col % 65536) + 1202777673659508323262876 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1089 col / rDen col % 65536))) + (1193970179125016817350916 * (r116 col / rDen col % 65536) + 1136761389351666341711316 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1099 col / rDen col % 65536))) + (1181899479756549902400098 * (r126 col / rDen col % 65536) + 1137786956361135291411956 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1109 col / rDen col % 65536))) + (1245993614490306694272373 * (r136 col / rDen col % 65536) + 1239238119125461815870415 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1119 col / rDen col % 65536))) + (1281036024485779692612676 * (r146 col / rDen col % 65536) + 1270971817893875671165951 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1129 col / rDen col % 65536))) + (1178855581120397254904448 * (r156 col / rDen col % 65536) + 1201981277497024321327536 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1139 col / rDen col % 65536))) + (1135350131712094147908498 * (r166 col / rDen col % 65536) + 1134593434624255087023148 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1149 col / rDen col % 65536))) + (1188891800286286906048768 * (r176 col / rDen col % 65536) + 1255184129192449691705024 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1159 col / rDen col % 65536))) + (1204776260082387423961936 * (r186 col / rDen col % 65536) + 1204341238233064850438551 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1169 col / rDen col % 65536))) + (1242323938435819682929504 * (r196 col / rDen col % 65536) + 1226089774784050863676672 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1179 col / rDen col % 65536))) + (1206471835495426554867910 * (r206 col / rDen col % 65536) + 1221326596001831226975673 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1189 col / rDen col % 65536))) + (1091709432168429234466760 * (r216 col / rDen col % 65536) + 1181932598596474567850300 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1199 col / rDen col % 65536))) + (1244769380955309768633694 * (r226 col / rDen col % 65536) + 1205685558884329472555800 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1209 col / rDen col % 65536))) + (1252294533567466665609230 * (r236 col / rDen col % 65536) + 1135174851456145420613198 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1219 col / rDen col % 65536))) + (1155320144156096466772471 * (r246 col / rDen col % 65536) + 1237477560430619045967790 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1229 col / rDen col % 65536))) + (1225842034136332266743724 * (r256 col / rDen col % 65536) + 1190914253352725716152316 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1239 col / rDen col % 65536))) + (1294780266208098635532370 * (r266 col / rDen col % 65536) + 1204705643874385106464933 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1249 col / rDen col % 65536))) + (1235065365489008875539435 * (r276 col / rDen col % 65536) + 1194133853357684689970226 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1259 col / rDen col % 65536))) + (1236214358218038414377194 * (r286 col / rDen col % 65536) + 1194677468174627613620455 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1269 col / rDen col % 65536))) + (1210404363049212392809360 * (r296 col / rDen col % 65536) + 1175294176723256516716570 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1279 col / rDen col % 65536))) + (1268824809185700854832529 * (r306 col / rDen col % 65536) + 1234961652399979609263516 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1289 col / rDen col % 65536))) + (1128585149595783530521784 * (r316 col / rDen col % 65536) + 1346533954045194284652580 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1299 col / rDen col % 65536))) + (1196887393805899746493384 * (r326 col / rDen col % 65536) + 1197857095242020615119768 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1309 col / rDen col % 65536))) + (1135556991479332750847038 * (r336 col / rDen col % 65536) + 1475107073577299418955766 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1319 col / rDen col % 65536))) + (1101316821200715962382304 * (r346 col / rDen col % 65536) + 1087183528222020263250835 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1329 col / rDen col % 65536))) + (1333636198797871151220184 * (r356 col / rDen col % 65536) + 1252049427960362112334720 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1339 col / rDen col % 65536))) + (1161873978890766628824960 * (r366 col / rDen col % 65536) + 1034431855280806489362352 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1349 col / rDen col % 65536))) + (1211270192594595745451082 * (r376 col / rDen col % 65536) + 1205496286705844125654216 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1359 col / rDen col % 65536))) + (1492241723395968165596878 * (r386 col / rDen col % 65536) + 1296321347694961359590710 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1369 col / rDen col % 65536))) + (906673692285452963453088 * (r396 col / rDen col % 65536) + 1134259851402643009469848 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1379 col / rDen col % 65536))) + (1218083313727331733089236 * (r406 col / rDen col % 65536) + 1210564484219648973094222 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1389 col / rDen col % 65536))) + (1107491699893255887335188 * (r416 col / rDen col % 65536) + 1251041885520506211093715 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1399 col / rDen col % 65536))) + (1182723874610517004282801 * (r426 col / rDen col % 65536) + 1196536204495710382899676 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1409 col / rDen col % 65536))) + (1178228550097741900232233 * (r436 col / rDen col % 65536) + 1242827980650073345759756 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1419 col / rDen col % 65536))) + (1117434877751297466133184 * (r446 col / rDen col % 65536) + 1035575532196208626293888 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1429 col / rDen col % 65536))) + (1148337515057656857096092 * (r456 col / rDen col % 65536) + 1197625029414183832564466 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1439 col / rDen col % 65536))) + (1205986243083345282245208 * (r466 col / rDen col % 65536) + 1201774899385196097734496 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1449 col / rDen col % 65536))) + (1092441152128007814755476 * (r476 col / rDen col % 65536) + 1303585990847344535353851 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1459 col / rDen col % 65536))) + (1223215292721452108996356 * (r486 col / rDen col % 65536) + 1206396717137641338792370 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177159492333302424029953906 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_609 (col : Nat) : specialized609 col = jrNat 609 col := by
  rfl

def alphaSpecial609 (b : Nat) : Nat :=
  sumNat (fun j => (specialized609 (20*b+j) - if 609 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_609 (b : Nat) : alphaPart 609 b = alphaSpecial609 b := by
  unfold alphaPart alphaSpecial609
  simp only [specialized_correct_609]

theorem alpha_part_609_0 : alphaPart 609 0 = 4730171704619311870785637 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_1 : alphaPart 609 1 = 5720500415265995552804942 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_2 : alphaPart 609 2 = 4973702703133550335018515 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_3 : alphaPart 609 3 = 4202234463052725288522358 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_4 : alphaPart 609 4 = 5601011795885295807628530 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_5 : alphaPart 609 5 = 6564029447899500090844452 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_6 : alphaPart 609 6 = 5869548370233059979591720 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_7 : alphaPart 609 7 = 7147278422703339000268151 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_8 : alphaPart 609 8 = 5589137300951994094942720 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_9 : alphaPart 609 9 = 5604637140542189265958032 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_10 : alphaPart 609 10 = 4283050313180165508883569 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_11 : alphaPart 609 11 = 5469791452293913675619169 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_12 : alphaPart 609 12 = 4472072827724603811133151 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_13 : alphaPart 609 13 = 5250289930036128767159902 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_14 : alphaPart 609 14 = 4914187217173573266207940 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_15 : alphaPart 609 15 = 4743165857896855113697140 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_16 : alphaPart 609 16 = 5530992573360889408966800 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_17 : alphaPart 609 17 = 4026567993052241618649765 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_18 : alphaPart 609 18 = 4961733208692724320103367 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_19 : alphaPart 609 19 = 5705096914211948783754869 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_20 : alphaPart 609 20 = 6007068358945621250469626 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_21 : alphaPart 609 21 = 5411175061796172581978567 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_22 : alphaPart 609 22 = 6215475286463752288756167 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_23 : alphaPart 609 23 = 4960275640195770920822789 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_24 : alphaPart 609 24 = 6884350378472801468591575 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_25 : alphaPart 609 25 = 5001773064677646169716282 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_26 : alphaPart 609 26 = 4334050046965537898443960 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_27 : alphaPart 609 27 = 5208732032580892128851364 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_28 : alphaPart 609 28 = 6026162817488149372937875 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_29 : alphaPart 609 29 = 7466763696801928279693875 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_30 : alphaPart 609 30 = 6087551090459356233856197 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_31 : alphaPart 609 31 = 6013905790815367470975499 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_32 : alphaPart 609 32 = 7360149077222622136800477 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_33 : alphaPart 609 33 = 5549359510242342892527838 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_34 : alphaPart 609 34 = 7261453742020877366099246 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_35 : alphaPart 609 35 = 5241660329196134355579000 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_36 : alphaPart 609 36 = 4799374655627207443667896 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_37 : alphaPart 609 37 = 7249846981919831130776244 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_38 : alphaPart 609 38 = 6314932514163515871415917 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_39 : alphaPart 609 39 = 6703354604213117542671506 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_40 : alphaPart 609 40 = 5081493098755901705760390 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_41 : alphaPart 609 41 = 6300966094253421116749218 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_42 : alphaPart 609 42 = 6398276304007908425173425 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_43 : alphaPart 609 43 = 4747768099770996161974237 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_44 : alphaPart 609 44 = 6468955814674206229887087 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_45 : alphaPart 609 45 = 5584691867848732703507040 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_46 : alphaPart 609 46 = 5416578440067392318763529 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_47 : alphaPart 609 47 = 6104256576309325824488223 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_48 : alphaPart 609 48 = 6236275256792198917657036 := by
  rw [alpha_special_eq_609]
  decide +kernel
theorem alpha_part_609_49 : alphaPart 609 49 = 6955155100523309350775189 := by
  rw [alpha_special_eq_609]
  decide +kernel

def alphaValues609 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4730171704619311870785637 else (if b < 2 then 5720500415265995552804942 else 4973702703133550335018515)) else (if b < 4 then 4202234463052725288522358 else (if b < 5 then 5601011795885295807628530 else 6564029447899500090844452))) else (if b < 9 then (if b < 7 then 5869548370233059979591720 else (if b < 8 then 7147278422703339000268151 else 5589137300951994094942720)) else (if b < 10 then 5604637140542189265958032 else (if b < 11 then 4283050313180165508883569 else 5469791452293913675619169)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4472072827724603811133151 else (if b < 14 then 5250289930036128767159902 else 4914187217173573266207940)) else (if b < 16 then 4743165857896855113697140 else (if b < 17 then 5530992573360889408966800 else 4026567993052241618649765))) else (if b < 21 then (if b < 19 then 4961733208692724320103367 else (if b < 20 then 5705096914211948783754869 else 6007068358945621250469626)) else (if b < 23 then (if b < 22 then 5411175061796172581978567 else 6215475286463752288756167) else (if b < 24 then 4960275640195770920822789 else 6884350378472801468591575))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5001773064677646169716282 else (if b < 27 then 4334050046965537898443960 else 5208732032580892128851364)) else (if b < 29 then 6026162817488149372937875 else (if b < 30 then 7466763696801928279693875 else 6087551090459356233856197))) else (if b < 34 then (if b < 32 then 6013905790815367470975499 else (if b < 33 then 7360149077222622136800477 else 5549359510242342892527838)) else (if b < 35 then 7261453742020877366099246 else (if b < 36 then 5241660329196134355579000 else 4799374655627207443667896)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7249846981919831130776244 else (if b < 39 then 6314932514163515871415917 else 6703354604213117542671506)) else (if b < 41 then 5081493098755901705760390 else (if b < 42 then 6300966094253421116749218 else 6398276304007908425173425))) else (if b < 46 then (if b < 44 then 4747768099770996161974237 else (if b < 45 then 6468955814674206229887087 else 5584691867848732703507040)) else (if b < 48 then (if b < 47 then 5416578440067392318763529 else 6104256576309325824488223) else (if b < 49 then 6236275256792198917657036 else 6955155100523309350775189))))))

theorem alpha_row_609 : alphaRow 609 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 609 380000000000000000000000000 alphaValues609
  · intro b
    fin_cases b
    · exact alpha_part_609_0
    · exact alpha_part_609_1
    · exact alpha_part_609_2
    · exact alpha_part_609_3
    · exact alpha_part_609_4
    · exact alpha_part_609_5
    · exact alpha_part_609_6
    · exact alpha_part_609_7
    · exact alpha_part_609_8
    · exact alpha_part_609_9
    · exact alpha_part_609_10
    · exact alpha_part_609_11
    · exact alpha_part_609_12
    · exact alpha_part_609_13
    · exact alpha_part_609_14
    · exact alpha_part_609_15
    · exact alpha_part_609_16
    · exact alpha_part_609_17
    · exact alpha_part_609_18
    · exact alpha_part_609_19
    · exact alpha_part_609_20
    · exact alpha_part_609_21
    · exact alpha_part_609_22
    · exact alpha_part_609_23
    · exact alpha_part_609_24
    · exact alpha_part_609_25
    · exact alpha_part_609_26
    · exact alpha_part_609_27
    · exact alpha_part_609_28
    · exact alpha_part_609_29
    · exact alpha_part_609_30
    · exact alpha_part_609_31
    · exact alpha_part_609_32
    · exact alpha_part_609_33
    · exact alpha_part_609_34
    · exact alpha_part_609_35
    · exact alpha_part_609_36
    · exact alpha_part_609_37
    · exact alpha_part_609_38
    · exact alpha_part_609_39
    · exact alpha_part_609_40
    · exact alpha_part_609_41
    · exact alpha_part_609_42
    · exact alpha_part_609_43
    · exact alpha_part_609_44
    · exact alpha_part_609_45
    · exact alpha_part_609_46
    · exact alpha_part_609_47
    · exact alpha_part_609_48
    · exact alpha_part_609_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
