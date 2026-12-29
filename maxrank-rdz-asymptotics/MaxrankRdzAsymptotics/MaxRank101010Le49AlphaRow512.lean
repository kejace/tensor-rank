module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized512 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176906191086302445389525236 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_512 (col : Nat) : specialized512 col = jrNat 512 col := by
  rfl

def alphaSpecial512 (b : Nat) : Nat :=
  sumNat (fun j => (specialized512 (20*b+j) - if 512 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_512 (b : Nat) : alphaPart 512 b = alphaSpecial512 b := by
  unfold alphaPart alphaSpecial512
  simp only [specialized_correct_512]

theorem alpha_part_512_0 : alphaPart 512 0 = 4598482658436652693944625 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_1 : alphaPart 512 1 = 5473988718096944204200421 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_2 : alphaPart 512 2 = 5250869044351100980426551 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_3 : alphaPart 512 3 = 4736836810023016091978116 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_4 : alphaPart 512 4 = 5541276714647517962214516 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_5 : alphaPart 512 5 = 5642851687410262639218096 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_6 : alphaPart 512 6 = 7102198882390472824325423 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_7 : alphaPart 512 7 = 5561018034319001173460310 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_8 : alphaPart 512 8 = 4917304967787276986040813 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_9 : alphaPart 512 9 = 4257150688220609277699869 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_10 : alphaPart 512 10 = 6047420693757588061489838 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_11 : alphaPart 512 11 = 6038747043485844894880608 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_12 : alphaPart 512 12 = 5157833388547687820612502 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_13 : alphaPart 512 13 = 5739802409264782741311201 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_14 : alphaPart 512 14 = 4967898934437645909844316 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_15 : alphaPart 512 15 = 7213963240026854821628725 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_16 : alphaPart 512 16 = 5775093508401229355648542 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_17 : alphaPart 512 17 = 3925044242130637688639008 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_18 : alphaPart 512 18 = 4343213980504125437064513 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_19 : alphaPart 512 19 = 5109022208213948928129852 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_20 : alphaPart 512 20 = 5648631709086907437241933 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_21 : alphaPart 512 21 = 6006938976563103110242407 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_22 : alphaPart 512 22 = 6147923020010186465066923 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_23 : alphaPart 512 23 = 5441482784975843778295529 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_24 : alphaPart 512 24 = 8444111535722947198444194 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_25 : alphaPart 512 25 = 7070725754943758862045079 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_26 : alphaPart 512 26 = 4795055069776818991874496 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_27 : alphaPart 512 27 = 4940760353602109826460325 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_28 : alphaPart 512 28 = 5103450946719688792520617 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_29 : alphaPart 512 29 = 4474625229073679555040748 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_30 : alphaPart 512 30 = 5933806846462007560523034 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_31 : alphaPart 512 31 = 6443757505197314295452397 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_32 : alphaPart 512 32 = 5290373715990930610259854 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_33 : alphaPart 512 33 = 4584954827967407313745063 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_34 : alphaPart 512 34 = 5575555486136251894792466 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_35 : alphaPart 512 35 = 6919655797531422215124816 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_36 : alphaPart 512 36 = 7543553743757030343884851 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_37 : alphaPart 512 37 = 5692722075742644022031953 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_38 : alphaPart 512 38 = 5364323866960310617002714 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_39 : alphaPart 512 39 = 6108802931556881061607105 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_40 : alphaPart 512 40 = 4211698020402785774804691 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_41 : alphaPart 512 41 = 5885786206064878396837406 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_42 : alphaPart 512 42 = 4688048697308890887536571 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_43 : alphaPart 512 43 = 4064901778162370664196877 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_44 : alphaPart 512 44 = 6578604725135965028597069 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_45 : alphaPart 512 45 = 3289330511436394603822830 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_46 : alphaPart 512 46 = 5610901447307924865806113 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_47 : alphaPart 512 47 = 7440957844794840741765097 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_48 : alphaPart 512 48 = 5040250182881101479081422 := by
  rw [alpha_special_eq_512]
  decide +kernel
theorem alpha_part_512_49 : alphaPart 512 49 = 5650329145300862916308471 := by
  rw [alpha_special_eq_512]
  decide +kernel

def alphaValues512 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4598482658436652693944625 else (if b < 2 then 5473988718096944204200421 else 5250869044351100980426551)) else (if b < 4 then 4736836810023016091978116 else (if b < 5 then 5541276714647517962214516 else 5642851687410262639218096))) else (if b < 9 then (if b < 7 then 7102198882390472824325423 else (if b < 8 then 5561018034319001173460310 else 4917304967787276986040813)) else (if b < 10 then 4257150688220609277699869 else (if b < 11 then 6047420693757588061489838 else 6038747043485844894880608)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5157833388547687820612502 else (if b < 14 then 5739802409264782741311201 else 4967898934437645909844316)) else (if b < 16 then 7213963240026854821628725 else (if b < 17 then 5775093508401229355648542 else 3925044242130637688639008))) else (if b < 21 then (if b < 19 then 4343213980504125437064513 else (if b < 20 then 5109022208213948928129852 else 5648631709086907437241933)) else (if b < 23 then (if b < 22 then 6006938976563103110242407 else 6147923020010186465066923) else (if b < 24 then 5441482784975843778295529 else 8444111535722947198444194))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7070725754943758862045079 else (if b < 27 then 4795055069776818991874496 else 4940760353602109826460325)) else (if b < 29 then 5103450946719688792520617 else (if b < 30 then 4474625229073679555040748 else 5933806846462007560523034))) else (if b < 34 then (if b < 32 then 6443757505197314295452397 else (if b < 33 then 5290373715990930610259854 else 4584954827967407313745063)) else (if b < 35 then 5575555486136251894792466 else (if b < 36 then 6919655797531422215124816 else 7543553743757030343884851)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5692722075742644022031953 else (if b < 39 then 5364323866960310617002714 else 6108802931556881061607105)) else (if b < 41 then 4211698020402785774804691 else (if b < 42 then 5885786206064878396837406 else 4688048697308890887536571))) else (if b < 46 then (if b < 44 then 4064901778162370664196877 else (if b < 45 then 6578604725135965028597069 else 3289330511436394603822830)) else (if b < 48 then (if b < 47 then 5610901447307924865806113 else 7440957844794840741765097) else (if b < 49 then 5040250182881101479081422 else 5650329145300862916308471))))))

theorem alpha_row_512 : alphaRow 512 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 512 380000000000000000000000000 alphaValues512
  · intro b
    fin_cases b
    · exact alpha_part_512_0
    · exact alpha_part_512_1
    · exact alpha_part_512_2
    · exact alpha_part_512_3
    · exact alpha_part_512_4
    · exact alpha_part_512_5
    · exact alpha_part_512_6
    · exact alpha_part_512_7
    · exact alpha_part_512_8
    · exact alpha_part_512_9
    · exact alpha_part_512_10
    · exact alpha_part_512_11
    · exact alpha_part_512_12
    · exact alpha_part_512_13
    · exact alpha_part_512_14
    · exact alpha_part_512_15
    · exact alpha_part_512_16
    · exact alpha_part_512_17
    · exact alpha_part_512_18
    · exact alpha_part_512_19
    · exact alpha_part_512_20
    · exact alpha_part_512_21
    · exact alpha_part_512_22
    · exact alpha_part_512_23
    · exact alpha_part_512_24
    · exact alpha_part_512_25
    · exact alpha_part_512_26
    · exact alpha_part_512_27
    · exact alpha_part_512_28
    · exact alpha_part_512_29
    · exact alpha_part_512_30
    · exact alpha_part_512_31
    · exact alpha_part_512_32
    · exact alpha_part_512_33
    · exact alpha_part_512_34
    · exact alpha_part_512_35
    · exact alpha_part_512_36
    · exact alpha_part_512_37
    · exact alpha_part_512_38
    · exact alpha_part_512_39
    · exact alpha_part_512_40
    · exact alpha_part_512_41
    · exact alpha_part_512_42
    · exact alpha_part_512_43
    · exact alpha_part_512_44
    · exact alpha_part_512_45
    · exact alpha_part_512_46
    · exact alpha_part_512_47
    · exact alpha_part_512_48
    · exact alpha_part_512_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
