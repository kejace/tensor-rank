module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized261 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176781508625305101408193781 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_261 (col : Nat) : specialized261 col = jrNat 261 col := by
  rfl

def alphaSpecial261 (b : Nat) : Nat :=
  sumNat (fun j => (specialized261 (20*b+j) - if 261 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_261 (b : Nat) : alphaPart 261 b = alphaSpecial261 b := by
  unfold alphaPart alphaSpecial261
  simp only [specialized_correct_261]

theorem alpha_part_261_0 : alphaPart 261 0 = 5437124069544065781569652 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_1 : alphaPart 261 1 = 4941417501558916495007704 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_2 : alphaPart 261 2 = 4656668174566753323222813 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_3 : alphaPart 261 3 = 4873995010910625538751144 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_4 : alphaPart 261 4 = 6737513191564788148999897 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_5 : alphaPart 261 5 = 4175415627673269702257388 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_6 : alphaPart 261 6 = 5183611026440568648674822 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_7 : alphaPart 261 7 = 4166345883493626928404739 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_8 : alphaPart 261 8 = 6039731798830077275206477 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_9 : alphaPart 261 9 = 5387138277208088768126310 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_10 : alphaPart 261 10 = 5781327750223607308441315 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_11 : alphaPart 261 11 = 5513034828372433550821541 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_12 : alphaPart 261 12 = 4620547401437799015851511 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_13 : alphaPart 261 13 = 3708636408841439391384815 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_14 : alphaPart 261 14 = 6772125515689685376224891 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_15 : alphaPart 261 15 = 6437047049599779849596852 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_16 : alphaPart 261 16 = 5949140012793361808558215 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_17 : alphaPart 261 17 = 4374545163488401181106125 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_18 : alphaPart 261 18 = 5588916959740046918726670 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_19 : alphaPart 261 19 = 4440475517527449901869337 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_20 : alphaPart 261 20 = 3377068976776803976685752 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_21 : alphaPart 261 21 = 3934179199752291099523808 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_22 : alphaPart 261 22 = 4233555965067619593693809 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_23 : alphaPart 261 23 = 5561237262657519240564781 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_24 : alphaPart 261 24 = 7148467754595349648961060 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_25 : alphaPart 261 25 = 7021463601558501809557016 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_26 : alphaPart 261 26 = 4989100736745857624207749 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_27 : alphaPart 261 27 = 5715812980993831689428044 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_28 : alphaPart 261 28 = 5192893106573174262585312 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_29 : alphaPart 261 29 = 5833542791498053529370577 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_30 : alphaPart 261 30 = 4538086870301205821938064 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_31 : alphaPart 261 31 = 3653905057829672358964380 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_32 : alphaPart 261 32 = 4953277961081018923192300 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_33 : alphaPart 261 33 = 4279050982811069200514551 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_34 : alphaPart 261 34 = 4279819947521719745677208 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_35 : alphaPart 261 35 = 4716693240564058145132785 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_36 : alphaPart 261 36 = 4733012774397882479301736 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_37 : alphaPart 261 37 = 6115325977645202641947739 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_38 : alphaPart 261 38 = 7786384502523062300185755 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_39 : alphaPart 261 39 = 5364078822845855899933817 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_40 : alphaPart 261 40 = 5289710185450393078542757 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_41 : alphaPart 261 41 = 5434756772178079934613909 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_42 : alphaPart 261 42 = 5279472088689653663277209 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_43 : alphaPart 261 43 = 6081814562325574138149309 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_44 : alphaPart 261 44 = 4236831783914363502177839 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_45 : alphaPart 261 45 = 5675079758917341965018905 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_46 : alphaPart 261 46 = 4015960906753180331200906 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_47 : alphaPart 261 47 = 5329730468638227995371967 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_48 : alphaPart 261 48 = 5374267166103960812059303 := by
  rw [alpha_special_eq_261]
  decide +kernel
theorem alpha_part_261_49 : alphaPart 261 49 = 5786928082544173081412362 := by
  rw [alpha_special_eq_261]
  decide +kernel

def alphaValues261 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5437124069544065781569652 else (if b < 2 then 4941417501558916495007704 else 4656668174566753323222813)) else (if b < 4 then 4873995010910625538751144 else (if b < 5 then 6737513191564788148999897 else 4175415627673269702257388))) else (if b < 9 then (if b < 7 then 5183611026440568648674822 else (if b < 8 then 4166345883493626928404739 else 6039731798830077275206477)) else (if b < 10 then 5387138277208088768126310 else (if b < 11 then 5781327750223607308441315 else 5513034828372433550821541)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4620547401437799015851511 else (if b < 14 then 3708636408841439391384815 else 6772125515689685376224891)) else (if b < 16 then 6437047049599779849596852 else (if b < 17 then 5949140012793361808558215 else 4374545163488401181106125))) else (if b < 21 then (if b < 19 then 5588916959740046918726670 else (if b < 20 then 4440475517527449901869337 else 3377068976776803976685752)) else (if b < 23 then (if b < 22 then 3934179199752291099523808 else 4233555965067619593693809) else (if b < 24 then 5561237262657519240564781 else 7148467754595349648961060))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7021463601558501809557016 else (if b < 27 then 4989100736745857624207749 else 5715812980993831689428044)) else (if b < 29 then 5192893106573174262585312 else (if b < 30 then 5833542791498053529370577 else 4538086870301205821938064))) else (if b < 34 then (if b < 32 then 3653905057829672358964380 else (if b < 33 then 4953277961081018923192300 else 4279050982811069200514551)) else (if b < 35 then 4279819947521719745677208 else (if b < 36 then 4716693240564058145132785 else 4733012774397882479301736)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6115325977645202641947739 else (if b < 39 then 7786384502523062300185755 else 5364078822845855899933817)) else (if b < 41 then 5289710185450393078542757 else (if b < 42 then 5434756772178079934613909 else 5279472088689653663277209))) else (if b < 46 then (if b < 44 then 6081814562325574138149309 else (if b < 45 then 4236831783914363502177839 else 5675079758917341965018905)) else (if b < 48 then (if b < 47 then 4015960906753180331200906 else 5329730468638227995371967) else (if b < 49 then 5374267166103960812059303 else 5786928082544173081412362))))))

theorem alpha_row_261 : alphaRow 261 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 261 380000000000000000000000000 alphaValues261
  · intro b
    fin_cases b
    · exact alpha_part_261_0
    · exact alpha_part_261_1
    · exact alpha_part_261_2
    · exact alpha_part_261_3
    · exact alpha_part_261_4
    · exact alpha_part_261_5
    · exact alpha_part_261_6
    · exact alpha_part_261_7
    · exact alpha_part_261_8
    · exact alpha_part_261_9
    · exact alpha_part_261_10
    · exact alpha_part_261_11
    · exact alpha_part_261_12
    · exact alpha_part_261_13
    · exact alpha_part_261_14
    · exact alpha_part_261_15
    · exact alpha_part_261_16
    · exact alpha_part_261_17
    · exact alpha_part_261_18
    · exact alpha_part_261_19
    · exact alpha_part_261_20
    · exact alpha_part_261_21
    · exact alpha_part_261_22
    · exact alpha_part_261_23
    · exact alpha_part_261_24
    · exact alpha_part_261_25
    · exact alpha_part_261_26
    · exact alpha_part_261_27
    · exact alpha_part_261_28
    · exact alpha_part_261_29
    · exact alpha_part_261_30
    · exact alpha_part_261_31
    · exact alpha_part_261_32
    · exact alpha_part_261_33
    · exact alpha_part_261_34
    · exact alpha_part_261_35
    · exact alpha_part_261_36
    · exact alpha_part_261_37
    · exact alpha_part_261_38
    · exact alpha_part_261_39
    · exact alpha_part_261_40
    · exact alpha_part_261_41
    · exact alpha_part_261_42
    · exact alpha_part_261_43
    · exact alpha_part_261_44
    · exact alpha_part_261_45
    · exact alpha_part_261_46
    · exact alpha_part_261_47
    · exact alpha_part_261_48
    · exact alpha_part_261_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
