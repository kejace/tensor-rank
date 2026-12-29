module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized855 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1226125430477090208379966 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r495 col / rDen col % 65536) + 1215386506850903388777982 * (r985 col / rDen col % 65536))) + (1225737964020460257367920 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r505 col / rDen col % 65536) + 1000136932663220019740926 * (r995 col / rDen col % 65536))) + (1095438331877532892515146 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r515 col / rDen col % 65536) + 1016664516401260116284456 * (r1005 col / rDen col % 65536))) + (1184992089923351780507980 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r525 col / rDen col % 65536) + 1230795778032214286815028 * (r1015 col / rDen col % 65536))) + (1185252438849104475552716 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r535 col / rDen col % 65536) + 1195067167412893460788756 * (r1025 col / rDen col % 65536))) + (1274363839641130599987476 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r545 col / rDen col % 65536) + 1289668215030031335031326 * (r1035 col / rDen col % 65536))) + (1280602604883666230437422 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r555 col / rDen col % 65536) + 1106133243399481046962251 * (r1045 col / rDen col % 65536))) + (1193359817496315297651258 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r565 col / rDen col % 65536) + 1138863086593561216188670 * (r1055 col / rDen col % 65536))) + (1212748092281046142977723 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r575 col / rDen col % 65536) + 1185301024437953554306221 * (r1065 col / rDen col % 65536))) + (1214495698169632173589744 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r585 col / rDen col % 65536) + 1211671671686601359176560 * (r1075 col / rDen col % 65536))) + (1162262898918781129932076 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r595 col / rDen col % 65536) + 1190203060502408828190576 * (r1085 col / rDen col % 65536))) + (1195672064332400957272576 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r605 col / rDen col % 65536) + 1187378175075116510916112 * (r1095 col / rDen col % 65536))) + (1196293808891492099145146 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r615 col / rDen col % 65536) + 1200678353482693126004516 * (r1105 col / rDen col % 65536))) + (1249103671112617989646784 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r625 col / rDen col % 65536) + 1187372487316428741869392 * (r1115 col / rDen col % 65536))) + (1198283091366953051732800 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r635 col / rDen col % 65536) + 1191522050501506009243192 * (r1125 col / rDen col % 65536))) + (1190071008478617812592812 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r645 col / rDen col % 65536) + 1185125530703190167866716 * (r1135 col / rDen col % 65536))) + (1232349228505687445077986 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r655 col / rDen col % 65536) + 1220260459392113021292687 * (r1145 col / rDen col % 65536))) + (1183328309915973381602824 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r665 col / rDen col % 65536) + 1222796672836093620428230 * (r1155 col / rDen col % 65536))) + (1241773480619842572686176 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r675 col / rDen col % 65536) + 1183257540855590664566176 * (r1165 col / rDen col % 65536))) + (1200429635863010170082016 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r685 col / rDen col % 65536) + 1203162874127834349843072 * (r1175 col / rDen col % 65536))) + (1376464388119723911866826 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r695 col / rDen col % 65536) + 1266146708759044557975501 * (r1185 col / rDen col % 65536))) + (1225684624857021602418320 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r705 col / rDen col % 65536) + 1204329156920953209624486 * (r1195 col / rDen col % 65536))) + (1339264759122017755928678 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r715 col / rDen col % 65536) + 1289207406586894224158794 * (r1205 col / rDen col % 65536))) + (1246922205388607656127968 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r725 col / rDen col % 65536) + 1178629111184286347708440 * (r1215 col / rDen col % 65536))) + (1201404294925163980168811 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r735 col / rDen col % 65536) + 1215568495896343375190398 * (r1225 col / rDen col % 65536))) + (1232702505347501036161012 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r745 col / rDen col % 65536) + 1232001177249470471521996 * (r1235 col / rDen col % 65536))) + (871985697336557203176686 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r755 col / rDen col % 65536) + 1197447822923086849199876 * (r1245 col / rDen col % 65536))) + (1143872587504048988322076 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r765 col / rDen col % 65536) + 1457312338611836010446440 * (r1255 col / rDen col % 65536))) + (1130620832093718313569571 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r775 col / rDen col % 65536) + 1057825263224227812851767 * (r1265 col / rDen col % 65536))) + (1165569861393021129611820 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r785 col / rDen col % 65536) + 1225092787607918768446100 * (r1275 col / rDen col % 65536))) + (1211516477683612429209496 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r795 col / rDen col % 65536) + 1207857044980191755582898 * (r1285 col / rDen col % 65536))) + (1254190960953007907945368 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r805 col / rDen col % 65536) + 1254518089243994388670984 * (r1295 col / rDen col % 65536))) + (1094532507269242836179424 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r815 col / rDen col % 65536) + 1337238518862107828920496 * (r1305 col / rDen col % 65536))) + (1198178763057551411975444 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r825 col / rDen col % 65536) + 1223926452092886083262634 * (r1315 col / rDen col % 65536))) + (1347468562740531178173176 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r835 col / rDen col % 65536) + 1291166442880607700476596 * (r1325 col / rDen col % 65536))) + (1304135889414787968326976 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r845 col / rDen col % 65536) + 750772835400945720951776 * (r1335 col / rDen col % 65536))) + (1256001398383536311766592 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r855 col / rDen col % 65536) + 1271262966167630337325680 * (r1345 col / rDen col % 65536))) + (1123560776271031534304013 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r865 col / rDen col % 65536) + 1265183376104424191162353 * (r1355 col / rDen col % 65536))) + (1116381704556539537718605 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r875 col / rDen col % 65536) + 1080571533799927317420802 * (r1365 col / rDen col % 65536))) + (1214101894195081236971264 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r885 col / rDen col % 65536) + 1139695468220178861314192 * (r1375 col / rDen col % 65536))) + (1343077399757117943222400 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r895 col / rDen col % 65536) + 1403040158520645589982416 * (r1385 col / rDen col % 65536))) + (1341702958049951624658064 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r905 col / rDen col % 65536) + 1117068098824658295237668 * (r1395 col / rDen col % 65536))) + (1228023634528002508471382 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r915 col / rDen col % 65536) + 1201096275231919760623366 * (r1405 col / rDen col % 65536))) + (1276778341777402342943710 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r925 col / rDen col % 65536) + 1101429060288074958495376 * (r1415 col / rDen col % 65536))) + (1209483769310463190516813 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r935 col / rDen col % 65536) + 1209331307415899144673517 * (r1425 col / rDen col % 65536))) + (1522500407428699285160809 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r945 col / rDen col % 65536) + 1269454438206844286512537 * (r1435 col / rDen col % 65536))) + (1201178052371226096628003 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r955 col / rDen col % 65536) + 1282162151867841531888472 * (r1445 col / rDen col % 65536))) + (1086285989922735689095474 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r965 col / rDen col % 65536) + 1336163582044490321488587 * (r1455 col / rDen col % 65536))) + (1231758479766105032713346 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r975 col / rDen col % 65536) + 1192425811565320023870602 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177889783695875777021827719 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_855 (col : Nat) : specialized855 col = jrNat 855 col := by
  rfl

def alphaSpecial855 (b : Nat) : Nat :=
  sumNat (fun j => (specialized855 (20*b+j) - if 855 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_855 (b : Nat) : alphaPart 855 b = alphaSpecial855 b := by
  unfold alphaPart alphaSpecial855
  simp only [specialized_correct_855]

theorem alpha_part_855_0 : alphaPart 855 0 = 4834385754778765153245244 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_1 : alphaPart 855 1 = 6108945217776379490224155 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_2 : alphaPart 855 2 = 4644201544411203800032520 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_3 : alphaPart 855 3 = 5528346526523811284550075 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_4 : alphaPart 855 4 = 6826150181950123745913199 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_5 : alphaPart 855 5 = 5214878334119344114180563 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_6 : alphaPart 855 6 = 7121706218060583146526326 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_7 : alphaPart 855 7 = 5232011867131027979549636 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_8 : alphaPart 855 8 = 6144778140782720719950964 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_9 : alphaPart 855 9 = 4322342645759193621946331 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_10 : alphaPart 855 10 = 5068011889927191700050940 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_11 : alphaPart 855 11 = 7219848707381766269450683 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_12 : alphaPart 855 12 = 7925134816328848064223419 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_13 : alphaPart 855 13 = 6278183822904486767531076 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_14 : alphaPart 855 14 = 5888437498204554621110374 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_15 : alphaPart 855 15 = 4472490253511197990687502 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_16 : alphaPart 855 16 = 5540114300535447318946089 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_17 : alphaPart 855 17 = 5756334511158285198710961 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_18 : alphaPart 855 18 = 5370531973810340094573263 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_19 : alphaPart 855 19 = 6436461505943367527923030 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_20 : alphaPart 855 20 = 5710085073233177547036628 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_21 : alphaPart 855 21 = 4250044408782031583725292 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_22 : alphaPart 855 22 = 6153719958241927034388256 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_23 : alphaPart 855 23 = 4533760899850190344315670 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_24 : alphaPart 855 24 = 6684459560354808555106063 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_25 : alphaPart 855 25 = 5265116348077026034912953 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_26 : alphaPart 855 26 = 4699167127761504465099145 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_27 : alphaPart 855 27 = 5779924809379605779883267 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_28 : alphaPart 855 28 = 5514470079868327185971642 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_29 : alphaPart 855 29 = 5777504576230525682012566 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_30 : alphaPart 855 30 = 6011219756230498447506470 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_31 : alphaPart 855 31 = 5873354490631763612891726 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_32 : alphaPart 855 32 = 5626481045733727553668358 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_33 : alphaPart 855 33 = 6141438056168949426688373 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_34 : alphaPart 855 34 = 4223461284135909433529522 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_35 : alphaPart 855 35 = 4526605254809234301690988 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_36 : alphaPart 855 36 = 5024072250887576409439510 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_37 : alphaPart 855 37 = 5757826178016722454176370 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_38 : alphaPart 855 38 = 5311737413133627067732792 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_39 : alphaPart 855 39 = 4430734587944129402009370 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_40 : alphaPart 855 40 = 5838198410074272824431815 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_41 : alphaPart 855 41 = 4802749745264833699802440 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_42 : alphaPart 855 42 = 6023455005996659517960314 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_43 : alphaPart 855 43 = 4056753772514041256361419 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_44 : alphaPart 855 44 = 7460286778555253861643292 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_45 : alphaPart 855 45 = 5354975724210896253547033 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_46 : alphaPart 855 46 = 4477190793928390424344590 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_47 : alphaPart 855 47 = 5114365152733929281988714 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_48 : alphaPart 855 48 = 6499505077999216845736552 := by
  rw [alpha_special_eq_855]
  decide +kernel
theorem alpha_part_855_49 : alphaPart 855 49 = 4506674616068500570529875 := by
  rw [alpha_special_eq_855]
  decide +kernel

def alphaValues855 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4834385754778765153245244 else (if b < 2 then 6108945217776379490224155 else 4644201544411203800032520)) else (if b < 4 then 5528346526523811284550075 else (if b < 5 then 6826150181950123745913199 else 5214878334119344114180563))) else (if b < 9 then (if b < 7 then 7121706218060583146526326 else (if b < 8 then 5232011867131027979549636 else 6144778140782720719950964)) else (if b < 10 then 4322342645759193621946331 else (if b < 11 then 5068011889927191700050940 else 7219848707381766269450683)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7925134816328848064223419 else (if b < 14 then 6278183822904486767531076 else 5888437498204554621110374)) else (if b < 16 then 4472490253511197990687502 else (if b < 17 then 5540114300535447318946089 else 5756334511158285198710961))) else (if b < 21 then (if b < 19 then 5370531973810340094573263 else (if b < 20 then 6436461505943367527923030 else 5710085073233177547036628)) else (if b < 23 then (if b < 22 then 4250044408782031583725292 else 6153719958241927034388256) else (if b < 24 then 4533760899850190344315670 else 6684459560354808555106063))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5265116348077026034912953 else (if b < 27 then 4699167127761504465099145 else 5779924809379605779883267)) else (if b < 29 then 5514470079868327185971642 else (if b < 30 then 5777504576230525682012566 else 6011219756230498447506470))) else (if b < 34 then (if b < 32 then 5873354490631763612891726 else (if b < 33 then 5626481045733727553668358 else 6141438056168949426688373)) else (if b < 35 then 4223461284135909433529522 else (if b < 36 then 4526605254809234301690988 else 5024072250887576409439510)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5757826178016722454176370 else (if b < 39 then 5311737413133627067732792 else 4430734587944129402009370)) else (if b < 41 then 5838198410074272824431815 else (if b < 42 then 4802749745264833699802440 else 6023455005996659517960314))) else (if b < 46 then (if b < 44 then 4056753772514041256361419 else (if b < 45 then 7460286778555253861643292 else 5354975724210896253547033)) else (if b < 48 then (if b < 47 then 4477190793928390424344590 else 5114365152733929281988714) else (if b < 49 then 6499505077999216845736552 else 4506674616068500570529875))))))

theorem alpha_row_855 : alphaRow 855 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 855 380000000000000000000000000 alphaValues855
  · intro b
    fin_cases b
    · exact alpha_part_855_0
    · exact alpha_part_855_1
    · exact alpha_part_855_2
    · exact alpha_part_855_3
    · exact alpha_part_855_4
    · exact alpha_part_855_5
    · exact alpha_part_855_6
    · exact alpha_part_855_7
    · exact alpha_part_855_8
    · exact alpha_part_855_9
    · exact alpha_part_855_10
    · exact alpha_part_855_11
    · exact alpha_part_855_12
    · exact alpha_part_855_13
    · exact alpha_part_855_14
    · exact alpha_part_855_15
    · exact alpha_part_855_16
    · exact alpha_part_855_17
    · exact alpha_part_855_18
    · exact alpha_part_855_19
    · exact alpha_part_855_20
    · exact alpha_part_855_21
    · exact alpha_part_855_22
    · exact alpha_part_855_23
    · exact alpha_part_855_24
    · exact alpha_part_855_25
    · exact alpha_part_855_26
    · exact alpha_part_855_27
    · exact alpha_part_855_28
    · exact alpha_part_855_29
    · exact alpha_part_855_30
    · exact alpha_part_855_31
    · exact alpha_part_855_32
    · exact alpha_part_855_33
    · exact alpha_part_855_34
    · exact alpha_part_855_35
    · exact alpha_part_855_36
    · exact alpha_part_855_37
    · exact alpha_part_855_38
    · exact alpha_part_855_39
    · exact alpha_part_855_40
    · exact alpha_part_855_41
    · exact alpha_part_855_42
    · exact alpha_part_855_43
    · exact alpha_part_855_44
    · exact alpha_part_855_45
    · exact alpha_part_855_46
    · exact alpha_part_855_47
    · exact alpha_part_855_48
    · exact alpha_part_855_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
