module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized51 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r495 col / rDen col % 65536) + 1232578693750907851087774 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r505 col / rDen col % 65536) + 1326113715475382978988416 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r515 col / rDen col % 65536) + 1173350369921288811806696 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r525 col / rDen col % 65536) + 1261315208175013630045828 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r535 col / rDen col % 65536) + 1222458368995825658024576 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r545 col / rDen col % 65536) + 1137560296000557839487451 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r555 col / rDen col % 65536) + 1141271449266086371596017 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r565 col / rDen col % 65536) + 1290851700615160691509984 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r575 col / rDen col % 65536) + 1148368163152675105880338 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r585 col / rDen col % 65536) + 1202481865359597121236864 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r595 col / rDen col % 65536) + 1269707039834545513380376 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r605 col / rDen col % 65536) + 1256916748401051930096664 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r615 col / rDen col % 65536) + 1195381217030349541042594 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r625 col / rDen col % 65536) + 1183710938479699864178532 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r635 col / rDen col % 65536) + 1208856621911318814773392 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r645 col / rDen col % 65536) + 1219151388404408444693936 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r655 col / rDen col % 65536) + 1199112257951937971558136 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r665 col / rDen col % 65536) + 1237463014210234615985920 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r675 col / rDen col % 65536) + 1272399709775640197126176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r685 col / rDen col % 65536) + 1208178736338077578181440 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r695 col / rDen col % 65536) + 904982622641831436662101 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r705 col / rDen col % 65536) + 1224029220576103969428396 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r715 col / rDen col % 65536) + 1452036104030739024355335 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r725 col / rDen col % 65536) + 1195807690839427857382056 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r735 col / rDen col % 65536) + 1201871745084982857004464 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r745 col / rDen col % 65536) + 1157461471652317584989188 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r755 col / rDen col % 65536) + 1124160573510276592428256 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r765 col / rDen col % 65536) + 1197908897244981413596276 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r775 col / rDen col % 65536) + 1228621917292545290928907 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r785 col / rDen col % 65536) + 1275957827467663442830014 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r795 col / rDen col % 65536) + 1205656779274838907993354 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r805 col / rDen col % 65536) + 1158968079435518645380328 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r815 col / rDen col % 65536) + 1505901203245988375933166 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r825 col / rDen col % 65536) + 1253469940459463019659972 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r835 col / rDen col % 65536) + 1204081734061320044494916 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r845 col / rDen col % 65536) + 1146684605238640511103776 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r855 col / rDen col % 65536) + 1096909304789202982172624 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r865 col / rDen col % 65536) + 1054611917700731468005601 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r875 col / rDen col % 65536) + 1255138290853437113171205 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r885 col / rDen col % 65536) + 1263562664345698671896448 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r895 col / rDen col % 65536) + 1277426158364989782258500 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r905 col / rDen col % 65536) + 1152273677195185256370256 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r915 col / rDen col % 65536) + 1231068601708717790196244 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r925 col / rDen col % 65536) + 1191653312724808502924116 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r935 col / rDen col % 65536) + 1208644092566636465458663 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r945 col / rDen col % 65536) + 1009097636276743161209884 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r955 col / rDen col % 65536) + 907233559760060863720156 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r965 col / rDen col % 65536) + 1302029410525798470812349 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r975 col / rDen col % 65536) + 1232720528298675182524601 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176537325800532109844751475 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_51 (col : Nat) : specialized51 col = jrNat 51 col := by
  rfl

def alphaSpecial51 (b : Nat) : Nat :=
  sumNat (fun j => (specialized51 (20*b+j) - if 51 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_51 (b : Nat) : alphaPart 51 b = alphaSpecial51 b := by
  unfold alphaPart alphaSpecial51
  simp only [specialized_correct_51]

theorem alpha_part_51_0 : alphaPart 51 0 = 7530226331184245404241378 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_1 : alphaPart 51 1 = 5525950878142105490197239 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_2 : alphaPart 51 2 = 5381733894591272119644501 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_3 : alphaPart 51 3 = 7278511794032531583979421 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_4 : alphaPart 51 4 = 6731116625185736853692930 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_5 : alphaPart 51 5 = 4954187472864642229626465 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_6 : alphaPart 51 6 = 4057330920731866907941229 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_7 : alphaPart 51 7 = 5402780044811438376927739 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_8 : alphaPart 51 8 = 5246233337683251697790504 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_9 : alphaPart 51 9 = 6725072069638668114232264 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_10 : alphaPart 51 10 = 5729880862411058453893428 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_11 : alphaPart 51 11 = 5730276206158025464504559 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_12 : alphaPart 51 12 = 5309855947283684144877105 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_13 : alphaPart 51 13 = 5830145155065935479473516 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_14 : alphaPart 51 14 = 4370162080703079106870704 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_15 : alphaPart 51 15 = 5530189716350546809083843 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_16 : alphaPart 51 16 = 5528923775757000647918331 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_17 : alphaPart 51 17 = 5665384847380212844902636 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_18 : alphaPart 51 18 = 5371098785573454691822878 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_19 : alphaPart 51 19 = 5030430835545533932039689 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_20 : alphaPart 51 20 = 6756272595430853650514286 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_21 : alphaPart 51 21 = 4264211613553947455907826 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_22 : alphaPart 51 22 = 5582860908650291971565055 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_23 : alphaPart 51 23 = 7166539384244653449973239 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_24 : alphaPart 51 24 = 6341679679028997055534260 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_25 : alphaPart 51 25 = 7072901920077631049447618 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_26 : alphaPart 51 26 = 5112200586864268885364861 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_27 : alphaPart 51 27 = 5663989756580229239720732 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_28 : alphaPart 51 28 = 6833772687810871628501955 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_29 : alphaPart 51 29 = 6570507742229587037331522 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_30 : alphaPart 51 30 = 6467446105400237861068836 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_31 : alphaPart 51 31 = 5502312953238265729042567 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_32 : alphaPart 51 32 = 5832355603669080345782047 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_33 : alphaPart 51 33 = 5229827035298865787051013 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_34 : alphaPart 51 34 = 4026048431710081394284887 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_35 : alphaPart 51 35 = 3729748558242683042154828 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_36 : alphaPart 51 36 = 3959185632615216625121625 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_37 : alphaPart 51 37 = 6045798441449708354862846 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_38 : alphaPart 51 38 = 5444401259058858666653760 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_39 : alphaPart 51 39 = 6289771112989378513142281 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_40 : alphaPart 51 40 = 4823151494373921112654294 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_41 : alphaPart 51 41 = 4960489488563458691103188 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_42 : alphaPart 51 42 = 6249823608761568046259877 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_43 : alphaPart 51 43 = 5555849194204650904754541 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_44 : alphaPart 51 44 = 4340434413124737004284635 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_45 : alphaPart 51 45 = 6029994154938899996579075 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_46 : alphaPart 51 46 = 5308509235984585693244043 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_47 : alphaPart 51 47 = 5075330014339394230604586 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_48 : alphaPart 51 48 = 5878172274062703717866834 := by
  rw [alpha_special_eq_51]
  decide +kernel
theorem alpha_part_51_49 : alphaPart 51 49 = 4683484959100894219741438 := by
  rw [alpha_special_eq_51]
  decide +kernel

def alphaValues51 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7530226331184245404241378 else (if b < 2 then 5525950878142105490197239 else 5381733894591272119644501)) else (if b < 4 then 7278511794032531583979421 else (if b < 5 then 6731116625185736853692930 else 4954187472864642229626465))) else (if b < 9 then (if b < 7 then 4057330920731866907941229 else (if b < 8 then 5402780044811438376927739 else 5246233337683251697790504)) else (if b < 10 then 6725072069638668114232264 else (if b < 11 then 5729880862411058453893428 else 5730276206158025464504559)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5309855947283684144877105 else (if b < 14 then 5830145155065935479473516 else 4370162080703079106870704)) else (if b < 16 then 5530189716350546809083843 else (if b < 17 then 5528923775757000647918331 else 5665384847380212844902636))) else (if b < 21 then (if b < 19 then 5371098785573454691822878 else (if b < 20 then 5030430835545533932039689 else 6756272595430853650514286)) else (if b < 23 then (if b < 22 then 4264211613553947455907826 else 5582860908650291971565055) else (if b < 24 then 7166539384244653449973239 else 6341679679028997055534260))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7072901920077631049447618 else (if b < 27 then 5112200586864268885364861 else 5663989756580229239720732)) else (if b < 29 then 6833772687810871628501955 else (if b < 30 then 6570507742229587037331522 else 6467446105400237861068836))) else (if b < 34 then (if b < 32 then 5502312953238265729042567 else (if b < 33 then 5832355603669080345782047 else 5229827035298865787051013)) else (if b < 35 then 4026048431710081394284887 else (if b < 36 then 3729748558242683042154828 else 3959185632615216625121625)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6045798441449708354862846 else (if b < 39 then 5444401259058858666653760 else 6289771112989378513142281)) else (if b < 41 then 4823151494373921112654294 else (if b < 42 then 4960489488563458691103188 else 6249823608761568046259877))) else (if b < 46 then (if b < 44 then 5555849194204650904754541 else (if b < 45 then 4340434413124737004284635 else 6029994154938899996579075)) else (if b < 48 then (if b < 47 then 5308509235984585693244043 else 5075330014339394230604586) else (if b < 49 then 5878172274062703717866834 else 4683484959100894219741438))))))

theorem alpha_row_51 : alphaRow 51 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 51 380000000000000000000000000 alphaValues51
  · intro b
    fin_cases b
    · exact alpha_part_51_0
    · exact alpha_part_51_1
    · exact alpha_part_51_2
    · exact alpha_part_51_3
    · exact alpha_part_51_4
    · exact alpha_part_51_5
    · exact alpha_part_51_6
    · exact alpha_part_51_7
    · exact alpha_part_51_8
    · exact alpha_part_51_9
    · exact alpha_part_51_10
    · exact alpha_part_51_11
    · exact alpha_part_51_12
    · exact alpha_part_51_13
    · exact alpha_part_51_14
    · exact alpha_part_51_15
    · exact alpha_part_51_16
    · exact alpha_part_51_17
    · exact alpha_part_51_18
    · exact alpha_part_51_19
    · exact alpha_part_51_20
    · exact alpha_part_51_21
    · exact alpha_part_51_22
    · exact alpha_part_51_23
    · exact alpha_part_51_24
    · exact alpha_part_51_25
    · exact alpha_part_51_26
    · exact alpha_part_51_27
    · exact alpha_part_51_28
    · exact alpha_part_51_29
    · exact alpha_part_51_30
    · exact alpha_part_51_31
    · exact alpha_part_51_32
    · exact alpha_part_51_33
    · exact alpha_part_51_34
    · exact alpha_part_51_35
    · exact alpha_part_51_36
    · exact alpha_part_51_37
    · exact alpha_part_51_38
    · exact alpha_part_51_39
    · exact alpha_part_51_40
    · exact alpha_part_51_41
    · exact alpha_part_51_42
    · exact alpha_part_51_43
    · exact alpha_part_51_44
    · exact alpha_part_51_45
    · exact alpha_part_51_46
    · exact alpha_part_51_47
    · exact alpha_part_51_48
    · exact alpha_part_51_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
