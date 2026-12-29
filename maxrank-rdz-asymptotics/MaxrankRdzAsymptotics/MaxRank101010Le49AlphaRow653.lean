module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized653 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r495 col / rDen col % 65536) + 1163546709806772472086238 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r505 col / rDen col % 65536) + 1427278492332639941485200 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r515 col / rDen col % 65536) + 1144172784664708055440861 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r525 col / rDen col % 65536) + 1165637945985789346525044 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r535 col / rDen col % 65536) + 1171732602766912739818576 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r545 col / rDen col % 65536) + 1131277542610978533559026 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r555 col / rDen col % 65536) + 1178002375792875462777749 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r565 col / rDen col % 65536) + 1219018644430707952979078 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r575 col / rDen col % 65536) + 1282285556751587177329706 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r585 col / rDen col % 65536) + 1210296376807301078494512 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r595 col / rDen col % 65536) + 1292760994319944023291176 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r605 col / rDen col % 65536) + 1367998234386916101038752 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r615 col / rDen col % 65536) + 1218008980987768763268116 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r625 col / rDen col % 65536) + 1165676508781528960523667 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r635 col / rDen col % 65536) + 1182522218498428817649320 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r645 col / rDen col % 65536) + 1200238680652355983041666 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r655 col / rDen col % 65536) + 1201317175580661472984582 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r665 col / rDen col % 65536) + 1189340852555711787087720 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r675 col / rDen col % 65536) + 1235391563341252034456176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r685 col / rDen col % 65536) + 1207291946096661026720768 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r695 col / rDen col % 65536) + 1095090265873412508245151 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r705 col / rDen col % 65536) + 1199443173101183564455272 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r715 col / rDen col % 65536) + 1213319386685003443193532 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r725 col / rDen col % 65536) + 1181016860540424513920940 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r735 col / rDen col % 65536) + 1206591327160048200765454 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r745 col / rDen col % 65536) + 1160199624200344111551496 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r755 col / rDen col % 65536) + 1202689916416540579059406 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r765 col / rDen col % 65536) + 1198144985545610818893076 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r775 col / rDen col % 65536) + 1269329298609073417608433 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r785 col / rDen col % 65536) + 1283526766120464286033290 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r795 col / rDen col % 65536) + 1210008567392223271481016 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r805 col / rDen col % 65536) + 1159386869018787237219688 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r815 col / rDen col % 65536) + 1175131930342918937431172 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r825 col / rDen col % 65536) + 1165632995397453364778756 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r835 col / rDen col % 65536) + 1119687678986499068134036 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r845 col / rDen col % 65536) + 1154998816654553242725376 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r855 col / rDen col % 65536) + 824699781871870627396720 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r865 col / rDen col % 65536) + 1143571567492363552591396 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r875 col / rDen col % 65536) + 1274248851338825233929679 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r885 col / rDen col % 65536) + 1249625111129819608759840 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r895 col / rDen col % 65536) + 1221507831229336973229772 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r905 col / rDen col % 65536) + 1250333951135735521868644 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r915 col / rDen col % 65536) + 1193705167775143787712712 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r925 col / rDen col % 65536) + 1157769836660218541963896 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r935 col / rDen col % 65536) + 1209794109443880870798092 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r945 col / rDen col % 65536) + 1232133037016599155105691 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r955 col / rDen col % 65536) + 1262454026584808784445156 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r965 col / rDen col % 65536) + 1355620382412493392392159 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r975 col / rDen col % 65536) + 1218777276373539684438774 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177087864298845528758572613 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_653 (col : Nat) : specialized653 col = jrNat 653 col := by
  rfl

def alphaSpecial653 (b : Nat) : Nat :=
  sumNat (fun j => (specialized653 (20*b+j) - if 653 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_653 (b : Nat) : alphaPart 653 b = alphaSpecial653 b := by
  unfold alphaPart alphaSpecial653
  simp only [specialized_correct_653]

theorem alpha_part_653_0 : alphaPart 653 0 = 5343965158608266709502391 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_1 : alphaPart 653 1 = 5913729611379344089309533 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_2 : alphaPart 653 2 = 4528583016091809032403986 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_3 : alphaPart 653 3 = 4995610123299908289600106 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_4 : alphaPart 653 4 = 4620873761790827534936023 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_5 : alphaPart 653 5 = 5171760201995712199263721 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_6 : alphaPart 653 6 = 4163910685105259250035768 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_7 : alphaPart 653 7 = 5728057600870358986481439 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_8 : alphaPart 653 8 = 3720187789422395379797179 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_9 : alphaPart 653 9 = 6678878449580278372178344 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_10 : alphaPart 653 10 = 4291252308730385357034747 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_11 : alphaPart 653 11 = 5538246714835410185642585 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_12 : alphaPart 653 12 = 3115420687442497366846962 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_13 : alphaPart 653 13 = 4046980858032119094636044 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_14 : alphaPart 653 14 = 5465190987596987647873254 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_15 : alphaPart 653 15 = 5298442412952444635018003 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_16 : alphaPart 653 16 = 5221249222137359893403554 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_17 : alphaPart 653 17 = 4315369453279885780240896 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_18 : alphaPart 653 18 = 5330317713759749828367773 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_19 : alphaPart 653 19 = 4302944248571776358352647 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_20 : alphaPart 653 20 = 5607887072162019986176171 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_21 : alphaPart 653 21 = 5138262010499142738106567 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_22 : alphaPart 653 22 = 3955332731072259818678727 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_23 : alphaPart 653 23 = 4589910795682328977241174 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_24 : alphaPart 653 24 = 5685097682647067021907112 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_25 : alphaPart 653 25 = 4801421018589884066847550 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_26 : alphaPart 653 26 = 3829533877134745829887027 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_27 : alphaPart 653 27 = 6692487002593049435878183 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_28 : alphaPart 653 28 = 5865689421817450275329674 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_29 : alphaPart 653 29 = 4322189948994721842558965 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_30 : alphaPart 653 30 = 4994465489701790361043590 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_31 : alphaPart 653 31 = 6472995674463515035145322 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_32 : alphaPart 653 32 = 4176672598029178977507524 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_33 : alphaPart 653 33 = 4690234872889421200783965 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_34 : alphaPart 653 34 = 3832450034925842262395510 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_35 : alphaPart 653 35 = 6177488934542068586001880 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_36 : alphaPart 653 36 = 4383127581494701674714050 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_37 : alphaPart 653 37 = 4994937023888758226620540 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_38 : alphaPart 653 38 = 5096314586094553835261177 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_39 : alphaPart 653 39 = 4666719171886253988649959 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_40 : alphaPart 653 40 = 4369889020463263674722940 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_41 : alphaPart 653 41 = 4982251098466705520870162 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_42 : alphaPart 653 42 = 5572006053326024061025242 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_43 : alphaPart 653 43 = 3929464091441751391477207 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_44 : alphaPart 653 44 = 5971958963668509063511381 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_45 : alphaPart 653 45 = 4663433530401100202986014 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_46 : alphaPart 653 46 = 6026106093340527385743379 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_47 : alphaPart 653 47 = 4009817200570428841386837 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_48 : alphaPart 653 48 = 5725931883279737489620820 := by
  rw [alpha_special_eq_653]
  decide +kernel
theorem alpha_part_653_49 : alphaPart 653 49 = 3963493852316097213010577 := by
  rw [alpha_special_eq_653]
  decide +kernel

def alphaValues653 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5343965158608266709502391 else (if b < 2 then 5913729611379344089309533 else 4528583016091809032403986)) else (if b < 4 then 4995610123299908289600106 else (if b < 5 then 4620873761790827534936023 else 5171760201995712199263721))) else (if b < 9 then (if b < 7 then 4163910685105259250035768 else (if b < 8 then 5728057600870358986481439 else 3720187789422395379797179)) else (if b < 10 then 6678878449580278372178344 else (if b < 11 then 4291252308730385357034747 else 5538246714835410185642585)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3115420687442497366846962 else (if b < 14 then 4046980858032119094636044 else 5465190987596987647873254)) else (if b < 16 then 5298442412952444635018003 else (if b < 17 then 5221249222137359893403554 else 4315369453279885780240896))) else (if b < 21 then (if b < 19 then 5330317713759749828367773 else (if b < 20 then 4302944248571776358352647 else 5607887072162019986176171)) else (if b < 23 then (if b < 22 then 5138262010499142738106567 else 3955332731072259818678727) else (if b < 24 then 4589910795682328977241174 else 5685097682647067021907112))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4801421018589884066847550 else (if b < 27 then 3829533877134745829887027 else 6692487002593049435878183)) else (if b < 29 then 5865689421817450275329674 else (if b < 30 then 4322189948994721842558965 else 4994465489701790361043590))) else (if b < 34 then (if b < 32 then 6472995674463515035145322 else (if b < 33 then 4176672598029178977507524 else 4690234872889421200783965)) else (if b < 35 then 3832450034925842262395510 else (if b < 36 then 6177488934542068586001880 else 4383127581494701674714050)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4994937023888758226620540 else (if b < 39 then 5096314586094553835261177 else 4666719171886253988649959)) else (if b < 41 then 4369889020463263674722940 else (if b < 42 then 4982251098466705520870162 else 5572006053326024061025242))) else (if b < 46 then (if b < 44 then 3929464091441751391477207 else (if b < 45 then 5971958963668509063511381 else 4663433530401100202986014)) else (if b < 48 then (if b < 47 then 6026106093340527385743379 else 4009817200570428841386837) else (if b < 49 then 5725931883279737489620820 else 3963493852316097213010577))))))

theorem alpha_row_653 : alphaRow 653 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 653 380000000000000000000000000 alphaValues653
  · intro b
    fin_cases b
    · exact alpha_part_653_0
    · exact alpha_part_653_1
    · exact alpha_part_653_2
    · exact alpha_part_653_3
    · exact alpha_part_653_4
    · exact alpha_part_653_5
    · exact alpha_part_653_6
    · exact alpha_part_653_7
    · exact alpha_part_653_8
    · exact alpha_part_653_9
    · exact alpha_part_653_10
    · exact alpha_part_653_11
    · exact alpha_part_653_12
    · exact alpha_part_653_13
    · exact alpha_part_653_14
    · exact alpha_part_653_15
    · exact alpha_part_653_16
    · exact alpha_part_653_17
    · exact alpha_part_653_18
    · exact alpha_part_653_19
    · exact alpha_part_653_20
    · exact alpha_part_653_21
    · exact alpha_part_653_22
    · exact alpha_part_653_23
    · exact alpha_part_653_24
    · exact alpha_part_653_25
    · exact alpha_part_653_26
    · exact alpha_part_653_27
    · exact alpha_part_653_28
    · exact alpha_part_653_29
    · exact alpha_part_653_30
    · exact alpha_part_653_31
    · exact alpha_part_653_32
    · exact alpha_part_653_33
    · exact alpha_part_653_34
    · exact alpha_part_653_35
    · exact alpha_part_653_36
    · exact alpha_part_653_37
    · exact alpha_part_653_38
    · exact alpha_part_653_39
    · exact alpha_part_653_40
    · exact alpha_part_653_41
    · exact alpha_part_653_42
    · exact alpha_part_653_43
    · exact alpha_part_653_44
    · exact alpha_part_653_45
    · exact alpha_part_653_46
    · exact alpha_part_653_47
    · exact alpha_part_653_48
    · exact alpha_part_653_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
