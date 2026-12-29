module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized510 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176581619979258659615706169 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_510 (col : Nat) : specialized510 col = jrNat 510 col := by
  rfl

def alphaSpecial510 (b : Nat) : Nat :=
  sumNat (fun j => (specialized510 (20*b+j) - if 510 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_510 (b : Nat) : alphaPart 510 b = alphaSpecial510 b := by
  unfold alphaPart alphaSpecial510
  simp only [specialized_correct_510]

theorem alpha_part_510_0 : alphaPart 510 0 = 5276284019375323387687880 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_1 : alphaPart 510 1 = 4190957287439593272327454 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_2 : alphaPart 510 2 = 5777640308206407401277811 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_3 : alphaPart 510 3 = 4841736448136784871802927 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_4 : alphaPart 510 4 = 4780805582452402593228693 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_5 : alphaPart 510 5 = 4979585187791894760663512 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_6 : alphaPart 510 6 = 4573631099328915381271390 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_7 : alphaPart 510 7 = 5354767679022401919542168 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_8 : alphaPart 510 8 = 4833167634495055153698594 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_9 : alphaPart 510 9 = 5220733187822768162868513 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_10 : alphaPart 510 10 = 2818986359695753362747210 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_11 : alphaPart 510 11 = 4897594458848821883027336 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_12 : alphaPart 510 12 = 6163638055098938761189243 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_13 : alphaPart 510 13 = 4916516983538555443980812 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_14 : alphaPart 510 14 = 5000883655017368725341831 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_15 : alphaPart 510 15 = 4946548106472873706315735 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_16 : alphaPart 510 16 = 5401066956635982664088248 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_17 : alphaPart 510 17 = 5985519584802531628702150 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_18 : alphaPart 510 18 = 5933044454840235891242488 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_19 : alphaPart 510 19 = 5677669304016409981479476 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_20 : alphaPart 510 20 = 5505335417399743289496416 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_21 : alphaPart 510 21 = 4989035136737244624251148 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_22 : alphaPart 510 22 = 4517747130276459653441988 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_23 : alphaPart 510 23 = 5288984603999528830199957 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_24 : alphaPart 510 24 = 4293586343903209721876598 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_25 : alphaPart 510 25 = 4578178084024967297420158 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_26 : alphaPart 510 26 = 4937298311487294406223069 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_27 : alphaPart 510 27 = 6067051472304257966561005 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_28 : alphaPart 510 28 = 6300448143995796878513161 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_29 : alphaPart 510 29 = 5017641702263549499065438 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_30 : alphaPart 510 30 = 4322709309820574786601766 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_31 : alphaPart 510 31 = 4879928006667939451644570 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_32 : alphaPart 510 32 = 3418251486879252475832357 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_33 : alphaPart 510 33 = 4123585463694899817044805 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_34 : alphaPart 510 34 = 4917835630586396739339520 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_35 : alphaPart 510 35 = 5517925540820177798601721 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_36 : alphaPart 510 36 = 5214539484795741597865500 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_37 : alphaPart 510 37 = 3887281956468822386694568 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_38 : alphaPart 510 38 = 5279237859525407049528675 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_39 : alphaPart 510 39 = 6386984723922564604612306 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_40 : alphaPart 510 40 = 3839412443558806533790719 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_41 : alphaPart 510 41 = 5488420440750902073851126 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_42 : alphaPart 510 42 = 4775832710726081805935135 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_43 : alphaPart 510 43 = 5162494865384350608537052 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_44 : alphaPart 510 44 = 4911142449985100173309844 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_45 : alphaPart 510 45 = 5147603201082631429204295 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_46 : alphaPart 510 46 = 5366981879235735271214186 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_47 : alphaPart 510 47 = 4596616315654805616809410 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_48 : alphaPart 510 48 = 6276300436199660080406843 := by
  rw [alpha_special_eq_510]
  decide +kernel
theorem alpha_part_510_49 : alphaPart 510 49 = 3809282468871096146819759 := by
  rw [alpha_special_eq_510]
  decide +kernel

def alphaValues510 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5276284019375323387687880 else (if b < 2 then 4190957287439593272327454 else 5777640308206407401277811)) else (if b < 4 then 4841736448136784871802927 else (if b < 5 then 4780805582452402593228693 else 4979585187791894760663512))) else (if b < 9 then (if b < 7 then 4573631099328915381271390 else (if b < 8 then 5354767679022401919542168 else 4833167634495055153698594)) else (if b < 10 then 5220733187822768162868513 else (if b < 11 then 2818986359695753362747210 else 4897594458848821883027336)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6163638055098938761189243 else (if b < 14 then 4916516983538555443980812 else 5000883655017368725341831)) else (if b < 16 then 4946548106472873706315735 else (if b < 17 then 5401066956635982664088248 else 5985519584802531628702150))) else (if b < 21 then (if b < 19 then 5933044454840235891242488 else (if b < 20 then 5677669304016409981479476 else 5505335417399743289496416)) else (if b < 23 then (if b < 22 then 4989035136737244624251148 else 4517747130276459653441988) else (if b < 24 then 5288984603999528830199957 else 4293586343903209721876598))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4578178084024967297420158 else (if b < 27 then 4937298311487294406223069 else 6067051472304257966561005)) else (if b < 29 then 6300448143995796878513161 else (if b < 30 then 5017641702263549499065438 else 4322709309820574786601766))) else (if b < 34 then (if b < 32 then 4879928006667939451644570 else (if b < 33 then 3418251486879252475832357 else 4123585463694899817044805)) else (if b < 35 then 4917835630586396739339520 else (if b < 36 then 5517925540820177798601721 else 5214539484795741597865500)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3887281956468822386694568 else (if b < 39 then 5279237859525407049528675 else 6386984723922564604612306)) else (if b < 41 then 3839412443558806533790719 else (if b < 42 then 5488420440750902073851126 else 4775832710726081805935135))) else (if b < 46 then (if b < 44 then 5162494865384350608537052 else (if b < 45 then 4911142449985100173309844 else 5147603201082631429204295)) else (if b < 48 then (if b < 47 then 5366981879235735271214186 else 4596616315654805616809410) else (if b < 49 then 6276300436199660080406843 else 3809282468871096146819759))))))

theorem alpha_row_510 : alphaRow 510 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 510 380000000000000000000000000 alphaValues510
  · intro b
    fin_cases b
    · exact alpha_part_510_0
    · exact alpha_part_510_1
    · exact alpha_part_510_2
    · exact alpha_part_510_3
    · exact alpha_part_510_4
    · exact alpha_part_510_5
    · exact alpha_part_510_6
    · exact alpha_part_510_7
    · exact alpha_part_510_8
    · exact alpha_part_510_9
    · exact alpha_part_510_10
    · exact alpha_part_510_11
    · exact alpha_part_510_12
    · exact alpha_part_510_13
    · exact alpha_part_510_14
    · exact alpha_part_510_15
    · exact alpha_part_510_16
    · exact alpha_part_510_17
    · exact alpha_part_510_18
    · exact alpha_part_510_19
    · exact alpha_part_510_20
    · exact alpha_part_510_21
    · exact alpha_part_510_22
    · exact alpha_part_510_23
    · exact alpha_part_510_24
    · exact alpha_part_510_25
    · exact alpha_part_510_26
    · exact alpha_part_510_27
    · exact alpha_part_510_28
    · exact alpha_part_510_29
    · exact alpha_part_510_30
    · exact alpha_part_510_31
    · exact alpha_part_510_32
    · exact alpha_part_510_33
    · exact alpha_part_510_34
    · exact alpha_part_510_35
    · exact alpha_part_510_36
    · exact alpha_part_510_37
    · exact alpha_part_510_38
    · exact alpha_part_510_39
    · exact alpha_part_510_40
    · exact alpha_part_510_41
    · exact alpha_part_510_42
    · exact alpha_part_510_43
    · exact alpha_part_510_44
    · exact alpha_part_510_45
    · exact alpha_part_510_46
    · exact alpha_part_510_47
    · exact alpha_part_510_48
    · exact alpha_part_510_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
