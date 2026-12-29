module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized153 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177059690942264237863713166 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_153 (col : Nat) : specialized153 col = jrNat 153 col := by
  rfl

def alphaSpecial153 (b : Nat) : Nat :=
  sumNat (fun j => (specialized153 (20*b+j) - if 153 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_153 (b : Nat) : alphaPart 153 b = alphaSpecial153 b := by
  unfold alphaPart alphaSpecial153
  simp only [specialized_correct_153]

theorem alpha_part_153_0 : alphaPart 153 0 = 3718670089617364696568356 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_1 : alphaPart 153 1 = 4251696849433689392790966 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_2 : alphaPart 153 2 = 4241399385365359388573625 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_3 : alphaPart 153 3 = 4848572970486923009276022 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_4 : alphaPart 153 4 = 4958036075376187380082874 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_5 : alphaPart 153 5 = 3545518356860712396255711 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_6 : alphaPart 153 6 = 4155967498989979089278319 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_7 : alphaPart 153 7 = 3408358165828359523531535 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_8 : alphaPart 153 8 = 6300806831019172699545207 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_9 : alphaPart 153 9 = 4344637814722253304503823 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_10 : alphaPart 153 10 = 4301323710295846985942125 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_11 : alphaPart 153 11 = 3112261026698224612912301 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_12 : alphaPart 153 12 = 5756337962029399632525448 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_13 : alphaPart 153 13 = 4504663017336401637344625 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_14 : alphaPart 153 14 = 5032080519693813832288784 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_15 : alphaPart 153 15 = 4353561876088532507879767 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_16 : alphaPart 153 16 = 5113178602693646220966104 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_17 : alphaPart 153 17 = 3851642414211817419943950 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_18 : alphaPart 153 18 = 4332159493254263588805230 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_19 : alphaPart 153 19 = 5600753474241102642824152 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_20 : alphaPart 153 20 = 4303136000617193899518101 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_21 : alphaPart 153 21 = 4456740322774164679576665 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_22 : alphaPart 153 22 = 4502935879415769199353128 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_23 : alphaPart 153 23 = 3619205274475830897568869 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_24 : alphaPart 153 24 = 5789385747527272707372737 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_25 : alphaPart 153 25 = 3628887586075763077923925 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_26 : alphaPart 153 26 = 4721527128765761552196592 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_27 : alphaPart 153 27 = 5198788920391874577805744 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_28 : alphaPart 153 28 = 4040768747270605469347510 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_29 : alphaPart 153 29 = 5615664773745351839356436 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_30 : alphaPart 153 30 = 4241067493061543264869917 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_31 : alphaPart 153 31 = 3807760206035289104658624 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_32 : alphaPart 153 32 = 5260906697957857222788877 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_33 : alphaPart 153 33 = 3606717313612444503531856 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_34 : alphaPart 153 34 = 5390007782614083097422113 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_35 : alphaPart 153 35 = 3782891706298231870983146 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_36 : alphaPart 153 36 = 4119767116603923812915306 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_37 : alphaPart 153 37 = 4532185033380762722917465 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_38 : alphaPart 153 38 = 3689370172340795933259868 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_39 : alphaPart 153 39 = 4606719278909284707668751 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_40 : alphaPart 153 40 = 5591436504294747865310915 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_41 : alphaPart 153 41 = 4553138563007263636804674 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_42 : alphaPart 153 42 = 5615950316909970061850415 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_43 : alphaPart 153 43 = 3212596225463102163260328 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_44 : alphaPart 153 44 = 3985406929667005579470732 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_45 : alphaPart 153 45 = 4727097592442447116282239 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_46 : alphaPart 153 46 = 4429870569755609894511060 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_47 : alphaPart 153 47 = 4677700983953028243770640 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_48 : alphaPart 153 48 = 4701489775646638730292483 := by
  rw [alpha_special_eq_153]
  decide +kernel
theorem alpha_part_153_49 : alphaPart 153 49 = 4338312348328678687278894 := by
  rw [alpha_special_eq_153]
  decide +kernel

def alphaValues153 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3718670089617364696568356 else (if b < 2 then 4251696849433689392790966 else 4241399385365359388573625)) else (if b < 4 then 4848572970486923009276022 else (if b < 5 then 4958036075376187380082874 else 3545518356860712396255711))) else (if b < 9 then (if b < 7 then 4155967498989979089278319 else (if b < 8 then 3408358165828359523531535 else 6300806831019172699545207)) else (if b < 10 then 4344637814722253304503823 else (if b < 11 then 4301323710295846985942125 else 3112261026698224612912301)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5756337962029399632525448 else (if b < 14 then 4504663017336401637344625 else 5032080519693813832288784)) else (if b < 16 then 4353561876088532507879767 else (if b < 17 then 5113178602693646220966104 else 3851642414211817419943950))) else (if b < 21 then (if b < 19 then 4332159493254263588805230 else (if b < 20 then 5600753474241102642824152 else 4303136000617193899518101)) else (if b < 23 then (if b < 22 then 4456740322774164679576665 else 4502935879415769199353128) else (if b < 24 then 3619205274475830897568869 else 5789385747527272707372737))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3628887586075763077923925 else (if b < 27 then 4721527128765761552196592 else 5198788920391874577805744)) else (if b < 29 then 4040768747270605469347510 else (if b < 30 then 5615664773745351839356436 else 4241067493061543264869917))) else (if b < 34 then (if b < 32 then 3807760206035289104658624 else (if b < 33 then 5260906697957857222788877 else 3606717313612444503531856)) else (if b < 35 then 5390007782614083097422113 else (if b < 36 then 3782891706298231870983146 else 4119767116603923812915306)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4532185033380762722917465 else (if b < 39 then 3689370172340795933259868 else 4606719278909284707668751)) else (if b < 41 then 5591436504294747865310915 else (if b < 42 then 4553138563007263636804674 else 5615950316909970061850415))) else (if b < 46 then (if b < 44 then 3212596225463102163260328 else (if b < 45 then 3985406929667005579470732 else 4727097592442447116282239)) else (if b < 48 then (if b < 47 then 4429870569755609894511060 else 4677700983953028243770640) else (if b < 49 then 4701489775646638730292483 else 4338312348328678687278894))))))

theorem alpha_row_153 : alphaRow 153 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 153 380000000000000000000000000 alphaValues153
  · intro b
    fin_cases b
    · exact alpha_part_153_0
    · exact alpha_part_153_1
    · exact alpha_part_153_2
    · exact alpha_part_153_3
    · exact alpha_part_153_4
    · exact alpha_part_153_5
    · exact alpha_part_153_6
    · exact alpha_part_153_7
    · exact alpha_part_153_8
    · exact alpha_part_153_9
    · exact alpha_part_153_10
    · exact alpha_part_153_11
    · exact alpha_part_153_12
    · exact alpha_part_153_13
    · exact alpha_part_153_14
    · exact alpha_part_153_15
    · exact alpha_part_153_16
    · exact alpha_part_153_17
    · exact alpha_part_153_18
    · exact alpha_part_153_19
    · exact alpha_part_153_20
    · exact alpha_part_153_21
    · exact alpha_part_153_22
    · exact alpha_part_153_23
    · exact alpha_part_153_24
    · exact alpha_part_153_25
    · exact alpha_part_153_26
    · exact alpha_part_153_27
    · exact alpha_part_153_28
    · exact alpha_part_153_29
    · exact alpha_part_153_30
    · exact alpha_part_153_31
    · exact alpha_part_153_32
    · exact alpha_part_153_33
    · exact alpha_part_153_34
    · exact alpha_part_153_35
    · exact alpha_part_153_36
    · exact alpha_part_153_37
    · exact alpha_part_153_38
    · exact alpha_part_153_39
    · exact alpha_part_153_40
    · exact alpha_part_153_41
    · exact alpha_part_153_42
    · exact alpha_part_153_43
    · exact alpha_part_153_44
    · exact alpha_part_153_45
    · exact alpha_part_153_46
    · exact alpha_part_153_47
    · exact alpha_part_153_48
    · exact alpha_part_153_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
