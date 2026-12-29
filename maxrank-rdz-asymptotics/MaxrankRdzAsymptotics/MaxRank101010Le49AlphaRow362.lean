module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized362 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r3 col / rDen col % 65536) + 1155188812161357643134888 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r13 col / rDen col % 65536) + 1250003767949445667308686 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r23 col / rDen col % 65536) + 1254088401759455425437478 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r33 col / rDen col % 65536) + 1201669396111774319417110 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r43 col / rDen col % 65536) + 1196289104875104472734478 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r53 col / rDen col % 65536) + 1087676179056228584283876 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r63 col / rDen col % 65536) + 1287709916969453611080448 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r73 col / rDen col % 65536) + 1096936542442210383387584 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r83 col / rDen col % 65536) + 1141449209273860367325546 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r93 col / rDen col % 65536) + 1527226932185561392525990 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r103 col / rDen col % 65536) + 1089965278148329447690144 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r113 col / rDen col % 65536) + 1027619100964360278125395 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r123 col / rDen col % 65536) + 1250624718257285698047311 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r133 col / rDen col % 65536) + 1253937263161557100110828 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r143 col / rDen col % 65536) + 1274999287982477342393260 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r153 col / rDen col % 65536) + 1244163827106114915222247 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r163 col / rDen col % 65536) + 1240521106428724318173796 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r173 col / rDen col % 65536) + 1168461148734936131771316 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r183 col / rDen col % 65536) + 1181627343976501873454441 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r193 col / rDen col % 65536) + 1210909665370258520366216 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r203 col / rDen col % 65536) + 832566570158170992643654 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r213 col / rDen col % 65536) + 1198590579738849091982245 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r223 col / rDen col % 65536) + 1204402666986684113114156 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r233 col / rDen col % 65536) + 1197425582525507919976478 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r243 col / rDen col % 65536) + 1154402084120300460001489 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r253 col / rDen col % 65536) + 1078979418029291748346984 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r263 col / rDen col % 65536) + 1321558139322125677643731 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r273 col / rDen col % 65536) + 1191041390847245842193045 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r283 col / rDen col % 65536) + 1107436249817027541237667 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r293 col / rDen col % 65536) + 759631940438488661098292 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r303 col / rDen col % 65536) + 1222949543139952867681816 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r313 col / rDen col % 65536) + 1114282551596377397393468 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r323 col / rDen col % 65536) + 1189154007760797401119906 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r333 col / rDen col % 65536) + 1184731963645671887392876 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r343 col / rDen col % 65536) + 1116991582786726104949088 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r353 col / rDen col % 65536) + 1165548757277444234990406 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r363 col / rDen col % 65536) + 1169090813715545512631964 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r373 col / rDen col % 65536) + 1165746823862764603304331 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r383 col / rDen col % 65536) + 1220830931372113450484351 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r393 col / rDen col % 65536) + 1195916324169323571116502 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r403 col / rDen col % 65536) + 1112619830564216446364101 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r413 col / rDen col % 65536) + 1260533927103992365485220 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r423 col / rDen col % 65536) + 1199963837951329738033791 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r433 col / rDen col % 65536) + 1200989174006959637123664 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r443 col / rDen col % 65536) + 1164661195691660466672358 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r453 col / rDen col % 65536) + 1154403702797707263729811 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r463 col / rDen col % 65536) + 850263442868338987234176 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r473 col / rDen col % 65536) + 1217014897019379335845600 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r483 col / rDen col % 65536) + 1144199363258127380851762 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176371830152322702958385527 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_362 (col : Nat) : specialized362 col = jrNat 362 col := by
  rfl

def alphaSpecial362 (b : Nat) : Nat :=
  sumNat (fun j => (specialized362 (20*b+j) - if 362 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_362 (b : Nat) : alphaPart 362 b = alphaSpecial362 b := by
  unfold alphaPart alphaSpecial362
  simp only [specialized_correct_362]

theorem alpha_part_362_0 : alphaPart 362 0 = 4726371805260199801183203 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_1 : alphaPart 362 1 = 6439752275607585725339124 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_2 : alphaPart 362 2 = 5582333121668978222635058 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_3 : alphaPart 362 3 = 6344829848017413580502894 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_4 : alphaPart 362 4 = 4977140633576455985085812 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_5 : alphaPart 362 5 = 5538991399653547147966654 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_6 : alphaPart 362 6 = 5707067463326234877808075 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_7 : alphaPart 362 7 = 4868122250170184060305146 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_8 : alphaPart 362 8 = 7622574384837880046019167 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_9 : alphaPart 362 9 = 6040639665048384160355677 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_10 : alphaPart 362 10 = 4435242884322635068815383 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_11 : alphaPart 362 11 = 5838298478373363849493295 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_12 : alphaPart 362 12 = 6124680727946309588213916 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_13 : alphaPart 362 13 = 5901831459439337701259770 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_14 : alphaPart 362 14 = 4940790033699186004003757 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_15 : alphaPart 362 15 = 4344889549729128042036656 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_16 : alphaPart 362 16 = 4741996645401663984138885 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_17 : alphaPart 362 17 = 5186674708694108501671474 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_18 : alphaPart 362 18 = 4163184980307161148735337 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_19 : alphaPart 362 19 = 4281077585098091269991248 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_20 : alphaPart 362 20 = 5192704769076859395547273 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_21 : alphaPart 362 21 = 8483308314633615954088781 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_22 : alphaPart 362 22 = 5000348142872935430353506 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_23 : alphaPart 362 23 = 4171338478734140661011793 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_24 : alphaPart 362 24 = 5390076363953057319155539 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_25 : alphaPart 362 25 = 4773420410486356397010320 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_26 : alphaPart 362 26 = 5214103937273059892293609 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_27 : alphaPart 362 27 = 5016650766495460357130874 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_28 : alphaPart 362 28 = 3809068375940029674486012 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_29 : alphaPart 362 29 = 7347132665329487581527908 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_30 : alphaPart 362 30 = 6141361683382899230069289 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_31 : alphaPart 362 31 = 4508160641723042338847796 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_32 : alphaPart 362 32 = 4797784500822066128964798 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_33 : alphaPart 362 33 = 6119002473847486123012873 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_34 : alphaPart 362 34 = 4491304274060586679064308 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_35 : alphaPart 362 35 = 5754356677732434731104854 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_36 : alphaPart 362 36 = 5857099104074757675908862 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_37 : alphaPart 362 37 = 4209364506375987582599194 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_38 : alphaPart 362 38 = 5517964801402446511187540 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_39 : alphaPart 362 39 = 5602283655057808792273258 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_40 : alphaPart 362 40 = 4840657772598284649223172 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_41 : alphaPart 362 41 = 4866760761880414580782596 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_42 : alphaPart 362 42 = 5790785062280603258390677 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_43 : alphaPart 362 43 = 5210817057183810714666558 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_44 : alphaPart 362 44 = 5779023204024168744991686 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_45 : alphaPart 362 45 = 5734705685240882945141493 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_46 : alphaPart 362 46 = 5206866046900405355925784 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_47 : alphaPart 362 47 = 6012285154136698195195340 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_48 : alphaPart 362 48 = 5124800863707914374555725 := by
  rw [alpha_special_eq_362]
  decide +kernel
theorem alpha_part_362_49 : alphaPart 362 49 = 5687700172351097659899437 := by
  rw [alpha_special_eq_362]
  decide +kernel

def alphaValues362 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4726371805260199801183203 else (if b < 2 then 6439752275607585725339124 else 5582333121668978222635058)) else (if b < 4 then 6344829848017413580502894 else (if b < 5 then 4977140633576455985085812 else 5538991399653547147966654))) else (if b < 9 then (if b < 7 then 5707067463326234877808075 else (if b < 8 then 4868122250170184060305146 else 7622574384837880046019167)) else (if b < 10 then 6040639665048384160355677 else (if b < 11 then 4435242884322635068815383 else 5838298478373363849493295)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6124680727946309588213916 else (if b < 14 then 5901831459439337701259770 else 4940790033699186004003757)) else (if b < 16 then 4344889549729128042036656 else (if b < 17 then 4741996645401663984138885 else 5186674708694108501671474))) else (if b < 21 then (if b < 19 then 4163184980307161148735337 else (if b < 20 then 4281077585098091269991248 else 5192704769076859395547273)) else (if b < 23 then (if b < 22 then 8483308314633615954088781 else 5000348142872935430353506) else (if b < 24 then 4171338478734140661011793 else 5390076363953057319155539))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4773420410486356397010320 else (if b < 27 then 5214103937273059892293609 else 5016650766495460357130874)) else (if b < 29 then 3809068375940029674486012 else (if b < 30 then 7347132665329487581527908 else 6141361683382899230069289))) else (if b < 34 then (if b < 32 then 4508160641723042338847796 else (if b < 33 then 4797784500822066128964798 else 6119002473847486123012873)) else (if b < 35 then 4491304274060586679064308 else (if b < 36 then 5754356677732434731104854 else 5857099104074757675908862)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4209364506375987582599194 else (if b < 39 then 5517964801402446511187540 else 5602283655057808792273258)) else (if b < 41 then 4840657772598284649223172 else (if b < 42 then 4866760761880414580782596 else 5790785062280603258390677))) else (if b < 46 then (if b < 44 then 5210817057183810714666558 else (if b < 45 then 5779023204024168744991686 else 5734705685240882945141493)) else (if b < 48 then (if b < 47 then 5206866046900405355925784 else 6012285154136698195195340) else (if b < 49 then 5124800863707914374555725 else 5687700172351097659899437))))))

theorem alpha_row_362 : alphaRow 362 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 362 380000000000000000000000000 alphaValues362
  · intro b
    fin_cases b
    · exact alpha_part_362_0
    · exact alpha_part_362_1
    · exact alpha_part_362_2
    · exact alpha_part_362_3
    · exact alpha_part_362_4
    · exact alpha_part_362_5
    · exact alpha_part_362_6
    · exact alpha_part_362_7
    · exact alpha_part_362_8
    · exact alpha_part_362_9
    · exact alpha_part_362_10
    · exact alpha_part_362_11
    · exact alpha_part_362_12
    · exact alpha_part_362_13
    · exact alpha_part_362_14
    · exact alpha_part_362_15
    · exact alpha_part_362_16
    · exact alpha_part_362_17
    · exact alpha_part_362_18
    · exact alpha_part_362_19
    · exact alpha_part_362_20
    · exact alpha_part_362_21
    · exact alpha_part_362_22
    · exact alpha_part_362_23
    · exact alpha_part_362_24
    · exact alpha_part_362_25
    · exact alpha_part_362_26
    · exact alpha_part_362_27
    · exact alpha_part_362_28
    · exact alpha_part_362_29
    · exact alpha_part_362_30
    · exact alpha_part_362_31
    · exact alpha_part_362_32
    · exact alpha_part_362_33
    · exact alpha_part_362_34
    · exact alpha_part_362_35
    · exact alpha_part_362_36
    · exact alpha_part_362_37
    · exact alpha_part_362_38
    · exact alpha_part_362_39
    · exact alpha_part_362_40
    · exact alpha_part_362_41
    · exact alpha_part_362_42
    · exact alpha_part_362_43
    · exact alpha_part_362_44
    · exact alpha_part_362_45
    · exact alpha_part_362_46
    · exact alpha_part_362_47
    · exact alpha_part_362_48
    · exact alpha_part_362_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
