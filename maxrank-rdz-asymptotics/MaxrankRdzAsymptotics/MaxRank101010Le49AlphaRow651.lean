module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized651 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r6 col / rDen col % 65536) + 832917121497345934760232 * (r495 col / rDen col % 65536) + 1163546709806772472086238 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r16 col / rDen col % 65536) + 1290142746861050996778016 * (r505 col / rDen col % 65536) + 1427278492332639941485200 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r26 col / rDen col % 65536) + 1122910209265163535234697 * (r515 col / rDen col % 65536) + 1144172784664708055440861 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r36 col / rDen col % 65536) + 1451867897825153772334070 * (r525 col / rDen col % 65536) + 1165637945985789346525044 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r46 col / rDen col % 65536) + 1643943009762785901692956 * (r535 col / rDen col % 65536) + 1171732602766912739818576 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r56 col / rDen col % 65536) + 1234763207749918656489604 * (r545 col / rDen col % 65536) + 1131277542610978533559026 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r66 col / rDen col % 65536) + 1295723977653612826503011 * (r555 col / rDen col % 65536) + 1178002375792875462777749 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r76 col / rDen col % 65536) + 1214205533382365269824750 * (r565 col / rDen col % 65536) + 1219018644430707952979078 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r86 col / rDen col % 65536) + 969018135497201929228266 * (r575 col / rDen col % 65536) + 1282285556751587177329706 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r96 col / rDen col % 65536) + 1205241717549311764722105 * (r585 col / rDen col % 65536) + 1210296376807301078494512 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r106 col / rDen col % 65536) + 1175599391513940459856626 * (r595 col / rDen col % 65536) + 1292760994319944023291176 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r116 col / rDen col % 65536) + 1148685209545445301998268 * (r605 col / rDen col % 65536) + 1367998234386916101038752 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r126 col / rDen col % 65536) + 1029611186825815089865226 * (r615 col / rDen col % 65536) + 1218008980987768763268116 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r136 col / rDen col % 65536) + 1253144850257840153741019 * (r625 col / rDen col % 65536) + 1165676508781528960523667 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r146 col / rDen col % 65536) + 1206549075486811194691540 * (r635 col / rDen col % 65536) + 1182522218498428817649320 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r156 col / rDen col % 65536) + 1198795863269120881660541 * (r645 col / rDen col % 65536) + 1200238680652355983041666 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r166 col / rDen col % 65536) + 1263731740571590262114476 * (r655 col / rDen col % 65536) + 1201317175580661472984582 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r176 col / rDen col % 65536) + 1415983731474392931153852 * (r665 col / rDen col % 65536) + 1189340852555711787087720 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r186 col / rDen col % 65536) + 1250071258277641684277476 * (r675 col / rDen col % 65536) + 1235391563341252034456176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r196 col / rDen col % 65536) + 1197661352038224271678976 * (r685 col / rDen col % 65536) + 1207291946096661026720768 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r206 col / rDen col % 65536) + 1234360229270099991514214 * (r695 col / rDen col % 65536) + 1095090265873412508245151 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r216 col / rDen col % 65536) + 1232929772366243554332288 * (r705 col / rDen col % 65536) + 1199443173101183564455272 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r226 col / rDen col % 65536) + 1212003031475246766354440 * (r715 col / rDen col % 65536) + 1213319386685003443193532 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r236 col / rDen col % 65536) + 1228582934420780702951980 * (r725 col / rDen col % 65536) + 1181016860540424513920940 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r246 col / rDen col % 65536) + 1186065929427149235807346 * (r735 col / rDen col % 65536) + 1206591327160048200765454 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r256 col / rDen col % 65536) + 1280610596815941095976526 * (r745 col / rDen col % 65536) + 1160199624200344111551496 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r266 col / rDen col % 65536) + 1208385202806544809494032 * (r755 col / rDen col % 65536) + 1202689916416540579059406 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r276 col / rDen col % 65536) + 1208094442019218032453626 * (r765 col / rDen col % 65536) + 1198144985545610818893076 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r286 col / rDen col % 65536) + 1209959650871555701112119 * (r775 col / rDen col % 65536) + 1269329298609073417608433 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r296 col / rDen col % 65536) + 1241823601257293657983356 * (r785 col / rDen col % 65536) + 1283526766120464286033290 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r306 col / rDen col % 65536) + 1202481093573693112424136 * (r795 col / rDen col % 65536) + 1210008567392223271481016 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r316 col / rDen col % 65536) + 1191014236272601170746305 * (r805 col / rDen col % 65536) + 1159386869018787237219688 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r326 col / rDen col % 65536) + 1232439534602571443796484 * (r815 col / rDen col % 65536) + 1175131930342918937431172 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r336 col / rDen col % 65536) + 1404175540573722076185246 * (r825 col / rDen col % 65536) + 1165632995397453364778756 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r346 col / rDen col % 65536) + 1313367172605319573307110 * (r835 col / rDen col % 65536) + 1119687678986499068134036 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r356 col / rDen col % 65536) + 1210650277446908291519104 * (r845 col / rDen col % 65536) + 1154998816654553242725376 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r366 col / rDen col % 65536) + 984303808757634907345942 * (r855 col / rDen col % 65536) + 824699781871870627396720 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r376 col / rDen col % 65536) + 1232990823415954880590636 * (r865 col / rDen col % 65536) + 1143571567492363552591396 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r386 col / rDen col % 65536) + 1210577881610850835931086 * (r875 col / rDen col % 65536) + 1274248851338825233929679 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r396 col / rDen col % 65536) + 1202628871432413397226200 * (r885 col / rDen col % 65536) + 1249625111129819608759840 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r406 col / rDen col % 65536) + 1187915297108378497647223 * (r895 col / rDen col % 65536) + 1221507831229336973229772 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r416 col / rDen col % 65536) + 1186154418001895489895607 * (r905 col / rDen col % 65536) + 1250333951135735521868644 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r426 col / rDen col % 65536) + 1252534180500275741165788 * (r915 col / rDen col % 65536) + 1193705167775143787712712 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r436 col / rDen col % 65536) + 1284322435388021112534936 * (r925 col / rDen col % 65536) + 1157769836660218541963896 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r446 col / rDen col % 65536) + 1520613603385139050912284 * (r935 col / rDen col % 65536) + 1209794109443880870798092 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r456 col / rDen col % 65536) + 1206081581793718581489781 * (r945 col / rDen col % 65536) + 1232133037016599155105691 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r466 col / rDen col % 65536) + 1209227798831389865773436 * (r955 col / rDen col % 65536) + 1262454026584808784445156 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r476 col / rDen col % 65536) + 1154633180635438209538724 * (r965 col / rDen col % 65536) + 1355620382412493392392159 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r486 col / rDen col % 65536) + 1187184645710308300261224 * (r975 col / rDen col % 65536) + 1218777276373539684438774 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177377955932224900603506816 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_651 (col : Nat) : specialized651 col = jrNat 651 col := by
  rfl

def alphaSpecial651 (b : Nat) : Nat :=
  sumNat (fun j => (specialized651 (20*b+j) - if 651 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_651 (b : Nat) : alphaPart 651 b = alphaSpecial651 b := by
  unfold alphaPart alphaSpecial651
  simp only [specialized_correct_651]

theorem alpha_part_651_0 : alphaPart 651 0 = 4940325932169562979585332 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_1 : alphaPart 651 1 = 5654560670081685551408425 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_2 : alphaPart 651 2 = 4314737107068463822358648 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_3 : alphaPart 651 3 = 4790812036575469913159312 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_4 : alphaPart 651 4 = 5349620761935641777242703 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_5 : alphaPart 651 5 = 4393255517825611993128289 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_6 : alphaPart 651 6 = 5414782593565120902770795 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_7 : alphaPart 651 7 = 6895890225303650333606784 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_8 : alphaPart 651 8 = 7285517399065506197125395 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_9 : alphaPart 651 9 = 6186757340499547030928838 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_10 : alphaPart 651 10 = 5433385209474087108462979 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_11 : alphaPart 651 11 = 5296401484472713032133907 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_12 : alphaPart 651 12 = 5985801860329429328315936 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_13 : alphaPart 651 13 = 6132691083293981857751008 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_14 : alphaPart 651 14 = 5416645987978461739829325 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_15 : alphaPart 651 15 = 5626910075221264656095001 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_16 : alphaPart 651 16 = 6600440317922827606505973 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_17 : alphaPart 651 17 = 6744848134935373453921354 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_18 : alphaPart 651 18 = 5938771083274364332732432 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_19 : alphaPart 651 19 = 5103856480715175350709738 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_20 : alphaPart 651 20 = 6606762571469026471616078 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_21 : alphaPart 651 21 = 5550116256379884272065221 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_22 : alphaPart 651 22 = 5634031427635954602623826 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_23 : alphaPart 651 23 = 5874973895798304808848804 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_24 : alphaPart 651 24 = 9649898848282287834847542 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_25 : alphaPart 651 25 = 8087629615934439476232065 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_26 : alphaPart 651 26 = 4915616546408438388505979 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_27 : alphaPart 651 27 = 6037047074977381502932030 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_28 : alphaPart 651 28 = 7708447439537642061791094 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_29 : alphaPart 651 29 = 6717743527969830071079967 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_30 : alphaPart 651 30 = 5327676359593320626056633 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_31 : alphaPart 651 31 = 5460362073086268692447388 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_32 : alphaPart 651 32 = 4725952226270284417252744 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_33 : alphaPart 651 33 = 4667022686580344091167698 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_34 : alphaPart 651 34 = 4173542333587248491422274 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_35 : alphaPart 651 35 = 5921352883940001168943820 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_36 : alphaPart 651 36 = 6772450201676952685645866 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_37 : alphaPart 651 37 = 5093750580824466581973769 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_38 : alphaPart 651 38 = 5978934957747514643303534 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_39 : alphaPart 651 39 = 4672774629713611906879359 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_40 : alphaPart 651 40 = 6671958480151398972408318 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_41 : alphaPart 651 41 = 3892317058352148703597177 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_42 : alphaPart 651 42 = 4031693848924063499241021 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_43 : alphaPart 651 43 = 6753241450598602961239161 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_44 : alphaPart 651 44 = 3710147475915151265455782 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_45 : alphaPart 651 45 = 4660232336049065312679860 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_46 : alphaPart 651 46 = 4897286173867445710799887 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_47 : alphaPart 651 47 = 6926225030298199168579136 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_48 : alphaPart 651 48 = 7175945014345635109605461 := by
  rw [alpha_special_eq_651]
  decide +kernel
theorem alpha_part_651_49 : alphaPart 651 49 = 5183396863125959853853853 := by
  rw [alpha_special_eq_651]
  decide +kernel

def alphaValues651 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4940325932169562979585332 else (if b < 2 then 5654560670081685551408425 else 4314737107068463822358648)) else (if b < 4 then 4790812036575469913159312 else (if b < 5 then 5349620761935641777242703 else 4393255517825611993128289))) else (if b < 9 then (if b < 7 then 5414782593565120902770795 else (if b < 8 then 6895890225303650333606784 else 7285517399065506197125395)) else (if b < 10 then 6186757340499547030928838 else (if b < 11 then 5433385209474087108462979 else 5296401484472713032133907)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5985801860329429328315936 else (if b < 14 then 6132691083293981857751008 else 5416645987978461739829325)) else (if b < 16 then 5626910075221264656095001 else (if b < 17 then 6600440317922827606505973 else 6744848134935373453921354))) else (if b < 21 then (if b < 19 then 5938771083274364332732432 else (if b < 20 then 5103856480715175350709738 else 6606762571469026471616078)) else (if b < 23 then (if b < 22 then 5550116256379884272065221 else 5634031427635954602623826) else (if b < 24 then 5874973895798304808848804 else 9649898848282287834847542))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8087629615934439476232065 else (if b < 27 then 4915616546408438388505979 else 6037047074977381502932030)) else (if b < 29 then 7708447439537642061791094 else (if b < 30 then 6717743527969830071079967 else 5327676359593320626056633))) else (if b < 34 then (if b < 32 then 5460362073086268692447388 else (if b < 33 then 4725952226270284417252744 else 4667022686580344091167698)) else (if b < 35 then 4173542333587248491422274 else (if b < 36 then 5921352883940001168943820 else 6772450201676952685645866)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5093750580824466581973769 else (if b < 39 then 5978934957747514643303534 else 4672774629713611906879359)) else (if b < 41 then 6671958480151398972408318 else (if b < 42 then 3892317058352148703597177 else 4031693848924063499241021))) else (if b < 46 then (if b < 44 then 6753241450598602961239161 else (if b < 45 then 3710147475915151265455782 else 4660232336049065312679860)) else (if b < 48 then (if b < 47 then 4897286173867445710799887 else 6926225030298199168579136) else (if b < 49 then 7175945014345635109605461 else 5183396863125959853853853))))))

theorem alpha_row_651 : alphaRow 651 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 651 380000000000000000000000000 alphaValues651
  · intro b
    fin_cases b
    · exact alpha_part_651_0
    · exact alpha_part_651_1
    · exact alpha_part_651_2
    · exact alpha_part_651_3
    · exact alpha_part_651_4
    · exact alpha_part_651_5
    · exact alpha_part_651_6
    · exact alpha_part_651_7
    · exact alpha_part_651_8
    · exact alpha_part_651_9
    · exact alpha_part_651_10
    · exact alpha_part_651_11
    · exact alpha_part_651_12
    · exact alpha_part_651_13
    · exact alpha_part_651_14
    · exact alpha_part_651_15
    · exact alpha_part_651_16
    · exact alpha_part_651_17
    · exact alpha_part_651_18
    · exact alpha_part_651_19
    · exact alpha_part_651_20
    · exact alpha_part_651_21
    · exact alpha_part_651_22
    · exact alpha_part_651_23
    · exact alpha_part_651_24
    · exact alpha_part_651_25
    · exact alpha_part_651_26
    · exact alpha_part_651_27
    · exact alpha_part_651_28
    · exact alpha_part_651_29
    · exact alpha_part_651_30
    · exact alpha_part_651_31
    · exact alpha_part_651_32
    · exact alpha_part_651_33
    · exact alpha_part_651_34
    · exact alpha_part_651_35
    · exact alpha_part_651_36
    · exact alpha_part_651_37
    · exact alpha_part_651_38
    · exact alpha_part_651_39
    · exact alpha_part_651_40
    · exact alpha_part_651_41
    · exact alpha_part_651_42
    · exact alpha_part_651_43
    · exact alpha_part_651_44
    · exact alpha_part_651_45
    · exact alpha_part_651_46
    · exact alpha_part_651_47
    · exact alpha_part_651_48
    · exact alpha_part_651_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
