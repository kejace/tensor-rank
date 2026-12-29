module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized351 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r3 col / rDen col % 65536) + 1379056963808228477446368 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r13 col / rDen col % 65536) + 1227138793283543983785016 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r23 col / rDen col % 65536) + 1141176401829431622428314 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r33 col / rDen col % 65536) + 1281625854722828594056765 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r43 col / rDen col % 65536) + 1187979794815987702426087 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r53 col / rDen col % 65536) + 1183834615245016229158126 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r63 col / rDen col % 65536) + 977252898335850229983616 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r73 col / rDen col % 65536) + 1157445460644638451893883 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r83 col / rDen col % 65536) + 1375227529427116076539991 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r93 col / rDen col % 65536) + 1230825976337912309835982 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r103 col / rDen col % 65536) + 1114088695067385030309244 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r113 col / rDen col % 65536) + 1149491573861756218198229 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r123 col / rDen col % 65536) + 1130488916420882799162351 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r133 col / rDen col % 65536) + 1181616567918478963343979 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r143 col / rDen col % 65536) + 1210693865285888575162348 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r153 col / rDen col % 65536) + 1174781806053820699153909 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r163 col / rDen col % 65536) + 1115046102082882837985176 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r173 col / rDen col % 65536) + 1298211941496249003715311 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r183 col / rDen col % 65536) + 1185131363303202095785844 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r193 col / rDen col % 65536) + 1205293575980329865977376 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r203 col / rDen col % 65536) + 1320392099046795494652010 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r213 col / rDen col % 65536) + 1240374719563327350581344 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r223 col / rDen col % 65536) + 1201255969849628862634532 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r233 col / rDen col % 65536) + 1205960077638527332968628 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r243 col / rDen col % 65536) + 1269361879883250580363261 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r253 col / rDen col % 65536) + 1133665822671949207762456 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r263 col / rDen col % 65536) + 1227290355532663845288688 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r273 col / rDen col % 65536) + 1206719841037939487030685 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r283 col / rDen col % 65536) + 1211970729029357227412959 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r293 col / rDen col % 65536) + 1273699186961187356816016 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r303 col / rDen col % 65536) + 1201541977334189391448450 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r313 col / rDen col % 65536) + 1222511250123487509737228 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r323 col / rDen col % 65536) + 1190207361888254353036306 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r333 col / rDen col % 65536) + 1268041530245208091007835 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r343 col / rDen col % 65536) + 1085662393506364871777398 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r353 col / rDen col % 65536) + 1206714544471097003504350 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r363 col / rDen col % 65536) + 1172598835345821263165612 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r373 col / rDen col % 65536) + 1191170494758663450495661 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r383 col / rDen col % 65536) + 1206080732837410710729166 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r393 col / rDen col % 65536) + 1216115597205729144420904 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r403 col / rDen col % 65536) + 1375120680470479090248901 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r413 col / rDen col % 65536) + 1233068012650314401516105 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r423 col / rDen col % 65536) + 1218982233036449934460191 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r433 col / rDen col % 65536) + 1254719603213556732738872 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r443 col / rDen col % 65536) + 1169693975391016613455333 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r453 col / rDen col % 65536) + 1199408032600036252582117 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r463 col / rDen col % 65536) + 1206995028006961659205829 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r473 col / rDen col % 65536) + 1230024983053903694532832 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r483 col / rDen col % 65536) + 1307874458565623613496584 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176980156132131982367269918 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_351 (col : Nat) : specialized351 col = jrNat 351 col := by
  rfl

def alphaSpecial351 (b : Nat) : Nat :=
  sumNat (fun j => (specialized351 (20*b+j) - if 351 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_351 (b : Nat) : alphaPart 351 b = alphaSpecial351 b := by
  unfold alphaPart alphaSpecial351
  simp only [specialized_correct_351]

theorem alpha_part_351_0 : alphaPart 351 0 = 5407530416655390274976155 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_1 : alphaPart 351 1 = 5018437385390346090003954 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_2 : alphaPart 351 2 = 5271988006998746224299933 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_3 : alphaPart 351 3 = 5442326591514820795509618 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_4 : alphaPart 351 4 = 6555639605914274457533813 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_5 : alphaPart 351 5 = 5666257307418678667192434 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_6 : alphaPart 351 6 = 5159198655783445434206046 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_7 : alphaPart 351 7 = 5329295576309643525226963 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_8 : alphaPart 351 8 = 4044279652614955370216985 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_9 : alphaPart 351 9 = 4476102787019339022498638 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_10 : alphaPart 351 10 = 5262642574340344095984961 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_11 : alphaPart 351 11 = 4901189176433067519853889 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_12 : alphaPart 351 12 = 5246402877298526747682736 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_13 : alphaPart 351 13 = 5760084688392811569019196 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_14 : alphaPart 351 14 = 4534493549689977359529781 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_15 : alphaPart 351 15 = 4994319148902319164217431 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_16 : alphaPart 351 16 = 3443935967421859575520337 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_17 : alphaPart 351 17 = 5308104946674960017410677 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_18 : alphaPart 351 18 = 4253588026842857359921633 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_19 : alphaPart 351 19 = 4552017518162362802876039 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_20 : alphaPart 351 20 = 5110891775007239842866641 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_21 : alphaPart 351 21 = 4982742036825431717958266 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_22 : alphaPart 351 22 = 5456708806831610273515030 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_23 : alphaPart 351 23 = 4837840355871664165791938 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_24 : alphaPart 351 24 = 4073916779693074422964259 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_25 : alphaPart 351 25 = 5088853798109308221095890 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_26 : alphaPart 351 26 = 5208016826422601308107811 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_27 : alphaPart 351 27 = 6625026424133000490269026 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_28 : alphaPart 351 28 = 4354189950546527092643799 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_29 : alphaPart 351 29 = 3975776253393049973508926 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_30 : alphaPart 351 30 = 5017763512236432966207127 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_31 : alphaPart 351 31 = 5710052801488642317944317 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_32 : alphaPart 351 32 = 5293990146947203807689839 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_33 : alphaPart 351 33 = 4683956526521435083378584 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_34 : alphaPart 351 34 = 5504235258201351311708225 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_35 : alphaPart 351 35 = 4102902001304244537876982 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_36 : alphaPart 351 36 = 4663219409167243716706940 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_37 : alphaPart 351 37 = 5255941685581107136025040 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_38 : alphaPart 351 38 = 5068564396258270740923309 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_39 : alphaPart 351 39 = 5736852232213315197723923 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_40 : alphaPart 351 40 = 5014801043606593545350451 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_41 : alphaPart 351 41 = 5814934752179487235293901 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_42 : alphaPart 351 42 = 5606522883320831266892791 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_43 : alphaPart 351 43 = 5948154419912211425536291 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_44 : alphaPart 351 44 = 6008338781352492639451655 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_45 : alphaPart 351 45 = 3903524200911931117664463 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_46 : alphaPart 351 46 = 5461619001615443504991386 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_47 : alphaPart 351 47 = 4497263584234323869269110 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_48 : alphaPart 351 48 = 5465951256022185631047802 := by
  rw [alpha_special_eq_351]
  decide +kernel
theorem alpha_part_351_49 : alphaPart 351 49 = 3957859474781519600659959 := by
  rw [alpha_special_eq_351]
  decide +kernel

def alphaValues351 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5407530416655390274976155 else (if b < 2 then 5018437385390346090003954 else 5271988006998746224299933)) else (if b < 4 then 5442326591514820795509618 else (if b < 5 then 6555639605914274457533813 else 5666257307418678667192434))) else (if b < 9 then (if b < 7 then 5159198655783445434206046 else (if b < 8 then 5329295576309643525226963 else 4044279652614955370216985)) else (if b < 10 then 4476102787019339022498638 else (if b < 11 then 5262642574340344095984961 else 4901189176433067519853889)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5246402877298526747682736 else (if b < 14 then 5760084688392811569019196 else 4534493549689977359529781)) else (if b < 16 then 4994319148902319164217431 else (if b < 17 then 3443935967421859575520337 else 5308104946674960017410677))) else (if b < 21 then (if b < 19 then 4253588026842857359921633 else (if b < 20 then 4552017518162362802876039 else 5110891775007239842866641)) else (if b < 23 then (if b < 22 then 4982742036825431717958266 else 5456708806831610273515030) else (if b < 24 then 4837840355871664165791938 else 4073916779693074422964259))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5088853798109308221095890 else (if b < 27 then 5208016826422601308107811 else 6625026424133000490269026)) else (if b < 29 then 4354189950546527092643799 else (if b < 30 then 3975776253393049973508926 else 5017763512236432966207127))) else (if b < 34 then (if b < 32 then 5710052801488642317944317 else (if b < 33 then 5293990146947203807689839 else 4683956526521435083378584)) else (if b < 35 then 5504235258201351311708225 else (if b < 36 then 4102902001304244537876982 else 4663219409167243716706940)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5255941685581107136025040 else (if b < 39 then 5068564396258270740923309 else 5736852232213315197723923)) else (if b < 41 then 5014801043606593545350451 else (if b < 42 then 5814934752179487235293901 else 5606522883320831266892791))) else (if b < 46 then (if b < 44 then 5948154419912211425536291 else (if b < 45 then 6008338781352492639451655 else 3903524200911931117664463)) else (if b < 48 then (if b < 47 then 5461619001615443504991386 else 4497263584234323869269110) else (if b < 49 then 5465951256022185631047802 else 3957859474781519600659959))))))

theorem alpha_row_351 : alphaRow 351 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 351 380000000000000000000000000 alphaValues351
  · intro b
    fin_cases b
    · exact alpha_part_351_0
    · exact alpha_part_351_1
    · exact alpha_part_351_2
    · exact alpha_part_351_3
    · exact alpha_part_351_4
    · exact alpha_part_351_5
    · exact alpha_part_351_6
    · exact alpha_part_351_7
    · exact alpha_part_351_8
    · exact alpha_part_351_9
    · exact alpha_part_351_10
    · exact alpha_part_351_11
    · exact alpha_part_351_12
    · exact alpha_part_351_13
    · exact alpha_part_351_14
    · exact alpha_part_351_15
    · exact alpha_part_351_16
    · exact alpha_part_351_17
    · exact alpha_part_351_18
    · exact alpha_part_351_19
    · exact alpha_part_351_20
    · exact alpha_part_351_21
    · exact alpha_part_351_22
    · exact alpha_part_351_23
    · exact alpha_part_351_24
    · exact alpha_part_351_25
    · exact alpha_part_351_26
    · exact alpha_part_351_27
    · exact alpha_part_351_28
    · exact alpha_part_351_29
    · exact alpha_part_351_30
    · exact alpha_part_351_31
    · exact alpha_part_351_32
    · exact alpha_part_351_33
    · exact alpha_part_351_34
    · exact alpha_part_351_35
    · exact alpha_part_351_36
    · exact alpha_part_351_37
    · exact alpha_part_351_38
    · exact alpha_part_351_39
    · exact alpha_part_351_40
    · exact alpha_part_351_41
    · exact alpha_part_351_42
    · exact alpha_part_351_43
    · exact alpha_part_351_44
    · exact alpha_part_351_45
    · exact alpha_part_351_46
    · exact alpha_part_351_47
    · exact alpha_part_351_48
    · exact alpha_part_351_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
