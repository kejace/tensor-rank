module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized262 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178411933609378490371145074 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_262 (col : Nat) : specialized262 col = jrNat 262 col := by
  rfl

def alphaSpecial262 (b : Nat) : Nat :=
  sumNat (fun j => (specialized262 (20*b+j) - if 262 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_262 (b : Nat) : alphaPart 262 b = alphaSpecial262 b := by
  unfold alphaPart alphaSpecial262
  simp only [specialized_correct_262]

theorem alpha_part_262_0 : alphaPart 262 0 = 3805563024101483941682705 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_1 : alphaPart 262 1 = 4508066820451919992175799 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_2 : alphaPart 262 2 = 4276016708037841926971238 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_3 : alphaPart 262 3 = 5757354601109638652655697 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_4 : alphaPart 262 4 = 3792136707465498699277548 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_5 : alphaPart 262 5 = 5904700249802508884628939 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_6 : alphaPart 262 6 = 3914555208051460067137596 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_7 : alphaPart 262 7 = 4986080064961974873719804 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_8 : alphaPart 262 8 = 5002785720550249284658396 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_9 : alphaPart 262 9 = 5438098326383059623047151 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_10 : alphaPart 262 10 = 4038277942347736979393340 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_11 : alphaPart 262 11 = 3731509849512329398059367 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_12 : alphaPart 262 12 = 3496202310100574273468216 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_13 : alphaPart 262 13 = 4956501560186062297008906 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_14 : alphaPart 262 14 = 4194910203962017261340247 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_15 : alphaPart 262 15 = 5137899841531129435961857 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_16 : alphaPart 262 16 = 3388387816703270365187425 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_17 : alphaPart 262 17 = 4121465558098479395407560 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_18 : alphaPart 262 18 = 4662149219198666022839733 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_19 : alphaPart 262 19 = 3848478641015694150382819 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_20 : alphaPart 262 20 = 5326746967169858279608958 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_21 : alphaPart 262 21 = 5620632309364321805728076 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_22 : alphaPart 262 22 = 5104166960173428170481252 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_23 : alphaPart 262 23 = 6614683150755251994267684 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_24 : alphaPart 262 24 = 4571928859811437438217139 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_25 : alphaPart 262 25 = 5954466343267319176127006 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_26 : alphaPart 262 26 = 5514388174141732676470421 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_27 : alphaPart 262 27 = 4049520958423798383872845 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_28 : alphaPart 262 28 = 4778715842098281391281343 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_29 : alphaPart 262 29 = 4840553270086338065764191 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_30 : alphaPart 262 30 = 4343654938123382239570559 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_31 : alphaPart 262 31 = 5192719803686472309011187 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_32 : alphaPart 262 32 = 5323374342274759116289292 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_33 : alphaPart 262 33 = 3920865878274112012283890 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_34 : alphaPart 262 34 = 4902951167563354162674384 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_35 : alphaPart 262 35 = 4775440322788068418528042 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_36 : alphaPart 262 36 = 5382161353923703391760828 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_37 : alphaPart 262 37 = 3624572502330885653409154 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_38 : alphaPart 262 38 = 4354494460638051104742154 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_39 : alphaPart 262 39 = 4055485577995310156979638 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_40 : alphaPart 262 40 = 3202440280385985039950195 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_41 : alphaPart 262 41 = 5180197612317887292400289 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_42 : alphaPart 262 42 = 4551770164246038569628440 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_43 : alphaPart 262 43 = 4211192642052106899387394 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_44 : alphaPart 262 44 = 3621982871457469010554497 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_45 : alphaPart 262 45 = 5080592129471039230970064 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_46 : alphaPart 262 46 = 4157460310774327580455534 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_47 : alphaPart 262 47 = 5344405853413520255596495 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_48 : alphaPart 262 48 = 5844382888642452210272875 := by
  rw [alpha_special_eq_262]
  decide +kernel
theorem alpha_part_262_49 : alphaPart 262 49 = 4481160884326133032913596 := by
  rw [alpha_special_eq_262]
  decide +kernel

def alphaValues262 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3805563024101483941682705 else (if b < 2 then 4508066820451919992175799 else 4276016708037841926971238)) else (if b < 4 then 5757354601109638652655697 else (if b < 5 then 3792136707465498699277548 else 5904700249802508884628939))) else (if b < 9 then (if b < 7 then 3914555208051460067137596 else (if b < 8 then 4986080064961974873719804 else 5002785720550249284658396)) else (if b < 10 then 5438098326383059623047151 else (if b < 11 then 4038277942347736979393340 else 3731509849512329398059367)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3496202310100574273468216 else (if b < 14 then 4956501560186062297008906 else 4194910203962017261340247)) else (if b < 16 then 5137899841531129435961857 else (if b < 17 then 3388387816703270365187425 else 4121465558098479395407560))) else (if b < 21 then (if b < 19 then 4662149219198666022839733 else (if b < 20 then 3848478641015694150382819 else 5326746967169858279608958)) else (if b < 23 then (if b < 22 then 5620632309364321805728076 else 5104166960173428170481252) else (if b < 24 then 6614683150755251994267684 else 4571928859811437438217139))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5954466343267319176127006 else (if b < 27 then 5514388174141732676470421 else 4049520958423798383872845)) else (if b < 29 then 4778715842098281391281343 else (if b < 30 then 4840553270086338065764191 else 4343654938123382239570559))) else (if b < 34 then (if b < 32 then 5192719803686472309011187 else (if b < 33 then 5323374342274759116289292 else 3920865878274112012283890)) else (if b < 35 then 4902951167563354162674384 else (if b < 36 then 4775440322788068418528042 else 5382161353923703391760828)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3624572502330885653409154 else (if b < 39 then 4354494460638051104742154 else 4055485577995310156979638)) else (if b < 41 then 3202440280385985039950195 else (if b < 42 then 5180197612317887292400289 else 4551770164246038569628440))) else (if b < 46 then (if b < 44 then 4211192642052106899387394 else (if b < 45 then 3621982871457469010554497 else 5080592129471039230970064)) else (if b < 48 then (if b < 47 then 4157460310774327580455534 else 5344405853413520255596495) else (if b < 49 then 5844382888642452210272875 else 4481160884326133032913596))))))

theorem alpha_row_262 : alphaRow 262 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 262 380000000000000000000000000 alphaValues262
  · intro b
    fin_cases b
    · exact alpha_part_262_0
    · exact alpha_part_262_1
    · exact alpha_part_262_2
    · exact alpha_part_262_3
    · exact alpha_part_262_4
    · exact alpha_part_262_5
    · exact alpha_part_262_6
    · exact alpha_part_262_7
    · exact alpha_part_262_8
    · exact alpha_part_262_9
    · exact alpha_part_262_10
    · exact alpha_part_262_11
    · exact alpha_part_262_12
    · exact alpha_part_262_13
    · exact alpha_part_262_14
    · exact alpha_part_262_15
    · exact alpha_part_262_16
    · exact alpha_part_262_17
    · exact alpha_part_262_18
    · exact alpha_part_262_19
    · exact alpha_part_262_20
    · exact alpha_part_262_21
    · exact alpha_part_262_22
    · exact alpha_part_262_23
    · exact alpha_part_262_24
    · exact alpha_part_262_25
    · exact alpha_part_262_26
    · exact alpha_part_262_27
    · exact alpha_part_262_28
    · exact alpha_part_262_29
    · exact alpha_part_262_30
    · exact alpha_part_262_31
    · exact alpha_part_262_32
    · exact alpha_part_262_33
    · exact alpha_part_262_34
    · exact alpha_part_262_35
    · exact alpha_part_262_36
    · exact alpha_part_262_37
    · exact alpha_part_262_38
    · exact alpha_part_262_39
    · exact alpha_part_262_40
    · exact alpha_part_262_41
    · exact alpha_part_262_42
    · exact alpha_part_262_43
    · exact alpha_part_262_44
    · exact alpha_part_262_45
    · exact alpha_part_262_46
    · exact alpha_part_262_47
    · exact alpha_part_262_48
    · exact alpha_part_262_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
