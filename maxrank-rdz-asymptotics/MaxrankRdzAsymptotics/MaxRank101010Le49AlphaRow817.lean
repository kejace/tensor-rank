module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized817 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1297560019348962702155704 * (r8 col / rDen col % 65536) + 1191452985698003835112552 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r987 col / rDen col % 65536))) + (1220062219882659950684822 * (r18 col / rDen col % 65536) + 1166671138574873627183926 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r997 col / rDen col % 65536))) + (1195909753582948299478111 * (r28 col / rDen col % 65536) + 1352113628877421964521496 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1007 col / rDen col % 65536))) + (1203673978923574771880412 * (r38 col / rDen col % 65536) + 1214427292142277677194712 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1017 col / rDen col % 65536))) + (1332081942474181996088652 * (r48 col / rDen col % 65536) + 1142625731597495178726892 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1027 col / rDen col % 65536))) + (1264409477683584309713812 * (r58 col / rDen col % 65536) + 1147056173970328036271272 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1037 col / rDen col % 65536))) + (1237736202123097582220976 * (r68 col / rDen col % 65536) + 1410125512336663055629301 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1047 col / rDen col % 65536))) + (1037328303058002928751356 * (r78 col / rDen col % 65536) + 1297168346148540100417606 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1057 col / rDen col % 65536))) + (1175168316239472795773631 * (r88 col / rDen col % 65536) + 1197185924745286842253101 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1067 col / rDen col % 65536))) + (1221711442571997967690579 * (r98 col / rDen col % 65536) + 1212424099235134925178705 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1077 col / rDen col % 65536))) + (1200026435072742398241922 * (r108 col / rDen col % 65536) + 1214871046818995067563380 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1087 col / rDen col % 65536))) + (1094761697042249810697638 * (r118 col / rDen col % 65536) + 1263652275468635903210774 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1097 col / rDen col % 65536))) + (1264721584490054278262140 * (r128 col / rDen col % 65536) + 1128256179387536938402696 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1107 col / rDen col % 65536))) + (1203740200840134466934036 * (r138 col / rDen col % 65536) + 1229058580348139653118560 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1117 col / rDen col % 65536))) + (1482780037413279261371707 * (r148 col / rDen col % 65536) + 1278520258548202409593753 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1127 col / rDen col % 65536))) + (1197741467384631016169587 * (r158 col / rDen col % 65536) + 1171974175322345111801006 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1137 col / rDen col % 65536))) + (1277962648982555905918944 * (r168 col / rDen col % 65536) + 1280814333271350822447584 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1147 col / rDen col % 65536))) + (1215473091372517860576793 * (r178 col / rDen col % 65536) + 1239514497534434308117195 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1157 col / rDen col % 65536))) + (1189384892998244290161886 * (r188 col / rDen col % 65536) + 1050827097344930995070380 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1167 col / rDen col % 65536))) + (1251928453130997406843368 * (r198 col / rDen col % 65536) + 1168036619905867777730448 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1177 col / rDen col % 65536))) + (1217788628340871997164020 * (r208 col / rDen col % 65536) + 1193541494764598344940940 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1187 col / rDen col % 65536))) + (1488480112695750430216692 * (r218 col / rDen col % 65536) + 1244546885877459667011636 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1197 col / rDen col % 65536))) + (1223220924511079460111496 * (r228 col / rDen col % 65536) + 1200665257090287003125752 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1207 col / rDen col % 65536))) + (1375794315460511726335996 * (r238 col / rDen col % 65536) + 1099511227256518484204062 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1217 col / rDen col % 65536))) + (1401129301075322958575725 * (r248 col / rDen col % 65536) + 1117402425774929797413370 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1227 col / rDen col % 65536))) + (1244266543058099127113615 * (r258 col / rDen col % 65536) + 1218961740657716526779631 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1237 col / rDen col % 65536))) + (1287349706555656839643648 * (r268 col / rDen col % 65536) + 1205495852366347336938496 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1247 col / rDen col % 65536))) + (1148625548606292722395123 * (r278 col / rDen col % 65536) + 974674162357406196883660 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1257 col / rDen col % 65536))) + (1213584677261365535832963 * (r288 col / rDen col % 65536) + 1199452887209206865890833 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1267 col / rDen col % 65536))) + (1234489182830683459589616 * (r298 col / rDen col % 65536) + 1182409226393701047406452 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1277 col / rDen col % 65536))) + (1226705705865163620206886 * (r308 col / rDen col % 65536) + 1216103910281469783498518 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1287 col / rDen col % 65536))) + (1201891617782217280405084 * (r318 col / rDen col % 65536) + 1213624390673961628552354 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1297 col / rDen col % 65536))) + (1263583294196365950961151 * (r328 col / rDen col % 65536) + 1181498085367480648524176 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1307 col / rDen col % 65536))) + (1192629232728837288515526 * (r338 col / rDen col % 65536) + 1243952979091477952823670 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1317 col / rDen col % 65536))) + (1205624951738329020604188 * (r348 col / rDen col % 65536) + 1214400795112563881980417 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1327 col / rDen col % 65536))) + (1264327137837912003077184 * (r358 col / rDen col % 65536) + 1024844969274273130424864 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1337 col / rDen col % 65536))) + (1403391750978569457283404 * (r368 col / rDen col % 65536) + 1272360680792468699725874 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1347 col / rDen col % 65536))) + (1191218070547751558184184 * (r378 col / rDen col % 65536) + 1093860026260934844161317 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1357 col / rDen col % 65536))) + (1276878184065956790782451 * (r388 col / rDen col % 65536) + 1288937786514930278647726 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1367 col / rDen col % 65536))) + (1135636395175409068682113 * (r398 col / rDen col % 65536) + 1109334887875855786095085 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1377 col / rDen col % 65536))) + (1218758354232383274929756 * (r408 col / rDen col % 65536) + 1128263650942183935162256 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1387 col / rDen col % 65536))) + (1165452081760989326834626 * (r418 col / rDen col % 65536) + 1167730372315329864844751 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1397 col / rDen col % 65536))) + (1479529895847683195906652 * (r428 col / rDen col % 65536) + 1286444607515660724933196 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1407 col / rDen col % 65536))) + (1235002746873811751176551 * (r438 col / rDen col % 65536) + 1139340984349517624007576 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1417 col / rDen col % 65536))) + (1308016912204607191302307 * (r448 col / rDen col % 65536) + 1135766059296718584626527 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1427 col / rDen col % 65536))) + (1105619143721628758403906 * (r458 col / rDen col % 65536) + 1183050706128322927039121 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1437 col / rDen col % 65536))) + (1303233040057008466796297 * (r468 col / rDen col % 65536) + 1186619407509573687998600 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1447 col / rDen col % 65536))) + (1178719977416726818325682 * (r478 col / rDen col % 65536) + 1057712899044379570609970 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1457 col / rDen col % 65536))) + (1193530253111706958947291 * (r488 col / rDen col % 65536) + 1265747241470741964431366 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177920351591412897522342063 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_817 (col : Nat) : specialized817 col = jrNat 817 col := by
  rfl

def alphaSpecial817 (b : Nat) : Nat :=
  sumNat (fun j => (specialized817 (20*b+j) - if 817 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_817 (b : Nat) : alphaPart 817 b = alphaSpecial817 b := by
  unfold alphaPart alphaSpecial817
  simp only [specialized_correct_817]

theorem alpha_part_817_0 : alphaPart 817 0 = 4227466992903131812749719 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_1 : alphaPart 817 1 = 4191143069344086022859899 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_2 : alphaPart 817 2 = 4578742319522864958216471 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_3 : alphaPart 817 3 = 5642861838048295855710029 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_4 : alphaPart 817 4 = 5802166610238458020133319 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_5 : alphaPart 817 5 = 4631465383180727952189848 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_6 : alphaPart 817 6 = 4318331220228740068887813 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_7 : alphaPart 817 7 = 3960446008462996333286379 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_8 : alphaPart 817 8 = 6589582687013787865379589 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_9 : alphaPart 817 9 = 4723802759020624864650971 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_10 : alphaPart 817 10 = 5444782433360019554847000 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_11 : alphaPart 817 11 = 5278724060898966142604432 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_12 : alphaPart 817 12 = 3949154271130574587228063 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_13 : alphaPart 817 13 = 5467364148499176186093603 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_14 : alphaPart 817 14 = 3871971768651859323936582 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_15 : alphaPart 817 15 = 5180701487007642024137709 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_16 : alphaPart 817 16 = 5028421691618765077101194 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_17 : alphaPart 817 17 = 4207227112448460185625275 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_18 : alphaPart 817 18 = 3628687342408204430941766 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_19 : alphaPart 817 19 = 5239842063763149464355193 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_20 : alphaPart 817 20 = 4083567250492632892750792 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_21 : alphaPart 817 21 = 5077610583793064401628090 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_22 : alphaPart 817 22 = 4161168433824238747132011 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_23 : alphaPart 817 23 = 4706995011906183279135071 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_24 : alphaPart 817 24 = 5757467075766699444018439 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_25 : alphaPart 817 25 = 4761992514858752545213071 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_26 : alphaPart 817 26 = 6591711273710012465814697 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_27 : alphaPart 817 27 = 4728578870334976543909022 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_28 : alphaPart 817 28 = 5254064008803606619202176 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_29 : alphaPart 817 29 = 5143240663764290338486912 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_30 : alphaPart 817 30 = 3409653498393270978100279 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_31 : alphaPart 817 31 = 3784603198017865137513115 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_32 : alphaPart 817 32 = 4822574847594831964944830 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_33 : alphaPart 817 33 = 5234954850353401591418672 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_34 : alphaPart 817 34 = 5531074108663601534843758 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_35 : alphaPart 817 35 = 4073666598069296832123157 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_36 : alphaPart 817 36 = 5931469344766105004403761 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_37 : alphaPart 817 37 = 3129284395266709153700367 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_38 : alphaPart 817 38 = 3679036781058871769144926 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_39 : alphaPart 817 39 = 4110836519530115080604025 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_40 : alphaPart 817 40 = 6099790585074056560806308 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_41 : alphaPart 817 41 = 5065015116028825418602330 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_42 : alphaPart 817 42 = 3423732783836562461842099 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_43 : alphaPart 817 43 = 4984124484949927974781809 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_44 : alphaPart 817 44 = 3329481280220822144945860 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_45 : alphaPart 817 45 = 4411690252298898951166074 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_46 : alphaPart 817 46 = 4149503478943078771739588 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_47 : alphaPart 817 47 = 4023412711883849131491946 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_48 : alphaPart 817 48 = 3186694599522215626156803 := by
  rw [alpha_special_eq_817]
  decide +kernel
theorem alpha_part_817_49 : alphaPart 817 49 = 4160343381750002465841771 := by
  rw [alpha_special_eq_817]
  decide +kernel

def alphaValues817 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4227466992903131812749719 else (if b < 2 then 4191143069344086022859899 else 4578742319522864958216471)) else (if b < 4 then 5642861838048295855710029 else (if b < 5 then 5802166610238458020133319 else 4631465383180727952189848))) else (if b < 9 then (if b < 7 then 4318331220228740068887813 else (if b < 8 then 3960446008462996333286379 else 6589582687013787865379589)) else (if b < 10 then 4723802759020624864650971 else (if b < 11 then 5444782433360019554847000 else 5278724060898966142604432)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3949154271130574587228063 else (if b < 14 then 5467364148499176186093603 else 3871971768651859323936582)) else (if b < 16 then 5180701487007642024137709 else (if b < 17 then 5028421691618765077101194 else 4207227112448460185625275))) else (if b < 21 then (if b < 19 then 3628687342408204430941766 else (if b < 20 then 5239842063763149464355193 else 4083567250492632892750792)) else (if b < 23 then (if b < 22 then 5077610583793064401628090 else 4161168433824238747132011) else (if b < 24 then 4706995011906183279135071 else 5757467075766699444018439))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4761992514858752545213071 else (if b < 27 then 6591711273710012465814697 else 4728578870334976543909022)) else (if b < 29 then 5254064008803606619202176 else (if b < 30 then 5143240663764290338486912 else 3409653498393270978100279))) else (if b < 34 then (if b < 32 then 3784603198017865137513115 else (if b < 33 then 4822574847594831964944830 else 5234954850353401591418672)) else (if b < 35 then 5531074108663601534843758 else (if b < 36 then 4073666598069296832123157 else 5931469344766105004403761)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3129284395266709153700367 else (if b < 39 then 3679036781058871769144926 else 4110836519530115080604025)) else (if b < 41 then 6099790585074056560806308 else (if b < 42 then 5065015116028825418602330 else 3423732783836562461842099))) else (if b < 46 then (if b < 44 then 4984124484949927974781809 else (if b < 45 then 3329481280220822144945860 else 4411690252298898951166074)) else (if b < 48 then (if b < 47 then 4149503478943078771739588 else 4023412711883849131491946) else (if b < 49 then 3186694599522215626156803 else 4160343381750002465841771))))))

theorem alpha_row_817 : alphaRow 817 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 817 380000000000000000000000000 alphaValues817
  · intro b
    fin_cases b
    · exact alpha_part_817_0
    · exact alpha_part_817_1
    · exact alpha_part_817_2
    · exact alpha_part_817_3
    · exact alpha_part_817_4
    · exact alpha_part_817_5
    · exact alpha_part_817_6
    · exact alpha_part_817_7
    · exact alpha_part_817_8
    · exact alpha_part_817_9
    · exact alpha_part_817_10
    · exact alpha_part_817_11
    · exact alpha_part_817_12
    · exact alpha_part_817_13
    · exact alpha_part_817_14
    · exact alpha_part_817_15
    · exact alpha_part_817_16
    · exact alpha_part_817_17
    · exact alpha_part_817_18
    · exact alpha_part_817_19
    · exact alpha_part_817_20
    · exact alpha_part_817_21
    · exact alpha_part_817_22
    · exact alpha_part_817_23
    · exact alpha_part_817_24
    · exact alpha_part_817_25
    · exact alpha_part_817_26
    · exact alpha_part_817_27
    · exact alpha_part_817_28
    · exact alpha_part_817_29
    · exact alpha_part_817_30
    · exact alpha_part_817_31
    · exact alpha_part_817_32
    · exact alpha_part_817_33
    · exact alpha_part_817_34
    · exact alpha_part_817_35
    · exact alpha_part_817_36
    · exact alpha_part_817_37
    · exact alpha_part_817_38
    · exact alpha_part_817_39
    · exact alpha_part_817_40
    · exact alpha_part_817_41
    · exact alpha_part_817_42
    · exact alpha_part_817_43
    · exact alpha_part_817_44
    · exact alpha_part_817_45
    · exact alpha_part_817_46
    · exact alpha_part_817_47
    · exact alpha_part_817_48
    · exact alpha_part_817_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
