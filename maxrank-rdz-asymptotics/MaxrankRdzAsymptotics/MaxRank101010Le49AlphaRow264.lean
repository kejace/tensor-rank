module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized264 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178819018728939231827106922 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_264 (col : Nat) : specialized264 col = jrNat 264 col := by
  rfl

def alphaSpecial264 (b : Nat) : Nat :=
  sumNat (fun j => (specialized264 (20*b+j) - if 264 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_264 (b : Nat) : alphaPart 264 b = alphaSpecial264 b := by
  unfold alphaPart alphaSpecial264
  simp only [specialized_correct_264]

theorem alpha_part_264_0 : alphaPart 264 0 = 4125522183920524848140851 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_1 : alphaPart 264 1 = 3531434583056472152442172 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_2 : alphaPart 264 2 = 5289030768043392654387861 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_3 : alphaPart 264 3 = 4870595495319478255426536 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_4 : alphaPart 264 4 = 4629279254812022426288108 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_5 : alphaPart 264 5 = 4571494469491424046812657 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_6 : alphaPart 264 6 = 4340397143605957015102077 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_7 : alphaPart 264 7 = 4571600916294827479015587 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_8 : alphaPart 264 8 = 6724224368458205062732115 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_9 : alphaPart 264 9 = 4575091375750707697131369 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_10 : alphaPart 264 10 = 4621337440090557967644806 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_11 : alphaPart 264 11 = 5168457258002029493475447 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_12 : alphaPart 264 12 = 4638493181969901958212266 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_13 : alphaPart 264 13 = 4909303255585286709523857 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_14 : alphaPart 264 14 = 6238449487344500225500727 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_15 : alphaPart 264 15 = 5578522997863563978858763 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_16 : alphaPart 264 16 = 4529902303660447651582823 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_17 : alphaPart 264 17 = 5144057970852120068155306 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_18 : alphaPart 264 18 = 5636338790901067193345485 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_19 : alphaPart 264 19 = 4821652888271690072623965 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_20 : alphaPart 264 20 = 4977693998377372678316908 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_21 : alphaPart 264 21 = 6952781188552670886586385 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_22 : alphaPart 264 22 = 4453154312774435553912777 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_23 : alphaPart 264 23 = 5399619749490874220907294 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_24 : alphaPart 264 24 = 5095117836708358307253069 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_25 : alphaPart 264 25 = 7033586674191613088975841 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_26 : alphaPart 264 26 = 4132298041197272475511078 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_27 : alphaPart 264 27 = 4434678149815444392076096 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_28 : alphaPart 264 28 = 4065337067935897674966113 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_29 : alphaPart 264 29 = 6266374446681277195336671 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_30 : alphaPart 264 30 = 6369048061028992425934299 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_31 : alphaPart 264 31 = 3605139694698446928172180 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_32 : alphaPart 264 32 = 4977335094009282243375164 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_33 : alphaPart 264 33 = 4330775650206360852709645 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_34 : alphaPart 264 34 = 5448577299854233942089195 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_35 : alphaPart 264 35 = 4086666555450580384664440 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_36 : alphaPart 264 36 = 4774351375141938292425257 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_37 : alphaPart 264 37 = 5930815164054913730682543 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_38 : alphaPart 264 38 = 4556678763187730788875559 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_39 : alphaPart 264 39 = 4191044103487123044467133 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_40 : alphaPart 264 40 = 4876898866899120158122193 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_41 : alphaPart 264 41 = 2800939406570254991921732 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_42 : alphaPart 264 42 = 6130601936922703755083868 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_43 : alphaPart 264 43 = 5704575121196026935098606 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_44 : alphaPart 264 44 = 4345901302492666242335229 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_45 : alphaPart 264 45 = 3902512687220025292733025 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_46 : alphaPart 264 46 = 5500803213735293741081209 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_47 : alphaPart 264 47 = 5422895285734436886098226 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_48 : alphaPart 264 48 = 5487655531210192231403561 := by
  rw [alpha_special_eq_264]
  decide +kernel
theorem alpha_part_264_49 : alphaPart 264 49 = 4650747068234262169252626 := by
  rw [alpha_special_eq_264]
  decide +kernel

def alphaValues264 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4125522183920524848140851 else (if b < 2 then 3531434583056472152442172 else 5289030768043392654387861)) else (if b < 4 then 4870595495319478255426536 else (if b < 5 then 4629279254812022426288108 else 4571494469491424046812657))) else (if b < 9 then (if b < 7 then 4340397143605957015102077 else (if b < 8 then 4571600916294827479015587 else 6724224368458205062732115)) else (if b < 10 then 4575091375750707697131369 else (if b < 11 then 4621337440090557967644806 else 5168457258002029493475447)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4638493181969901958212266 else (if b < 14 then 4909303255585286709523857 else 6238449487344500225500727)) else (if b < 16 then 5578522997863563978858763 else (if b < 17 then 4529902303660447651582823 else 5144057970852120068155306))) else (if b < 21 then (if b < 19 then 5636338790901067193345485 else (if b < 20 then 4821652888271690072623965 else 4977693998377372678316908)) else (if b < 23 then (if b < 22 then 6952781188552670886586385 else 4453154312774435553912777) else (if b < 24 then 5399619749490874220907294 else 5095117836708358307253069))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7033586674191613088975841 else (if b < 27 then 4132298041197272475511078 else 4434678149815444392076096)) else (if b < 29 then 4065337067935897674966113 else (if b < 30 then 6266374446681277195336671 else 6369048061028992425934299))) else (if b < 34 then (if b < 32 then 3605139694698446928172180 else (if b < 33 then 4977335094009282243375164 else 4330775650206360852709645)) else (if b < 35 then 5448577299854233942089195 else (if b < 36 then 4086666555450580384664440 else 4774351375141938292425257)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5930815164054913730682543 else (if b < 39 then 4556678763187730788875559 else 4191044103487123044467133)) else (if b < 41 then 4876898866899120158122193 else (if b < 42 then 2800939406570254991921732 else 6130601936922703755083868))) else (if b < 46 then (if b < 44 then 5704575121196026935098606 else (if b < 45 then 4345901302492666242335229 else 3902512687220025292733025)) else (if b < 48 then (if b < 47 then 5500803213735293741081209 else 5422895285734436886098226) else (if b < 49 then 5487655531210192231403561 else 4650747068234262169252626))))))

theorem alpha_row_264 : alphaRow 264 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 264 380000000000000000000000000 alphaValues264
  · intro b
    fin_cases b
    · exact alpha_part_264_0
    · exact alpha_part_264_1
    · exact alpha_part_264_2
    · exact alpha_part_264_3
    · exact alpha_part_264_4
    · exact alpha_part_264_5
    · exact alpha_part_264_6
    · exact alpha_part_264_7
    · exact alpha_part_264_8
    · exact alpha_part_264_9
    · exact alpha_part_264_10
    · exact alpha_part_264_11
    · exact alpha_part_264_12
    · exact alpha_part_264_13
    · exact alpha_part_264_14
    · exact alpha_part_264_15
    · exact alpha_part_264_16
    · exact alpha_part_264_17
    · exact alpha_part_264_18
    · exact alpha_part_264_19
    · exact alpha_part_264_20
    · exact alpha_part_264_21
    · exact alpha_part_264_22
    · exact alpha_part_264_23
    · exact alpha_part_264_24
    · exact alpha_part_264_25
    · exact alpha_part_264_26
    · exact alpha_part_264_27
    · exact alpha_part_264_28
    · exact alpha_part_264_29
    · exact alpha_part_264_30
    · exact alpha_part_264_31
    · exact alpha_part_264_32
    · exact alpha_part_264_33
    · exact alpha_part_264_34
    · exact alpha_part_264_35
    · exact alpha_part_264_36
    · exact alpha_part_264_37
    · exact alpha_part_264_38
    · exact alpha_part_264_39
    · exact alpha_part_264_40
    · exact alpha_part_264_41
    · exact alpha_part_264_42
    · exact alpha_part_264_43
    · exact alpha_part_264_44
    · exact alpha_part_264_45
    · exact alpha_part_264_46
    · exact alpha_part_264_47
    · exact alpha_part_264_48
    · exact alpha_part_264_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
