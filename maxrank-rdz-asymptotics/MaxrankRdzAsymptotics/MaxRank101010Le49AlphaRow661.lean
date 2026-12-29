module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized661 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r6 col / rDen col % 65536) + 832917121497345934760232 * (r496 col / rDen col % 65536) + 1432005296273549000145496 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r16 col / rDen col % 65536) + 1290142746861050996778016 * (r506 col / rDen col % 65536) + 1225876500941613040576232 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r26 col / rDen col % 65536) + 1122910209265163535234697 * (r516 col / rDen col % 65536) + 1158833878846050437241313 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r36 col / rDen col % 65536) + 1451867897825153772334070 * (r526 col / rDen col % 65536) + 1065939064528551904423622 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r46 col / rDen col % 65536) + 1643943009762785901692956 * (r536 col / rDen col % 65536) + 993985153543240180956196 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r56 col / rDen col % 65536) + 1234763207749918656489604 * (r546 col / rDen col % 65536) + 1083290205002032708397152 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r66 col / rDen col % 65536) + 1295723977653612826503011 * (r556 col / rDen col % 65536) + 1175390235328798482650705 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r76 col / rDen col % 65536) + 1214205533382365269824750 * (r566 col / rDen col % 65536) + 1212037413080426191052036 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r86 col / rDen col % 65536) + 969018135497201929228266 * (r576 col / rDen col % 65536) + 1027500907707647121821876 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r96 col / rDen col % 65536) + 1205241717549311764722105 * (r586 col / rDen col % 65536) + 1199362403958578235530803 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r106 col / rDen col % 65536) + 1175599391513940459856626 * (r596 col / rDen col % 65536) + 1159172008190595007868326 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r116 col / rDen col % 65536) + 1148685209545445301998268 * (r606 col / rDen col % 65536) + 1315376380977560777740888 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r126 col / rDen col % 65536) + 1029611186825815089865226 * (r616 col / rDen col % 65536) + 1278113356374123662610886 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r136 col / rDen col % 65536) + 1253144850257840153741019 * (r626 col / rDen col % 65536) + 1419533227648620269007182 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r146 col / rDen col % 65536) + 1206549075486811194691540 * (r636 col / rDen col % 65536) + 1223867732985717890032764 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r156 col / rDen col % 65536) + 1198795863269120881660541 * (r646 col / rDen col % 65536) + 1281480795861424507276456 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r166 col / rDen col % 65536) + 1263731740571590262114476 * (r656 col / rDen col % 65536) + 1155046130030570849400910 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r176 col / rDen col % 65536) + 1415983731474392931153852 * (r666 col / rDen col % 65536) + 1089111222062484973844680 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r186 col / rDen col % 65536) + 1250071258277641684277476 * (r676 col / rDen col % 65536) + 1259760585016962143250376 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r196 col / rDen col % 65536) + 1197661352038224271678976 * (r686 col / rDen col % 65536) + 1223468483719731227514944 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r206 col / rDen col % 65536) + 1234360229270099991514214 * (r696 col / rDen col % 65536) + 1209148303887806943722359 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r216 col / rDen col % 65536) + 1232929772366243554332288 * (r706 col / rDen col % 65536) + 1155820479850847904254616 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r226 col / rDen col % 65536) + 1212003031475246766354440 * (r716 col / rDen col % 65536) + 1210122813769583109643348 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r236 col / rDen col % 65536) + 1228582934420780702951980 * (r726 col / rDen col % 65536) + 1160347692120463112407240 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r246 col / rDen col % 65536) + 1186065929427149235807346 * (r736 col / rDen col % 65536) + 1214421725163312258690682 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r256 col / rDen col % 65536) + 1280610596815941095976526 * (r746 col / rDen col % 65536) + 1192180355108241836386786 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r266 col / rDen col % 65536) + 1208385202806544809494032 * (r756 col / rDen col % 65536) + 1208996485151203751622640 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r276 col / rDen col % 65536) + 1208094442019218032453626 * (r766 col / rDen col % 65536) + 1210309775068558247280676 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r286 col / rDen col % 65536) + 1209959650871555701112119 * (r776 col / rDen col % 65536) + 1164788608537619739334891 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r296 col / rDen col % 65536) + 1241823601257293657983356 * (r786 col / rDen col % 65536) + 1186472636038623578455462 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r306 col / rDen col % 65536) + 1202481093573693112424136 * (r796 col / rDen col % 65536) + 1229450421969632466587056 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r316 col / rDen col % 65536) + 1191014236272601170746305 * (r806 col / rDen col % 65536) + 1077760808104464392332618 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r326 col / rDen col % 65536) + 1232439534602571443796484 * (r816 col / rDen col % 65536) + 1202033617155617954506104 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r336 col / rDen col % 65536) + 1404175540573722076185246 * (r826 col / rDen col % 65536) + 1078911287212505859577686 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r346 col / rDen col % 65536) + 1313367172605319573307110 * (r836 col / rDen col % 65536) + 1077078721807734343216294 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r356 col / rDen col % 65536) + 1210650277446908291519104 * (r846 col / rDen col % 65536) + 1212258488691092490868288 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r366 col / rDen col % 65536) + 984303808757634907345942 * (r856 col / rDen col % 65536) + 1151665349682968151895678 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r376 col / rDen col % 65536) + 1232990823415954880590636 * (r866 col / rDen col % 65536) + 1179464160621427913732296 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r386 col / rDen col % 65536) + 1210577881610850835931086 * (r876 col / rDen col % 65536) + 1121685912507811968215743 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r396 col / rDen col % 65536) + 1202628871432413397226200 * (r886 col / rDen col % 65536) + 1116038506448853773284276 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r406 col / rDen col % 65536) + 1187915297108378497647223 * (r896 col / rDen col % 65536) + 1216699867897529378328319 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r416 col / rDen col % 65536) + 1186154418001895489895607 * (r906 col / rDen col % 65536) + 1247318527435367415952363 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r426 col / rDen col % 65536) + 1252534180500275741165788 * (r916 col / rDen col % 65536) + 1115962408881391740807424 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r436 col / rDen col % 65536) + 1284322435388021112534936 * (r926 col / rDen col % 65536) + 1099720856345910406036116 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r446 col / rDen col % 65536) + 1520613603385139050912284 * (r936 col / rDen col % 65536) + 1021498629390483374704524 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r456 col / rDen col % 65536) + 1206081581793718581489781 * (r946 col / rDen col % 65536) + 1207820884984408373331896 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r466 col / rDen col % 65536) + 1209227798831389865773436 * (r956 col / rDen col % 65536) + 1216958043817450825874096 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r476 col / rDen col % 65536) + 1154633180635438209538724 * (r966 col / rDen col % 65536) + 1081774085179753498318995 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r486 col / rDen col % 65536) + 1187184645710308300261224 * (r976 col / rDen col % 65536) + 1139042498232230638894002 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 175279981081510758788483415 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_661 (col : Nat) : specialized661 col = jrNat 661 col := by
  rfl

def alphaSpecial661 (b : Nat) : Nat :=
  sumNat (fun j => (specialized661 (20*b+j) - if 661 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_661 (b : Nat) : alphaPart 661 b = alphaSpecial661 b := by
  unfold alphaPart alphaSpecial661
  simp only [specialized_correct_661]

theorem alpha_part_661_0 : alphaPart 661 0 = 6483215194120754198521204 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_1 : alphaPart 661 1 = 5704825533286648774541058 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_2 : alphaPart 661 2 = 4898058913095087436755385 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_3 : alphaPart 661 3 = 6722451021851872522414558 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_4 : alphaPart 661 4 = 4849415995340736769728457 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_5 : alphaPart 661 5 = 7510680105501615898882918 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_6 : alphaPart 661 6 = 5430094990754450263841604 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_7 : alphaPart 661 7 = 6912703210224253446994325 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_8 : alphaPart 661 8 = 6997950712661391715568040 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_9 : alphaPart 661 9 = 6070688118157922432861497 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_10 : alphaPart 661 10 = 6121931637083116179524301 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_11 : alphaPart 661 11 = 5257665515759096548185478 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_12 : alphaPart 661 12 = 7040216015184721889115389 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_13 : alphaPart 661 13 = 7686003579942529652625029 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_14 : alphaPart 661 14 = 8062139821817999715207163 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_15 : alphaPart 661 15 = 6140610986848357477367816 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_16 : alphaPart 661 16 = 5326282524196151152033807 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_17 : alphaPart 661 17 = 5635278969258710097723194 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_18 : alphaPart 661 18 = 6736331993849161561829512 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_19 : alphaPart 661 19 = 7165956944035878260111433 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_20 : alphaPart 661 20 = 7645255525857987177171961 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_21 : alphaPart 661 21 = 5902819271485998308286024 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_22 : alphaPart 661 22 = 5250520360447955066452785 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_23 : alphaPart 661 23 = 7404015447483273694911580 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_24 : alphaPart 661 24 = 7188058383385180739296390 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_25 : alphaPart 661 25 = 3929860334184562304996390 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_26 : alphaPart 661 26 = 6765337415974684005457149 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_27 : alphaPart 661 27 = 5446658688290478035047380 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_28 : alphaPart 661 28 = 4189462732907083019773218 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_29 : alphaPart 661 29 = 7289070241542004847898971 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_30 : alphaPart 661 30 = 5397300378784722986231961 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_31 : alphaPart 661 31 = 5093370370305348999788633 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_32 : alphaPart 661 32 = 5402595540496539313764146 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_33 : alphaPart 661 33 = 4685876315477338858945373 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_34 : alphaPart 661 34 = 6722387309589537671334048 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_35 : alphaPart 661 35 = 7197117030258136229914623 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_36 : alphaPart 661 36 = 4358873099827098240592597 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_37 : alphaPart 661 37 = 7023872701786590324983507 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_38 : alphaPart 661 38 = 5786483996569491486406891 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_39 : alphaPart 661 39 = 8164960794966567328603745 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_40 : alphaPart 661 40 = 6227699315933533892601991 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_41 : alphaPart 661 41 = 5796065962257247193545919 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_42 : alphaPart 661 42 = 5445792434057932170707036 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_43 : alphaPart 661 43 = 5547279165475454491086229 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_44 : alphaPart 661 44 = 6600350376126125142226010 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_45 : alphaPart 661 45 = 5364075909758970813646976 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_46 : alphaPart 661 46 = 6626352224510011815121611 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_47 : alphaPart 661 47 = 8725628991325980469481749 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_48 : alphaPart 661 48 = 5098661863516638913736696 := by
  rw [alpha_special_eq_661]
  decide +kernel
theorem alpha_part_661_49 : alphaPart 661 49 = 6117700082338863173831676 := by
  rw [alpha_special_eq_661]
  decide +kernel

def alphaValues661 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6483215194120754198521204 else (if b < 2 then 5704825533286648774541058 else 4898058913095087436755385)) else (if b < 4 then 6722451021851872522414558 else (if b < 5 then 4849415995340736769728457 else 7510680105501615898882918))) else (if b < 9 then (if b < 7 then 5430094990754450263841604 else (if b < 8 then 6912703210224253446994325 else 6997950712661391715568040)) else (if b < 10 then 6070688118157922432861497 else (if b < 11 then 6121931637083116179524301 else 5257665515759096548185478)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7040216015184721889115389 else (if b < 14 then 7686003579942529652625029 else 8062139821817999715207163)) else (if b < 16 then 6140610986848357477367816 else (if b < 17 then 5326282524196151152033807 else 5635278969258710097723194))) else (if b < 21 then (if b < 19 then 6736331993849161561829512 else (if b < 20 then 7165956944035878260111433 else 7645255525857987177171961)) else (if b < 23 then (if b < 22 then 5902819271485998308286024 else 5250520360447955066452785) else (if b < 24 then 7404015447483273694911580 else 7188058383385180739296390))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3929860334184562304996390 else (if b < 27 then 6765337415974684005457149 else 5446658688290478035047380)) else (if b < 29 then 4189462732907083019773218 else (if b < 30 then 7289070241542004847898971 else 5397300378784722986231961))) else (if b < 34 then (if b < 32 then 5093370370305348999788633 else (if b < 33 then 5402595540496539313764146 else 4685876315477338858945373)) else (if b < 35 then 6722387309589537671334048 else (if b < 36 then 7197117030258136229914623 else 4358873099827098240592597)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7023872701786590324983507 else (if b < 39 then 5786483996569491486406891 else 8164960794966567328603745)) else (if b < 41 then 6227699315933533892601991 else (if b < 42 then 5796065962257247193545919 else 5445792434057932170707036))) else (if b < 46 then (if b < 44 then 5547279165475454491086229 else (if b < 45 then 6600350376126125142226010 else 5364075909758970813646976)) else (if b < 48 then (if b < 47 then 6626352224510011815121611 else 8725628991325980469481749) else (if b < 49 then 5098661863516638913736696 else 6117700082338863173831676))))))

theorem alpha_row_661 : alphaRow 661 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 661 380000000000000000000000000 alphaValues661
  · intro b
    fin_cases b
    · exact alpha_part_661_0
    · exact alpha_part_661_1
    · exact alpha_part_661_2
    · exact alpha_part_661_3
    · exact alpha_part_661_4
    · exact alpha_part_661_5
    · exact alpha_part_661_6
    · exact alpha_part_661_7
    · exact alpha_part_661_8
    · exact alpha_part_661_9
    · exact alpha_part_661_10
    · exact alpha_part_661_11
    · exact alpha_part_661_12
    · exact alpha_part_661_13
    · exact alpha_part_661_14
    · exact alpha_part_661_15
    · exact alpha_part_661_16
    · exact alpha_part_661_17
    · exact alpha_part_661_18
    · exact alpha_part_661_19
    · exact alpha_part_661_20
    · exact alpha_part_661_21
    · exact alpha_part_661_22
    · exact alpha_part_661_23
    · exact alpha_part_661_24
    · exact alpha_part_661_25
    · exact alpha_part_661_26
    · exact alpha_part_661_27
    · exact alpha_part_661_28
    · exact alpha_part_661_29
    · exact alpha_part_661_30
    · exact alpha_part_661_31
    · exact alpha_part_661_32
    · exact alpha_part_661_33
    · exact alpha_part_661_34
    · exact alpha_part_661_35
    · exact alpha_part_661_36
    · exact alpha_part_661_37
    · exact alpha_part_661_38
    · exact alpha_part_661_39
    · exact alpha_part_661_40
    · exact alpha_part_661_41
    · exact alpha_part_661_42
    · exact alpha_part_661_43
    · exact alpha_part_661_44
    · exact alpha_part_661_45
    · exact alpha_part_661_46
    · exact alpha_part_661_47
    · exact alpha_part_661_48
    · exact alpha_part_661_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
