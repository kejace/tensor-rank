module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized810 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175745984802058544476574122 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_810 (col : Nat) : specialized810 col = jrNat 810 col := by
  rfl

def alphaSpecial810 (b : Nat) : Nat :=
  sumNat (fun j => (specialized810 (20*b+j) - if 810 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_810 (b : Nat) : alphaPart 810 b = alphaSpecial810 b := by
  unfold alphaPart alphaSpecial810
  simp only [specialized_correct_810]

theorem alpha_part_810_0 : alphaPart 810 0 = 3925759684844299721955937 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_1 : alphaPart 810 1 = 4469484290161476008925347 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_2 : alphaPart 810 2 = 4584547140682243727343877 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_3 : alphaPart 810 3 = 5750083816946069867747461 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_4 : alphaPart 810 4 = 6346633455334620214436108 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_5 : alphaPart 810 5 = 4001794556216801205419329 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_6 : alphaPart 810 6 = 4801983302578507048816739 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_7 : alphaPart 810 7 = 5484274406292461508386260 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_8 : alphaPart 810 8 = 3650628034766249577866470 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_9 : alphaPart 810 9 = 3504036036670443913021435 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_10 : alphaPart 810 10 = 3939540266581035944048130 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_11 : alphaPart 810 11 = 5305465646450566604779028 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_12 : alphaPart 810 12 = 5440265979036264881845593 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_13 : alphaPart 810 13 = 5406768221804124453447259 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_14 : alphaPart 810 14 = 4705264625550634471579526 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_15 : alphaPart 810 15 = 4963210896027727569325007 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_16 : alphaPart 810 16 = 4237784197638546087306889 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_17 : alphaPart 810 17 = 5403286418071493030058768 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_18 : alphaPart 810 18 = 5197575986239586794321325 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_19 : alphaPart 810 19 = 5001089791930866655813218 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_20 : alphaPart 810 20 = 5446105235129180040849124 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_21 : alphaPart 810 21 = 4819922629549615893271427 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_22 : alphaPart 810 22 = 4789371452844408714843709 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_23 : alphaPart 810 23 = 3185833269099392239036688 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_24 : alphaPart 810 24 = 5927060940234765689298648 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_25 : alphaPart 810 25 = 2658355223900425490722551 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_26 : alphaPart 810 26 = 5184719529486409843073577 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_27 : alphaPart 810 27 = 4046348634577892859560391 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_28 : alphaPart 810 28 = 5359655690990812597484467 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_29 : alphaPart 810 29 = 5976726697998261236790195 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_30 : alphaPart 810 30 = 4694210726382664923129995 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_31 : alphaPart 810 31 = 6117284144935457702768771 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_32 : alphaPart 810 32 = 4029562149515291409743870 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_33 : alphaPart 810 33 = 4023197195738513630982280 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_34 : alphaPart 810 34 = 4421543344352164543189565 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_35 : alphaPart 810 35 = 4056299619215674304400813 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_36 : alphaPart 810 36 = 4082502670967167108654582 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_37 : alphaPart 810 37 = 4008354462808094519789066 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_38 : alphaPart 810 38 = 4604682519558803061067398 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_39 : alphaPart 810 39 = 5079542503404911049439676 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_40 : alphaPart 810 40 = 4535459665259645960491577 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_41 : alphaPart 810 41 = 6923508722853374958916546 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_42 : alphaPart 810 42 = 4598180469562927971191208 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_43 : alphaPart 810 43 = 2295395889500342776854553 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_44 : alphaPart 810 44 = 3705100617691919528740756 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_45 : alphaPart 810 45 = 3004173979147650845202886 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_46 : alphaPart 810 46 = 6130874271988920744980343 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_47 : alphaPart 810 47 = 4103469815256595226436146 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_48 : alphaPart 810 48 = 4956562010690836609585586 := by
  rw [alpha_special_eq_810]
  decide +kernel
theorem alpha_part_810_49 : alphaPart 810 49 = 3697433430105456939194773 := by
  rw [alpha_special_eq_810]
  decide +kernel

def alphaValues810 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3925759684844299721955937 else (if b < 2 then 4469484290161476008925347 else 4584547140682243727343877)) else (if b < 4 then 5750083816946069867747461 else (if b < 5 then 6346633455334620214436108 else 4001794556216801205419329))) else (if b < 9 then (if b < 7 then 4801983302578507048816739 else (if b < 8 then 5484274406292461508386260 else 3650628034766249577866470)) else (if b < 10 then 3504036036670443913021435 else (if b < 11 then 3939540266581035944048130 else 5305465646450566604779028)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5440265979036264881845593 else (if b < 14 then 5406768221804124453447259 else 4705264625550634471579526)) else (if b < 16 then 4963210896027727569325007 else (if b < 17 then 4237784197638546087306889 else 5403286418071493030058768))) else (if b < 21 then (if b < 19 then 5197575986239586794321325 else (if b < 20 then 5001089791930866655813218 else 5446105235129180040849124)) else (if b < 23 then (if b < 22 then 4819922629549615893271427 else 4789371452844408714843709) else (if b < 24 then 3185833269099392239036688 else 5927060940234765689298648))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 2658355223900425490722551 else (if b < 27 then 5184719529486409843073577 else 4046348634577892859560391)) else (if b < 29 then 5359655690990812597484467 else (if b < 30 then 5976726697998261236790195 else 4694210726382664923129995))) else (if b < 34 then (if b < 32 then 6117284144935457702768771 else (if b < 33 then 4029562149515291409743870 else 4023197195738513630982280)) else (if b < 35 then 4421543344352164543189565 else (if b < 36 then 4056299619215674304400813 else 4082502670967167108654582)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4008354462808094519789066 else (if b < 39 then 4604682519558803061067398 else 5079542503404911049439676)) else (if b < 41 then 4535459665259645960491577 else (if b < 42 then 6923508722853374958916546 else 4598180469562927971191208))) else (if b < 46 then (if b < 44 then 2295395889500342776854553 else (if b < 45 then 3705100617691919528740756 else 3004173979147650845202886)) else (if b < 48 then (if b < 47 then 6130874271988920744980343 else 4103469815256595226436146) else (if b < 49 then 4956562010690836609585586 else 3697433430105456939194773))))))

theorem alpha_row_810 : alphaRow 810 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 810 380000000000000000000000000 alphaValues810
  · intro b
    fin_cases b
    · exact alpha_part_810_0
    · exact alpha_part_810_1
    · exact alpha_part_810_2
    · exact alpha_part_810_3
    · exact alpha_part_810_4
    · exact alpha_part_810_5
    · exact alpha_part_810_6
    · exact alpha_part_810_7
    · exact alpha_part_810_8
    · exact alpha_part_810_9
    · exact alpha_part_810_10
    · exact alpha_part_810_11
    · exact alpha_part_810_12
    · exact alpha_part_810_13
    · exact alpha_part_810_14
    · exact alpha_part_810_15
    · exact alpha_part_810_16
    · exact alpha_part_810_17
    · exact alpha_part_810_18
    · exact alpha_part_810_19
    · exact alpha_part_810_20
    · exact alpha_part_810_21
    · exact alpha_part_810_22
    · exact alpha_part_810_23
    · exact alpha_part_810_24
    · exact alpha_part_810_25
    · exact alpha_part_810_26
    · exact alpha_part_810_27
    · exact alpha_part_810_28
    · exact alpha_part_810_29
    · exact alpha_part_810_30
    · exact alpha_part_810_31
    · exact alpha_part_810_32
    · exact alpha_part_810_33
    · exact alpha_part_810_34
    · exact alpha_part_810_35
    · exact alpha_part_810_36
    · exact alpha_part_810_37
    · exact alpha_part_810_38
    · exact alpha_part_810_39
    · exact alpha_part_810_40
    · exact alpha_part_810_41
    · exact alpha_part_810_42
    · exact alpha_part_810_43
    · exact alpha_part_810_44
    · exact alpha_part_810_45
    · exact alpha_part_810_46
    · exact alpha_part_810_47
    · exact alpha_part_810_48
    · exact alpha_part_810_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
