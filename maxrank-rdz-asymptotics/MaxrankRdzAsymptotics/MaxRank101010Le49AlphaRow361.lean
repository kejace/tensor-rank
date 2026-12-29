module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized361 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r3 col / rDen col % 65536) + 1379056963808228477446368 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r13 col / rDen col % 65536) + 1227138793283543983785016 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r23 col / rDen col % 65536) + 1141176401829431622428314 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r33 col / rDen col % 65536) + 1281625854722828594056765 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r43 col / rDen col % 65536) + 1187979794815987702426087 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r53 col / rDen col % 65536) + 1183834615245016229158126 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r63 col / rDen col % 65536) + 977252898335850229983616 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r73 col / rDen col % 65536) + 1157445460644638451893883 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r83 col / rDen col % 65536) + 1375227529427116076539991 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r93 col / rDen col % 65536) + 1230825976337912309835982 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r103 col / rDen col % 65536) + 1114088695067385030309244 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r113 col / rDen col % 65536) + 1149491573861756218198229 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r123 col / rDen col % 65536) + 1130488916420882799162351 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r133 col / rDen col % 65536) + 1181616567918478963343979 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r143 col / rDen col % 65536) + 1210693865285888575162348 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r153 col / rDen col % 65536) + 1174781806053820699153909 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r163 col / rDen col % 65536) + 1115046102082882837985176 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r173 col / rDen col % 65536) + 1298211941496249003715311 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r183 col / rDen col % 65536) + 1185131363303202095785844 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r193 col / rDen col % 65536) + 1205293575980329865977376 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r203 col / rDen col % 65536) + 1320392099046795494652010 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r213 col / rDen col % 65536) + 1240374719563327350581344 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r223 col / rDen col % 65536) + 1201255969849628862634532 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r233 col / rDen col % 65536) + 1205960077638527332968628 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r243 col / rDen col % 65536) + 1269361879883250580363261 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r253 col / rDen col % 65536) + 1133665822671949207762456 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r263 col / rDen col % 65536) + 1227290355532663845288688 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r273 col / rDen col % 65536) + 1206719841037939487030685 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r283 col / rDen col % 65536) + 1211970729029357227412959 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r293 col / rDen col % 65536) + 1273699186961187356816016 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r303 col / rDen col % 65536) + 1201541977334189391448450 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r313 col / rDen col % 65536) + 1222511250123487509737228 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r323 col / rDen col % 65536) + 1190207361888254353036306 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r333 col / rDen col % 65536) + 1268041530245208091007835 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r343 col / rDen col % 65536) + 1085662393506364871777398 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r353 col / rDen col % 65536) + 1206714544471097003504350 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r363 col / rDen col % 65536) + 1172598835345821263165612 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r373 col / rDen col % 65536) + 1191170494758663450495661 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r383 col / rDen col % 65536) + 1206080732837410710729166 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r393 col / rDen col % 65536) + 1216115597205729144420904 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r403 col / rDen col % 65536) + 1375120680470479090248901 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r413 col / rDen col % 65536) + 1233068012650314401516105 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r423 col / rDen col % 65536) + 1218982233036449934460191 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r433 col / rDen col % 65536) + 1254719603213556732738872 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r443 col / rDen col % 65536) + 1169693975391016613455333 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r453 col / rDen col % 65536) + 1199408032600036252582117 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r463 col / rDen col % 65536) + 1206995028006961659205829 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r473 col / rDen col % 65536) + 1230024983053903694532832 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r483 col / rDen col % 65536) + 1307874458565623613496584 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176898284636146121022215388 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_361 (col : Nat) : specialized361 col = jrNat 361 col := by
  rfl

def alphaSpecial361 (b : Nat) : Nat :=
  sumNat (fun j => (specialized361 (20*b+j) - if 361 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_361 (b : Nat) : alphaPart 361 b = alphaSpecial361 b := by
  unfold alphaPart alphaSpecial361
  simp only [specialized_correct_361]

theorem alpha_part_361_0 : alphaPart 361 0 = 6355633902818716421779887 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_1 : alphaPart 361 1 = 5061174649344374478474173 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_2 : alphaPart 361 2 = 3363570741202136083358486 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_3 : alphaPart 361 3 = 3490548806924691424080596 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_4 : alphaPart 361 4 = 7126584081686247208860453 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_5 : alphaPart 361 5 = 3691574987537436814459856 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_6 : alphaPart 361 6 = 4314158149273191949681150 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_7 : alphaPart 361 7 = 4453217739669616579746253 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_8 : alphaPart 361 8 = 5532592676093878365568164 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_9 : alphaPart 361 9 = 4994772641650221413465328 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_10 : alphaPart 361 10 = 4517441277269850328959255 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_11 : alphaPart 361 11 = 6251798224664208817241322 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_12 : alphaPart 361 12 = 5163767582770357748434854 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_13 : alphaPart 361 13 = 5445877443987308807847306 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_14 : alphaPart 361 14 = 5513517696386717930473063 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_15 : alphaPart 361 15 = 4807163503534457227117404 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_16 : alphaPart 361 16 = 4999852773153877206890720 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_17 : alphaPart 361 17 = 5434677921312681183361780 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_18 : alphaPart 361 18 = 5917105431168085836168916 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_19 : alphaPart 361 19 = 5029117655219934748668173 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_20 : alphaPart 361 20 = 4068785491230667318577424 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_21 : alphaPart 361 21 = 4614412775233116954073713 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_22 : alphaPart 361 22 = 6404969388461203131039019 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_23 : alphaPart 361 23 = 4153904544511344703231004 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_24 : alphaPart 361 24 = 5212509311188532261745672 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_25 : alphaPart 361 25 = 4817149053562069752681577 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_26 : alphaPart 361 26 = 4080136760897913190597576 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_27 : alphaPart 361 27 = 3760432576878923922681060 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_28 : alphaPart 361 28 = 5383291249637736964273623 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_29 : alphaPart 361 29 = 5869954927923731468906350 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_30 : alphaPart 361 30 = 3860891902381668354773440 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_31 : alphaPart 361 31 = 5024796148060501689303875 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_32 : alphaPart 361 32 = 5034894773963365348922860 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_33 : alphaPart 361 33 = 4421343319984085937612199 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_34 : alphaPart 361 34 = 4948706927549800932965717 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_35 : alphaPart 361 35 = 4542263185765884187825565 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_36 : alphaPart 361 36 = 4856185047050000829727791 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_37 : alphaPart 361 37 = 3893846480003118449052949 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_38 : alphaPart 361 38 = 5663307294574484531817234 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_39 : alphaPart 361 39 = 3641120643286283189537024 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_40 : alphaPart 361 40 = 5013674206425708603051412 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_41 : alphaPart 361 41 = 3677915961360465320231113 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_42 : alphaPart 361 42 = 3737287980897589460520827 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_43 : alphaPart 361 43 = 5169651671541280030333753 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_44 : alphaPart 361 44 = 3372641220350643062259776 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_45 : alphaPart 361 45 = 3991161655057855445706696 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_46 : alphaPart 361 46 = 5591820634891303585196581 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_47 : alphaPart 361 47 = 4584444481933832510338225 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_48 : alphaPart 361 48 = 4988587683309939704266246 := by
  rw [alpha_special_eq_361]
  decide +kernel
theorem alpha_part_361_49 : alphaPart 361 49 = 6495073133499405534767355 := by
  rw [alpha_special_eq_361]
  decide +kernel

def alphaValues361 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6355633902818716421779887 else (if b < 2 then 5061174649344374478474173 else 3363570741202136083358486)) else (if b < 4 then 3490548806924691424080596 else (if b < 5 then 7126584081686247208860453 else 3691574987537436814459856))) else (if b < 9 then (if b < 7 then 4314158149273191949681150 else (if b < 8 then 4453217739669616579746253 else 5532592676093878365568164)) else (if b < 10 then 4994772641650221413465328 else (if b < 11 then 4517441277269850328959255 else 6251798224664208817241322)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5163767582770357748434854 else (if b < 14 then 5445877443987308807847306 else 5513517696386717930473063)) else (if b < 16 then 4807163503534457227117404 else (if b < 17 then 4999852773153877206890720 else 5434677921312681183361780))) else (if b < 21 then (if b < 19 then 5917105431168085836168916 else (if b < 20 then 5029117655219934748668173 else 4068785491230667318577424)) else (if b < 23 then (if b < 22 then 4614412775233116954073713 else 6404969388461203131039019) else (if b < 24 then 4153904544511344703231004 else 5212509311188532261745672))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4817149053562069752681577 else (if b < 27 then 4080136760897913190597576 else 3760432576878923922681060)) else (if b < 29 then 5383291249637736964273623 else (if b < 30 then 5869954927923731468906350 else 3860891902381668354773440))) else (if b < 34 then (if b < 32 then 5024796148060501689303875 else (if b < 33 then 5034894773963365348922860 else 4421343319984085937612199)) else (if b < 35 then 4948706927549800932965717 else (if b < 36 then 4542263185765884187825565 else 4856185047050000829727791)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3893846480003118449052949 else (if b < 39 then 5663307294574484531817234 else 3641120643286283189537024)) else (if b < 41 then 5013674206425708603051412 else (if b < 42 then 3677915961360465320231113 else 3737287980897589460520827))) else (if b < 46 then (if b < 44 then 5169651671541280030333753 else (if b < 45 then 3372641220350643062259776 else 3991161655057855445706696)) else (if b < 48 then (if b < 47 then 5591820634891303585196581 else 4584444481933832510338225) else (if b < 49 then 4988587683309939704266246 else 6495073133499405534767355))))))

theorem alpha_row_361 : alphaRow 361 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 361 380000000000000000000000000 alphaValues361
  · intro b
    fin_cases b
    · exact alpha_part_361_0
    · exact alpha_part_361_1
    · exact alpha_part_361_2
    · exact alpha_part_361_3
    · exact alpha_part_361_4
    · exact alpha_part_361_5
    · exact alpha_part_361_6
    · exact alpha_part_361_7
    · exact alpha_part_361_8
    · exact alpha_part_361_9
    · exact alpha_part_361_10
    · exact alpha_part_361_11
    · exact alpha_part_361_12
    · exact alpha_part_361_13
    · exact alpha_part_361_14
    · exact alpha_part_361_15
    · exact alpha_part_361_16
    · exact alpha_part_361_17
    · exact alpha_part_361_18
    · exact alpha_part_361_19
    · exact alpha_part_361_20
    · exact alpha_part_361_21
    · exact alpha_part_361_22
    · exact alpha_part_361_23
    · exact alpha_part_361_24
    · exact alpha_part_361_25
    · exact alpha_part_361_26
    · exact alpha_part_361_27
    · exact alpha_part_361_28
    · exact alpha_part_361_29
    · exact alpha_part_361_30
    · exact alpha_part_361_31
    · exact alpha_part_361_32
    · exact alpha_part_361_33
    · exact alpha_part_361_34
    · exact alpha_part_361_35
    · exact alpha_part_361_36
    · exact alpha_part_361_37
    · exact alpha_part_361_38
    · exact alpha_part_361_39
    · exact alpha_part_361_40
    · exact alpha_part_361_41
    · exact alpha_part_361_42
    · exact alpha_part_361_43
    · exact alpha_part_361_44
    · exact alpha_part_361_45
    · exact alpha_part_361_46
    · exact alpha_part_361_47
    · exact alpha_part_361_48
    · exact alpha_part_361_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
