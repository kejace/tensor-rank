module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized514 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178137728243749881941899880 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_514 (col : Nat) : specialized514 col = jrNat 514 col := by
  rfl

def alphaSpecial514 (b : Nat) : Nat :=
  sumNat (fun j => (specialized514 (20*b+j) - if 514 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_514 (b : Nat) : alphaPart 514 b = alphaSpecial514 b := by
  unfold alphaPart alphaSpecial514
  simp only [specialized_correct_514]

theorem alpha_part_514_0 : alphaPart 514 0 = 4712105570989940573212206 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_1 : alphaPart 514 1 = 3985332856405081978079251 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_2 : alphaPart 514 2 = 4654064474101628792203253 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_3 : alphaPart 514 3 = 5370161101411862165719524 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_4 : alphaPart 514 4 = 4196292959893182275028081 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_5 : alphaPart 514 5 = 5564748209954632397997648 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_6 : alphaPart 514 6 = 4605382111886417256304529 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_7 : alphaPart 514 7 = 5096374338688637386853029 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_8 : alphaPart 514 8 = 5027987144576197590053665 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_9 : alphaPart 514 9 = 5877225405023218543972421 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_10 : alphaPart 514 10 = 6195766423075699832086743 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_11 : alphaPart 514 11 = 4818804500051459262211059 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_12 : alphaPart 514 12 = 3210065588216829121700127 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_13 : alphaPart 514 13 = 4109128930004238615744087 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_14 : alphaPart 514 14 = 4629868215718663386891466 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_15 : alphaPart 514 15 = 6195712044675621498404960 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_16 : alphaPart 514 16 = 4631334122184045167018542 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_17 : alphaPart 514 17 = 5401525432839508979079166 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_18 : alphaPart 514 18 = 5735708153157285682612712 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_19 : alphaPart 514 19 = 5366514933971041460019079 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_20 : alphaPart 514 20 = 5393782253766234337489470 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_21 : alphaPart 514 21 = 7689780672688480176894365 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_22 : alphaPart 514 22 = 4184888097653354989846725 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_23 : alphaPart 514 23 = 4357331028825499838522105 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_24 : alphaPart 514 24 = 5942845958172066264391801 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_25 : alphaPart 514 25 = 6250134490836336618647727 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_26 : alphaPart 514 26 = 4633169793578050897770137 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_27 : alphaPart 514 27 = 4238551806930398855166426 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_28 : alphaPart 514 28 = 4431023028502883184650586 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_29 : alphaPart 514 29 = 5299941161554384779143259 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_30 : alphaPart 514 30 = 5904903816550599135685522 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_31 : alphaPart 514 31 = 6659004566613660595806372 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_32 : alphaPart 514 32 = 5429346515110264607957243 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_33 : alphaPart 514 33 = 4043953017558369555250830 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_34 : alphaPart 514 34 = 5163500170986990678637483 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_35 : alphaPart 514 35 = 4052234773344743751907828 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_36 : alphaPart 514 36 = 4325995150328989181587915 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_37 : alphaPart 514 37 = 4922518843389265133232190 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_38 : alphaPart 514 38 = 5372615324854630446697192 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_39 : alphaPart 514 39 = 5007202830573430856088892 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_40 : alphaPart 514 40 = 5296198811690775934324049 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_41 : alphaPart 514 41 = 5762128061232460047972319 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_42 : alphaPart 514 42 = 5578527608529222009470019 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_43 : alphaPart 514 43 = 3780046334798498201311485 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_44 : alphaPart 514 44 = 5258313671016254739249409 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_45 : alphaPart 514 45 = 5553001926124932078307529 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_46 : alphaPart 514 46 = 4236741552976667486806489 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_47 : alphaPart 514 47 = 6283132003450850491464012 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_48 : alphaPart 514 48 = 4998084279063716658824905 := by
  rw [alpha_special_eq_514]
  decide +kernel
theorem alpha_part_514_49 : alphaPart 514 49 = 4663926319194796037431257 := by
  rw [alpha_special_eq_514]
  decide +kernel

def alphaValues514 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4712105570989940573212206 else (if b < 2 then 3985332856405081978079251 else 4654064474101628792203253)) else (if b < 4 then 5370161101411862165719524 else (if b < 5 then 4196292959893182275028081 else 5564748209954632397997648))) else (if b < 9 then (if b < 7 then 4605382111886417256304529 else (if b < 8 then 5096374338688637386853029 else 5027987144576197590053665)) else (if b < 10 then 5877225405023218543972421 else (if b < 11 then 6195766423075699832086743 else 4818804500051459262211059)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3210065588216829121700127 else (if b < 14 then 4109128930004238615744087 else 4629868215718663386891466)) else (if b < 16 then 6195712044675621498404960 else (if b < 17 then 4631334122184045167018542 else 5401525432839508979079166))) else (if b < 21 then (if b < 19 then 5735708153157285682612712 else (if b < 20 then 5366514933971041460019079 else 5393782253766234337489470)) else (if b < 23 then (if b < 22 then 7689780672688480176894365 else 4184888097653354989846725) else (if b < 24 then 4357331028825499838522105 else 5942845958172066264391801))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6250134490836336618647727 else (if b < 27 then 4633169793578050897770137 else 4238551806930398855166426)) else (if b < 29 then 4431023028502883184650586 else (if b < 30 then 5299941161554384779143259 else 5904903816550599135685522))) else (if b < 34 then (if b < 32 then 6659004566613660595806372 else (if b < 33 then 5429346515110264607957243 else 4043953017558369555250830)) else (if b < 35 then 5163500170986990678637483 else (if b < 36 then 4052234773344743751907828 else 4325995150328989181587915)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4922518843389265133232190 else (if b < 39 then 5372615324854630446697192 else 5007202830573430856088892)) else (if b < 41 then 5296198811690775934324049 else (if b < 42 then 5762128061232460047972319 else 5578527608529222009470019))) else (if b < 46 then (if b < 44 then 3780046334798498201311485 else (if b < 45 then 5258313671016254739249409 else 5553001926124932078307529)) else (if b < 48 then (if b < 47 then 4236741552976667486806489 else 6283132003450850491464012) else (if b < 49 then 4998084279063716658824905 else 4663926319194796037431257))))))

theorem alpha_row_514 : alphaRow 514 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 514 380000000000000000000000000 alphaValues514
  · intro b
    fin_cases b
    · exact alpha_part_514_0
    · exact alpha_part_514_1
    · exact alpha_part_514_2
    · exact alpha_part_514_3
    · exact alpha_part_514_4
    · exact alpha_part_514_5
    · exact alpha_part_514_6
    · exact alpha_part_514_7
    · exact alpha_part_514_8
    · exact alpha_part_514_9
    · exact alpha_part_514_10
    · exact alpha_part_514_11
    · exact alpha_part_514_12
    · exact alpha_part_514_13
    · exact alpha_part_514_14
    · exact alpha_part_514_15
    · exact alpha_part_514_16
    · exact alpha_part_514_17
    · exact alpha_part_514_18
    · exact alpha_part_514_19
    · exact alpha_part_514_20
    · exact alpha_part_514_21
    · exact alpha_part_514_22
    · exact alpha_part_514_23
    · exact alpha_part_514_24
    · exact alpha_part_514_25
    · exact alpha_part_514_26
    · exact alpha_part_514_27
    · exact alpha_part_514_28
    · exact alpha_part_514_29
    · exact alpha_part_514_30
    · exact alpha_part_514_31
    · exact alpha_part_514_32
    · exact alpha_part_514_33
    · exact alpha_part_514_34
    · exact alpha_part_514_35
    · exact alpha_part_514_36
    · exact alpha_part_514_37
    · exact alpha_part_514_38
    · exact alpha_part_514_39
    · exact alpha_part_514_40
    · exact alpha_part_514_41
    · exact alpha_part_514_42
    · exact alpha_part_514_43
    · exact alpha_part_514_44
    · exact alpha_part_514_45
    · exact alpha_part_514_46
    · exact alpha_part_514_47
    · exact alpha_part_514_48
    · exact alpha_part_514_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
