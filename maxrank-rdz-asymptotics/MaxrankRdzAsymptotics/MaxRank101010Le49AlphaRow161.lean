module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized161 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177362060501232940161763031 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_161 (col : Nat) : specialized161 col = jrNat 161 col := by
  rfl

def alphaSpecial161 (b : Nat) : Nat :=
  sumNat (fun j => (specialized161 (20*b+j) - if 161 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_161 (b : Nat) : alphaPart 161 b = alphaSpecial161 b := by
  unfold alphaPart alphaSpecial161
  simp only [specialized_correct_161]

theorem alpha_part_161_0 : alphaPart 161 0 = 8270994869662500830737201 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_1 : alphaPart 161 1 = 7137177827145530508022383 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_2 : alphaPart 161 2 = 5791923301834899184868683 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_3 : alphaPart 161 3 = 6711996316501054168615696 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_4 : alphaPart 161 4 = 5870642833362734421570491 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_5 : alphaPart 161 5 = 6849506337411248423281330 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_6 : alphaPart 161 6 = 5556489571431078702189292 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_7 : alphaPart 161 7 = 5852575517696430549200370 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_8 : alphaPart 161 8 = 5528057941881765303103928 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_9 : alphaPart 161 9 = 6099111415764839342005393 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_10 : alphaPart 161 10 = 7254359138017233734294123 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_11 : alphaPart 161 11 = 6817819195042688637717122 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_12 : alphaPart 161 12 = 7483868971110634188686148 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_13 : alphaPart 161 13 = 6419060210093496432799241 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_14 : alphaPart 161 14 = 8082434177433988471266964 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_15 : alphaPart 161 15 = 7496197129618305841765223 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_16 : alphaPart 161 16 = 7744951336736205954320473 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_17 : alphaPart 161 17 = 5770213759067604500488853 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_18 : alphaPart 161 18 = 5942836492800458222756198 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_19 : alphaPart 161 19 = 7624872997070646023236202 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_20 : alphaPart 161 20 = 7205996077399789598333909 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_21 : alphaPart 161 21 = 6108615656412928046971799 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_22 : alphaPart 161 22 = 5363333883261029123730419 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_23 : alphaPart 161 23 = 5046329712198723854984656 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_24 : alphaPart 161 24 = 5527974852551247893177763 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_25 : alphaPart 161 25 = 6023626198580364901352697 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_26 : alphaPart 161 26 = 5090802444443427174398139 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_27 : alphaPart 161 27 = 6346475582304701666420862 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_28 : alphaPart 161 28 = 5600530478990532557094832 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_29 : alphaPart 161 29 = 6815285509637984601586903 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_30 : alphaPart 161 30 = 4313840804338878017170255 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_31 : alphaPart 161 31 = 6311843768686643438456936 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_32 : alphaPart 161 32 = 6031504855194108436836452 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_33 : alphaPart 161 33 = 5565287292058870858152847 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_34 : alphaPart 161 34 = 8089991739773225208095615 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_35 : alphaPart 161 35 = 5589126499220171989912243 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_36 : alphaPart 161 36 = 8524529516339703175786701 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_37 : alphaPart 161 37 = 6111660956981694125106981 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_38 : alphaPart 161 38 = 5662134867250981183612725 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_39 : alphaPart 161 39 = 8047773076760606435346764 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_40 : alphaPart 161 40 = 4122724625148505522228843 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_41 : alphaPart 161 41 = 7927565580998833010623257 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_42 : alphaPart 161 42 = 8552882081317899646941370 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_43 : alphaPart 161 43 = 5984752020112163797765113 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_44 : alphaPart 161 44 = 5715649752053133264514828 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_45 : alphaPart 161 45 = 6411334898517482231232572 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_46 : alphaPart 161 46 = 5100457756439222672321447 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_47 : alphaPart 161 47 = 9191979204667766866552399 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_48 : alphaPart 161 48 = 8069262173230504862284417 := by
  rw [alpha_special_eq_161]
  decide +kernel
theorem alpha_part_161_49 : alphaPart 161 49 = 7207534145109315349745762 := by
  rw [alpha_special_eq_161]
  decide +kernel

def alphaValues161 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8270994869662500830737201 else (if b < 2 then 7137177827145530508022383 else 5791923301834899184868683)) else (if b < 4 then 6711996316501054168615696 else (if b < 5 then 5870642833362734421570491 else 6849506337411248423281330))) else (if b < 9 then (if b < 7 then 5556489571431078702189292 else (if b < 8 then 5852575517696430549200370 else 5528057941881765303103928)) else (if b < 10 then 6099111415764839342005393 else (if b < 11 then 7254359138017233734294123 else 6817819195042688637717122)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7483868971110634188686148 else (if b < 14 then 6419060210093496432799241 else 8082434177433988471266964)) else (if b < 16 then 7496197129618305841765223 else (if b < 17 then 7744951336736205954320473 else 5770213759067604500488853))) else (if b < 21 then (if b < 19 then 5942836492800458222756198 else (if b < 20 then 7624872997070646023236202 else 7205996077399789598333909)) else (if b < 23 then (if b < 22 then 6108615656412928046971799 else 5363333883261029123730419) else (if b < 24 then 5046329712198723854984656 else 5527974852551247893177763))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6023626198580364901352697 else (if b < 27 then 5090802444443427174398139 else 6346475582304701666420862)) else (if b < 29 then 5600530478990532557094832 else (if b < 30 then 6815285509637984601586903 else 4313840804338878017170255))) else (if b < 34 then (if b < 32 then 6311843768686643438456936 else (if b < 33 then 6031504855194108436836452 else 5565287292058870858152847)) else (if b < 35 then 8089991739773225208095615 else (if b < 36 then 5589126499220171989912243 else 8524529516339703175786701)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6111660956981694125106981 else (if b < 39 then 5662134867250981183612725 else 8047773076760606435346764)) else (if b < 41 then 4122724625148505522228843 else (if b < 42 then 7927565580998833010623257 else 8552882081317899646941370))) else (if b < 46 then (if b < 44 then 5984752020112163797765113 else (if b < 45 then 5715649752053133264514828 else 6411334898517482231232572)) else (if b < 48 then (if b < 47 then 5100457756439222672321447 else 9191979204667766866552399) else (if b < 49 then 8069262173230504862284417 else 7207534145109315349745762))))))

theorem alpha_row_161 : alphaRow 161 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 161 380000000000000000000000000 alphaValues161
  · intro b
    fin_cases b
    · exact alpha_part_161_0
    · exact alpha_part_161_1
    · exact alpha_part_161_2
    · exact alpha_part_161_3
    · exact alpha_part_161_4
    · exact alpha_part_161_5
    · exact alpha_part_161_6
    · exact alpha_part_161_7
    · exact alpha_part_161_8
    · exact alpha_part_161_9
    · exact alpha_part_161_10
    · exact alpha_part_161_11
    · exact alpha_part_161_12
    · exact alpha_part_161_13
    · exact alpha_part_161_14
    · exact alpha_part_161_15
    · exact alpha_part_161_16
    · exact alpha_part_161_17
    · exact alpha_part_161_18
    · exact alpha_part_161_19
    · exact alpha_part_161_20
    · exact alpha_part_161_21
    · exact alpha_part_161_22
    · exact alpha_part_161_23
    · exact alpha_part_161_24
    · exact alpha_part_161_25
    · exact alpha_part_161_26
    · exact alpha_part_161_27
    · exact alpha_part_161_28
    · exact alpha_part_161_29
    · exact alpha_part_161_30
    · exact alpha_part_161_31
    · exact alpha_part_161_32
    · exact alpha_part_161_33
    · exact alpha_part_161_34
    · exact alpha_part_161_35
    · exact alpha_part_161_36
    · exact alpha_part_161_37
    · exact alpha_part_161_38
    · exact alpha_part_161_39
    · exact alpha_part_161_40
    · exact alpha_part_161_41
    · exact alpha_part_161_42
    · exact alpha_part_161_43
    · exact alpha_part_161_44
    · exact alpha_part_161_45
    · exact alpha_part_161_46
    · exact alpha_part_161_47
    · exact alpha_part_161_48
    · exact alpha_part_161_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
