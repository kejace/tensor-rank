module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized352 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188739118130773109978649 * (r3 col / rDen col % 65536) + 1155188812161357643134888 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r982 col / rDen col % 65536))) + (1407268416631383135498386 * (r13 col / rDen col % 65536) + 1250003767949445667308686 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r992 col / rDen col % 65536))) + (1143940252017250161364211 * (r23 col / rDen col % 65536) + 1254088401759455425437478 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1002 col / rDen col % 65536))) + (1213917305129436811620228 * (r33 col / rDen col % 65536) + 1201669396111774319417110 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1012 col / rDen col % 65536))) + (1189446636518111835181336 * (r43 col / rDen col % 65536) + 1196289104875104472734478 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1022 col / rDen col % 65536))) + (1125948051871261268090876 * (r53 col / rDen col % 65536) + 1087676179056228584283876 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1032 col / rDen col % 65536))) + (1255259517539292738288302 * (r63 col / rDen col % 65536) + 1287709916969453611080448 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1042 col / rDen col % 65536))) + (1301740166919591688467008 * (r73 col / rDen col % 65536) + 1096936542442210383387584 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1052 col / rDen col % 65536))) + (1254983029754833198253462 * (r83 col / rDen col % 65536) + 1141449209273860367325546 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1062 col / rDen col % 65536))) + (1201710023101220567010672 * (r93 col / rDen col % 65536) + 1527226932185561392525990 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1072 col / rDen col % 65536))) + (1010132637297123952977376 * (r103 col / rDen col % 65536) + 1089965278148329447690144 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1082 col / rDen col % 65536))) + (1129938267854100751854952 * (r113 col / rDen col % 65536) + 1027619100964360278125395 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1092 col / rDen col % 65536))) + (1218086701993818529605330 * (r123 col / rDen col % 65536) + 1250624718257285698047311 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1102 col / rDen col % 65536))) + (1220954543159034449742308 * (r133 col / rDen col % 65536) + 1253937263161557100110828 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1112 col / rDen col % 65536))) + (1266448080118990063498784 * (r143 col / rDen col % 65536) + 1274999287982477342393260 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1122 col / rDen col % 65536))) + (1203415647194138898089294 * (r153 col / rDen col % 65536) + 1244163827106114915222247 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1132 col / rDen col % 65536))) + (1214206868689811321088867 * (r163 col / rDen col % 65536) + 1240521106428724318173796 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1142 col / rDen col % 65536))) + (1223101509361889453819912 * (r173 col / rDen col % 65536) + 1168461148734936131771316 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1152 col / rDen col % 65536))) + (1231795186029966421056176 * (r183 col / rDen col % 65536) + 1181627343976501873454441 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1162 col / rDen col % 65536))) + (1198378065899000141219456 * (r193 col / rDen col % 65536) + 1210909665370258520366216 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1172 col / rDen col % 65536))) + (1489278551269546861599526 * (r203 col / rDen col % 65536) + 832566570158170992643654 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1182 col / rDen col % 65536))) + (1213161770944637751698702 * (r213 col / rDen col % 65536) + 1198590579738849091982245 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1192 col / rDen col % 65536))) + (1347010172485830230202906 * (r223 col / rDen col % 65536) + 1204402666986684113114156 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1202 col / rDen col % 65536))) + (1141100483932209148447512 * (r233 col / rDen col % 65536) + 1197425582525507919976478 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1212 col / rDen col % 65536))) + (1198195763909189558643859 * (r243 col / rDen col % 65536) + 1154402084120300460001489 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1222 col / rDen col % 65536))) + (1138426271861060770655908 * (r253 col / rDen col % 65536) + 1078979418029291748346984 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1232 col / rDen col % 65536))) + (1310792879281591683959126 * (r263 col / rDen col % 65536) + 1321558139322125677643731 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1242 col / rDen col % 65536))) + (1267420012909270432408354 * (r273 col / rDen col % 65536) + 1191041390847245842193045 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1252 col / rDen col % 65536))) + (1034148707594844776207779 * (r283 col / rDen col % 65536) + 1107436249817027541237667 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1262 col / rDen col % 65536))) + (1103992919523368786458878 * (r293 col / rDen col % 65536) + 759631940438488661098292 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1272 col / rDen col % 65536))) + (1216355422004473586829136 * (r303 col / rDen col % 65536) + 1222949543139952867681816 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1282 col / rDen col % 65536))) + (1147354009210860674862728 * (r313 col / rDen col % 65536) + 1114282551596377397393468 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1292 col / rDen col % 65536))) + (884814282052858951990249 * (r323 col / rDen col % 65536) + 1189154007760797401119906 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1302 col / rDen col % 65536))) + (1221546450472576909281976 * (r333 col / rDen col % 65536) + 1184731963645671887392876 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1312 col / rDen col % 65536))) + (1139146251353637112919936 * (r343 col / rDen col % 65536) + 1116991582786726104949088 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1322 col / rDen col % 65536))) + (1007887447251692871918176 * (r353 col / rDen col % 65536) + 1165548757277444234990406 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1332 col / rDen col % 65536))) + (1414803898434152166906144 * (r363 col / rDen col % 65536) + 1169090813715545512631964 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1342 col / rDen col % 65536))) + (1149401674359934899608765 * (r373 col / rDen col % 65536) + 1165746823862764603304331 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1352 col / rDen col % 65536))) + (1190009063432889480128201 * (r383 col / rDen col % 65536) + 1220830931372113450484351 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1362 col / rDen col % 65536))) + (1229365938017619571143888 * (r393 col / rDen col % 65536) + 1195916324169323571116502 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1372 col / rDen col % 65536))) + (1316955504017367123678292 * (r403 col / rDen col % 65536) + 1112619830564216446364101 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1382 col / rDen col % 65536))) + (1018857705822362497403248 * (r413 col / rDen col % 65536) + 1260533927103992365485220 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1392 col / rDen col % 65536))) + (1217246586053540886386334 * (r423 col / rDen col % 65536) + 1199963837951329738033791 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1402 col / rDen col % 65536))) + (1216513585188765952262200 * (r433 col / rDen col % 65536) + 1200989174006959637123664 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1412 col / rDen col % 65536))) + (1209553530600209381549894 * (r443 col / rDen col % 65536) + 1164661195691660466672358 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1422 col / rDen col % 65536))) + (1037657631319429663434121 * (r453 col / rDen col % 65536) + 1154403702797707263729811 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1432 col / rDen col % 65536))) + (1513657990245107630018176 * (r463 col / rDen col % 65536) + 850263442868338987234176 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1442 col / rDen col % 65536))) + (1197103907780873495907900 * (r473 col / rDen col % 65536) + 1217014897019379335845600 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1452 col / rDen col % 65536))) + (1221867712103064777399583 * (r483 col / rDen col % 65536) + 1144199363258127380851762 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 175437514110539290729159430 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_352 (col : Nat) : specialized352 col = jrNat 352 col := by
  rfl

def alphaSpecial352 (b : Nat) : Nat :=
  sumNat (fun j => (specialized352 (20*b+j) - if 352 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_352 (b : Nat) : alphaPart 352 b = alphaSpecial352 b := by
  unfold alphaPart alphaSpecial352
  simp only [specialized_correct_352]

theorem alpha_part_352_0 : alphaPart 352 0 = 7246252044481602231014853 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_1 : alphaPart 352 1 = 8769376637562614581905428 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_2 : alphaPart 352 2 = 6983725605041320282641561 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_3 : alphaPart 352 3 = 6066433380577483063617026 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_4 : alphaPart 352 4 = 7132182880230471248041837 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_5 : alphaPart 352 5 = 6322879315955755574105263 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_6 : alphaPart 352 6 = 5919149019652638966604071 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_7 : alphaPart 352 7 = 5297075842711579396130388 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_8 : alphaPart 352 8 = 7861084790059914581160103 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_9 : alphaPart 352 9 = 4482722375479196432451180 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_10 : alphaPart 352 10 = 6962176868769822791821652 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_11 : alphaPart 352 11 = 6610478800591727384441562 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_12 : alphaPart 352 12 = 5449466456782142130753307 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_13 : alphaPart 352 13 = 6640978000352174197443087 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_14 : alphaPart 352 14 = 6916649302910172125225073 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_15 : alphaPart 352 15 = 5756969828029813768017145 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_16 : alphaPart 352 16 = 7379387652772862555384679 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_17 : alphaPart 352 17 = 8016305516040974757928126 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_18 : alphaPart 352 18 = 7612163748381577726300836 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_19 : alphaPart 352 19 = 8795735892819026515024688 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_20 : alphaPart 352 20 = 8582873443723803881671656 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_21 : alphaPart 352 21 = 5231218573849840845059600 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_22 : alphaPart 352 22 = 6243541286390934643004475 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_23 : alphaPart 352 23 = 5648782262748819176486807 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_24 : alphaPart 352 24 = 6147387612286991580577681 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_25 : alphaPart 352 25 = 6061915531366431055603664 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_26 : alphaPart 352 26 = 6020455737785185836093894 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_27 : alphaPart 352 27 = 5145104301557158519631586 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_28 : alphaPart 352 28 = 6779816003398304150308956 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_29 : alphaPart 352 29 = 4908571624428382188643443 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_30 : alphaPart 352 30 = 8093208568706432986253001 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_31 : alphaPart 352 31 = 7410025127630232022157822 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_32 : alphaPart 352 32 = 6835521479979366463946363 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_33 : alphaPart 352 33 = 5506135998476757923964752 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_34 : alphaPart 352 34 = 7480431706344503236821296 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_35 : alphaPart 352 35 = 5565711817473813182895368 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_36 : alphaPart 352 36 = 5459021709130753382175414 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_37 : alphaPart 352 37 = 6538814241797230949525088 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_38 : alphaPart 352 38 = 6829081150968532433243050 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_39 : alphaPart 352 39 = 6413270453170752342129822 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_40 : alphaPart 352 40 = 5547509583144541235852220 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_41 : alphaPart 352 41 = 7096676483015041956402828 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_42 : alphaPart 352 42 = 4571174395300754420393046 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_43 : alphaPart 352 43 = 5655813631269871200365534 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_44 : alphaPart 352 44 = 5166568224106591886161007 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_45 : alphaPart 352 45 = 6978663626341910542337207 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_46 : alphaPart 352 46 = 6603160754821905614474356 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_47 : alphaPart 352 47 = 5761037727702191837307467 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_48 : alphaPart 352 48 = 6301316714963387284982350 := by
  rw [alpha_special_eq_352]
  decide +kernel
theorem alpha_part_352_49 : alphaPart 352 49 = 8535882854080088469541030 := by
  rw [alpha_special_eq_352]
  decide +kernel

def alphaValues352 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7246252044481602231014853 else (if b < 2 then 8769376637562614581905428 else 6983725605041320282641561)) else (if b < 4 then 6066433380577483063617026 else (if b < 5 then 7132182880230471248041837 else 6322879315955755574105263))) else (if b < 9 then (if b < 7 then 5919149019652638966604071 else (if b < 8 then 5297075842711579396130388 else 7861084790059914581160103)) else (if b < 10 then 4482722375479196432451180 else (if b < 11 then 6962176868769822791821652 else 6610478800591727384441562)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5449466456782142130753307 else (if b < 14 then 6640978000352174197443087 else 6916649302910172125225073)) else (if b < 16 then 5756969828029813768017145 else (if b < 17 then 7379387652772862555384679 else 8016305516040974757928126))) else (if b < 21 then (if b < 19 then 7612163748381577726300836 else (if b < 20 then 8795735892819026515024688 else 8582873443723803881671656)) else (if b < 23 then (if b < 22 then 5231218573849840845059600 else 6243541286390934643004475) else (if b < 24 then 5648782262748819176486807 else 6147387612286991580577681))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6061915531366431055603664 else (if b < 27 then 6020455737785185836093894 else 5145104301557158519631586)) else (if b < 29 then 6779816003398304150308956 else (if b < 30 then 4908571624428382188643443 else 8093208568706432986253001))) else (if b < 34 then (if b < 32 then 7410025127630232022157822 else (if b < 33 then 6835521479979366463946363 else 5506135998476757923964752)) else (if b < 35 then 7480431706344503236821296 else (if b < 36 then 5565711817473813182895368 else 5459021709130753382175414)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6538814241797230949525088 else (if b < 39 then 6829081150968532433243050 else 6413270453170752342129822)) else (if b < 41 then 5547509583144541235852220 else (if b < 42 then 7096676483015041956402828 else 4571174395300754420393046))) else (if b < 46 then (if b < 44 then 5655813631269871200365534 else (if b < 45 then 5166568224106591886161007 else 6978663626341910542337207)) else (if b < 48 then (if b < 47 then 6603160754821905614474356 else 5761037727702191837307467) else (if b < 49 then 6301316714963387284982350 else 8535882854080088469541030))))))

theorem alpha_row_352 : alphaRow 352 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 352 380000000000000000000000000 alphaValues352
  · intro b
    fin_cases b
    · exact alpha_part_352_0
    · exact alpha_part_352_1
    · exact alpha_part_352_2
    · exact alpha_part_352_3
    · exact alpha_part_352_4
    · exact alpha_part_352_5
    · exact alpha_part_352_6
    · exact alpha_part_352_7
    · exact alpha_part_352_8
    · exact alpha_part_352_9
    · exact alpha_part_352_10
    · exact alpha_part_352_11
    · exact alpha_part_352_12
    · exact alpha_part_352_13
    · exact alpha_part_352_14
    · exact alpha_part_352_15
    · exact alpha_part_352_16
    · exact alpha_part_352_17
    · exact alpha_part_352_18
    · exact alpha_part_352_19
    · exact alpha_part_352_20
    · exact alpha_part_352_21
    · exact alpha_part_352_22
    · exact alpha_part_352_23
    · exact alpha_part_352_24
    · exact alpha_part_352_25
    · exact alpha_part_352_26
    · exact alpha_part_352_27
    · exact alpha_part_352_28
    · exact alpha_part_352_29
    · exact alpha_part_352_30
    · exact alpha_part_352_31
    · exact alpha_part_352_32
    · exact alpha_part_352_33
    · exact alpha_part_352_34
    · exact alpha_part_352_35
    · exact alpha_part_352_36
    · exact alpha_part_352_37
    · exact alpha_part_352_38
    · exact alpha_part_352_39
    · exact alpha_part_352_40
    · exact alpha_part_352_41
    · exact alpha_part_352_42
    · exact alpha_part_352_43
    · exact alpha_part_352_44
    · exact alpha_part_352_45
    · exact alpha_part_352_46
    · exact alpha_part_352_47
    · exact alpha_part_352_48
    · exact alpha_part_352_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
