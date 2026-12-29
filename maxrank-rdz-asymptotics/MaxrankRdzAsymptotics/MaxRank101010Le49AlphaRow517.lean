module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized517 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1297560019348962702155704 * (r5 col / rDen col % 65536) + 1142759785182944097500728 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r987 col / rDen col % 65536))) + (1220062219882659950684822 * (r15 col / rDen col % 65536) + 1199007379749361814605404 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r997 col / rDen col % 65536))) + (1195909753582948299478111 * (r25 col / rDen col % 65536) + 1134724544639030290898481 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1007 col / rDen col % 65536))) + (1203673978923574771880412 * (r35 col / rDen col % 65536) + 1206304553197477867916092 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1017 col / rDen col % 65536))) + (1332081942474181996088652 * (r45 col / rDen col % 65536) + 1248035775755404951570828 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1027 col / rDen col % 65536))) + (1264409477683584309713812 * (r55 col / rDen col % 65536) + 1301094466605337769184496 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1037 col / rDen col % 65536))) + (1237736202123097582220976 * (r65 col / rDen col % 65536) + 1078838398243727576649701 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1047 col / rDen col % 65536))) + (1037328303058002928751356 * (r75 col / rDen col % 65536) + 1429992046937367809578176 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1057 col / rDen col % 65536))) + (1175168316239472795773631 * (r85 col / rDen col % 65536) + 1185416213085943357087336 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1067 col / rDen col % 65536))) + (1221711442571997967690579 * (r95 col / rDen col % 65536) + 1208524913671808396555281 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1077 col / rDen col % 65536))) + (1200026435072742398241922 * (r105 col / rDen col % 65536) + 1251518600385402178873936 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1087 col / rDen col % 65536))) + (1094761697042249810697638 * (r115 col / rDen col % 65536) + 921806900556026883220873 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1097 col / rDen col % 65536))) + (1264721584490054278262140 * (r125 col / rDen col % 65536) + 1186177405467447955376644 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1107 col / rDen col % 65536))) + (1203740200840134466934036 * (r135 col / rDen col % 65536) + 1232979425038087446259118 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1117 col / rDen col % 65536))) + (1482780037413279261371707 * (r145 col / rDen col % 65536) + 1291698863262589983419387 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1127 col / rDen col % 65536))) + (1197741467384631016169587 * (r155 col / rDen col % 65536) + 1283669217584524803725832 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1137 col / rDen col % 65536))) + (1277962648982555905918944 * (r165 col / rDen col % 65536) + 1342566884449456536875264 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1147 col / rDen col % 65536))) + (1215473091372517860576793 * (r175 col / rDen col % 65536) + 1218363537095799613290364 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1157 col / rDen col % 65536))) + (1189384892998244290161886 * (r185 col / rDen col % 65536) + 1003756304063288676860782 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1167 col / rDen col % 65536))) + (1251928453130997406843368 * (r195 col / rDen col % 65536) + 1223074570837185615411720 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1177 col / rDen col % 65536))) + (1217788628340871997164020 * (r205 col / rDen col % 65536) + 1207516252724046253246648 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1187 col / rDen col % 65536))) + (1488480112695750430216692 * (r215 col / rDen col % 65536) + 1388072598697962874704820 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1197 col / rDen col % 65536))) + (1223220924511079460111496 * (r225 col / rDen col % 65536) + 1201596641874489778074792 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1207 col / rDen col % 65536))) + (1375794315460511726335996 * (r235 col / rDen col % 65536) + 1097856418832029094023474 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1217 col / rDen col % 65536))) + (1401129301075322958575725 * (r245 col / rDen col % 65536) + 1022792972088923145636156 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1227 col / rDen col % 65536))) + (1244266543058099127113615 * (r255 col / rDen col % 65536) + 1253454453596796850523317 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1237 col / rDen col % 65536))) + (1287349706555656839643648 * (r265 col / rDen col % 65536) + 1208671251243639828666880 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1247 col / rDen col % 65536))) + (1148625548606292722395123 * (r275 col / rDen col % 65536) + 1123514009157667734759538 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1257 col / rDen col % 65536))) + (1213584677261365535832963 * (r285 col / rDen col % 65536) + 1199223369686875761634785 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1267 col / rDen col % 65536))) + (1234489182830683459589616 * (r295 col / rDen col % 65536) + 1159649484325710031020308 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1277 col / rDen col % 65536))) + (1226705705865163620206886 * (r305 col / rDen col % 65536) + 1206139560378206802672814 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1287 col / rDen col % 65536))) + (1201891617782217280405084 * (r315 col / rDen col % 65536) + 1200079663087288149662422 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1297 col / rDen col % 65536))) + (1263583294196365950961151 * (r325 col / rDen col % 65536) + 1187584303585755855744351 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1307 col / rDen col % 65536))) + (1192629232728837288515526 * (r335 col / rDen col % 65536) + 1190451334125532834273160 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1317 col / rDen col % 65536))) + (1205624951738329020604188 * (r345 col / rDen col % 65536) + 1215589225168695422367534 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1327 col / rDen col % 65536))) + (1264327137837912003077184 * (r355 col / rDen col % 65536) + 1130173727169166789633616 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1337 col / rDen col % 65536))) + (1403391750978569457283404 * (r365 col / rDen col % 65536) + 1184667522303232614413084 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1347 col / rDen col % 65536))) + (1191218070547751558184184 * (r375 col / rDen col % 65536) + 1084449379458183165410899 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1357 col / rDen col % 65536))) + (1276878184065956790782451 * (r385 col / rDen col % 65536) + 1169918647488090881545326 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1367 col / rDen col % 65536))) + (1135636395175409068682113 * (r395 col / rDen col % 65536) + 1272795676996997843611519 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1377 col / rDen col % 65536))) + (1218758354232383274929756 * (r405 col / rDen col % 65536) + 1250755050521244301601396 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1387 col / rDen col % 65536))) + (1165452081760989326834626 * (r415 col / rDen col % 65536) + 1168949940558966222439701 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1397 col / rDen col % 65536))) + (1479529895847683195906652 * (r425 col / rDen col % 65536) + 1376009519933102084666616 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1407 col / rDen col % 65536))) + (1235002746873811751176551 * (r435 col / rDen col % 65536) + 1267732839782713661748623 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1417 col / rDen col % 65536))) + (1308016912204607191302307 * (r445 col / rDen col % 65536) + 1208582120697838537171108 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1427 col / rDen col % 65536))) + (1105619143721628758403906 * (r455 col / rDen col % 65536) + 1211540290669488315570221 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1437 col / rDen col % 65536))) + (1303233040057008466796297 * (r465 col / rDen col % 65536) + 1197835183758120955880743 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1447 col / rDen col % 65536))) + (1178719977416726818325682 * (r475 col / rDen col % 65536) + 1095076923132736818673686 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1457 col / rDen col % 65536))) + (1193530253111706958947291 * (r485 col / rDen col % 65536) + 982390145053590301172706 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 179391335898704275670304309 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_517 (col : Nat) : specialized517 col = jrNat 517 col := by
  rfl

def alphaSpecial517 (b : Nat) : Nat :=
  sumNat (fun j => (specialized517 (20*b+j) - if 517 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_517 (b : Nat) : alphaPart 517 b = alphaSpecial517 b := by
  unfold alphaPart alphaSpecial517
  simp only [specialized_correct_517]

theorem alpha_part_517_0 : alphaPart 517 0 = 4714241126960680665279582 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_1 : alphaPart 517 1 = 6406258014720870977603271 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_2 : alphaPart 517 2 = 5977600161022738732884179 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_3 : alphaPart 517 3 = 5327330457737483860177755 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_4 : alphaPart 517 4 = 4890825373837086769488931 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_5 : alphaPart 517 5 = 4872545920416707954573243 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_6 : alphaPart 517 6 = 4794077975614581816998381 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_7 : alphaPart 517 7 = 5383524799544421452761480 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_8 : alphaPart 517 8 = 4833765219870723246209607 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_9 : alphaPart 517 9 = 5918241501213216685752461 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_10 : alphaPart 517 10 = 5815970716386194556526679 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_11 : alphaPart 517 11 = 5380793021684358453208862 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_12 : alphaPart 517 12 = 6222427245403019664525159 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_13 : alphaPart 517 13 = 4928349598500534952344242 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_14 : alphaPart 517 14 = 4893771291933295086585343 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_15 : alphaPart 517 15 = 6348109265598050313801620 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_16 : alphaPart 517 16 = 5402745489976236230501775 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_17 : alphaPart 517 17 = 5223534001478598232722053 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_18 : alphaPart 517 18 = 6152180832583238385503273 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_19 : alphaPart 517 19 = 5371319315177018106754071 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_20 : alphaPart 517 20 = 4765382751304571798004628 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_21 : alphaPart 517 21 = 5080145504527526659969836 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_22 : alphaPart 517 22 = 4286865209131541070611408 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_23 : alphaPart 517 23 = 5986732192293849411826649 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_24 : alphaPart 517 24 = 5341076934940679724983080 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_25 : alphaPart 517 25 = 5840996197994713222324442 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_26 : alphaPart 517 26 = 4705795268356305955772280 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_27 : alphaPart 517 27 = 4364436823237000654133622 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_28 : alphaPart 517 28 = 6225956243507405426416883 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_29 : alphaPart 517 29 = 5807550796188946767042287 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_30 : alphaPart 517 30 = 5067091514524348651438820 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_31 : alphaPart 517 31 = 6236639631399564390567342 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_32 : alphaPart 517 32 = 5356911959971606087867204 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_33 : alphaPart 517 33 = 7072784311407144535834729 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_34 : alphaPart 517 34 = 4141624952636682297915293 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_35 : alphaPart 517 35 = 5324706311311788891036892 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_36 : alphaPart 517 36 = 5924562805379535617572736 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_37 : alphaPart 517 37 = 4644481207796403816830351 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_38 : alphaPart 517 38 = 6016985462870948208472695 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_39 : alphaPart 517 39 = 6009765475341354494502668 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_40 : alphaPart 517 40 = 6775489079364789900539362 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_41 : alphaPart 517 41 = 5163955172271292515492693 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_42 : alphaPart 517 42 = 4591251870498712232529670 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_43 : alphaPart 517 43 = 5801722134240284986452000 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_44 : alphaPart 517 44 = 5608024784474268054634225 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_45 : alphaPart 517 45 = 7154068539841871804006932 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_46 : alphaPart 517 46 = 4588004578644230095462992 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_47 : alphaPart 517 47 = 4889723933697668424423778 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_48 : alphaPart 517 48 = 5221636424599283317606398 := by
  rw [alpha_special_eq_517]
  decide +kernel
theorem alpha_part_517_49 : alphaPart 517 49 = 5817786873024999658661148 := by
  rw [alpha_special_eq_517]
  decide +kernel

def alphaValues517 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4714241126960680665279582 else (if b < 2 then 6406258014720870977603271 else 5977600161022738732884179)) else (if b < 4 then 5327330457737483860177755 else (if b < 5 then 4890825373837086769488931 else 4872545920416707954573243))) else (if b < 9 then (if b < 7 then 4794077975614581816998381 else (if b < 8 then 5383524799544421452761480 else 4833765219870723246209607)) else (if b < 10 then 5918241501213216685752461 else (if b < 11 then 5815970716386194556526679 else 5380793021684358453208862)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6222427245403019664525159 else (if b < 14 then 4928349598500534952344242 else 4893771291933295086585343)) else (if b < 16 then 6348109265598050313801620 else (if b < 17 then 5402745489976236230501775 else 5223534001478598232722053))) else (if b < 21 then (if b < 19 then 6152180832583238385503273 else (if b < 20 then 5371319315177018106754071 else 4765382751304571798004628)) else (if b < 23 then (if b < 22 then 5080145504527526659969836 else 4286865209131541070611408) else (if b < 24 then 5986732192293849411826649 else 5341076934940679724983080))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5840996197994713222324442 else (if b < 27 then 4705795268356305955772280 else 4364436823237000654133622)) else (if b < 29 then 6225956243507405426416883 else (if b < 30 then 5807550796188946767042287 else 5067091514524348651438820))) else (if b < 34 then (if b < 32 then 6236639631399564390567342 else (if b < 33 then 5356911959971606087867204 else 7072784311407144535834729)) else (if b < 35 then 4141624952636682297915293 else (if b < 36 then 5324706311311788891036892 else 5924562805379535617572736)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4644481207796403816830351 else (if b < 39 then 6016985462870948208472695 else 6009765475341354494502668)) else (if b < 41 then 6775489079364789900539362 else (if b < 42 then 5163955172271292515492693 else 4591251870498712232529670))) else (if b < 46 then (if b < 44 then 5801722134240284986452000 else (if b < 45 then 5608024784474268054634225 else 7154068539841871804006932)) else (if b < 48 then (if b < 47 then 4588004578644230095462992 else 4889723933697668424423778) else (if b < 49 then 5221636424599283317606398 else 5817786873024999658661148))))))

theorem alpha_row_517 : alphaRow 517 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 517 380000000000000000000000000 alphaValues517
  · intro b
    fin_cases b
    · exact alpha_part_517_0
    · exact alpha_part_517_1
    · exact alpha_part_517_2
    · exact alpha_part_517_3
    · exact alpha_part_517_4
    · exact alpha_part_517_5
    · exact alpha_part_517_6
    · exact alpha_part_517_7
    · exact alpha_part_517_8
    · exact alpha_part_517_9
    · exact alpha_part_517_10
    · exact alpha_part_517_11
    · exact alpha_part_517_12
    · exact alpha_part_517_13
    · exact alpha_part_517_14
    · exact alpha_part_517_15
    · exact alpha_part_517_16
    · exact alpha_part_517_17
    · exact alpha_part_517_18
    · exact alpha_part_517_19
    · exact alpha_part_517_20
    · exact alpha_part_517_21
    · exact alpha_part_517_22
    · exact alpha_part_517_23
    · exact alpha_part_517_24
    · exact alpha_part_517_25
    · exact alpha_part_517_26
    · exact alpha_part_517_27
    · exact alpha_part_517_28
    · exact alpha_part_517_29
    · exact alpha_part_517_30
    · exact alpha_part_517_31
    · exact alpha_part_517_32
    · exact alpha_part_517_33
    · exact alpha_part_517_34
    · exact alpha_part_517_35
    · exact alpha_part_517_36
    · exact alpha_part_517_37
    · exact alpha_part_517_38
    · exact alpha_part_517_39
    · exact alpha_part_517_40
    · exact alpha_part_517_41
    · exact alpha_part_517_42
    · exact alpha_part_517_43
    · exact alpha_part_517_44
    · exact alpha_part_517_45
    · exact alpha_part_517_46
    · exact alpha_part_517_47
    · exact alpha_part_517_48
    · exact alpha_part_517_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
