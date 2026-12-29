module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized486 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r4 col / rDen col % 65536) + 1212835787524912890791676 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r14 col / rDen col % 65536) + 1242223319200769870913715 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r24 col / rDen col % 65536) + 1130940572734001478305320 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r34 col / rDen col % 65536) + 1195547031800476093915926 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r44 col / rDen col % 65536) + 1190586179518215552582266 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r54 col / rDen col % 65536) + 1162076904228842484688429 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r64 col / rDen col % 65536) + 1214669905915464687169408 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r74 col / rDen col % 65536) + 1205494099507846262411194 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r84 col / rDen col % 65536) + 1220380392180446908087285 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r94 col / rDen col % 65536) + 1450427507748136783404718 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r104 col / rDen col % 65536) + 988584540850394451836888 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r114 col / rDen col % 65536) + 1129498955936758929366968 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r124 col / rDen col % 65536) + 1257789880304375938314467 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r134 col / rDen col % 65536) + 1193605913186009640586498 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r144 col / rDen col % 65536) + 1087241675513192201107426 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r154 col / rDen col % 65536) + 1143678743505173897682980 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r164 col / rDen col % 65536) + 1189384288474800252488920 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r174 col / rDen col % 65536) + 1054940580970282919299786 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r184 col / rDen col % 65536) + 1221257304949892020127716 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r194 col / rDen col % 65536) + 1119894337553291262357276 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r204 col / rDen col % 65536) + 1173546613986647498968720 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r214 col / rDen col % 65536) + 1207912393539253324727762 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r224 col / rDen col % 65536) + 1246556518223162960644294 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r234 col / rDen col % 65536) + 1303062555373780719314398 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r244 col / rDen col % 65536) + 1206842340777244804788230 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r254 col / rDen col % 65536) + 1203212266504706301647227 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r264 col / rDen col % 65536) + 1200374905819442731232656 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r274 col / rDen col % 65536) + 1267575562990100246662580 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r284 col / rDen col % 65536) + 957228876676359673843696 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r294 col / rDen col % 65536) + 1210254589922088751901114 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r304 col / rDen col % 65536) + 1156713249196329175426072 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r314 col / rDen col % 65536) + 1183684298244120795123064 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r324 col / rDen col % 65536) + 1120630990812636565776346 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r334 col / rDen col % 65536) + 1303400325092822689261696 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r344 col / rDen col % 65536) + 1184206864109434256561920 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r354 col / rDen col % 65536) + 1216737323503445904729187 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r364 col / rDen col % 65536) + 1072451909298993365743733 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r374 col / rDen col % 65536) + 1241103899046604476445864 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r384 col / rDen col % 65536) + 1101747079608833540352395 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r394 col / rDen col % 65536) + 1306655077777092672541792 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r404 col / rDen col % 65536) + 1162088701707896016357172 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r414 col / rDen col % 65536) + 1321318507861949255240313 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r424 col / rDen col % 65536) + 1203076964550869011134692 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r434 col / rDen col % 65536) + 1276244152317494387979636 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r444 col / rDen col % 65536) + 1194625571176160845531204 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r454 col / rDen col % 65536) + 1306584691828677432246003 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r464 col / rDen col % 65536) + 940191417400835287170410 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r474 col / rDen col % 65536) + 1154626683743030182842520 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r484 col / rDen col % 65536) + 1244950450199006914967440 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177876039687554839517668611 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_486 (col : Nat) : specialized486 col = jrNat 486 col := by
  rfl

def alphaSpecial486 (b : Nat) : Nat :=
  sumNat (fun j => (specialized486 (20*b+j) - if 486 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_486 (b : Nat) : alphaPart 486 b = alphaSpecial486 b := by
  unfold alphaPart alphaSpecial486
  simp only [specialized_correct_486]

theorem alpha_part_486_0 : alphaPart 486 0 = 4881840721149632633998828 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_1 : alphaPart 486 1 = 5656414835894620201435926 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_2 : alphaPart 486 2 = 5193663777782077135725593 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_3 : alphaPart 486 3 = 5893522746633353805477064 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_4 : alphaPart 486 4 = 5550842842432796048101158 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_5 : alphaPart 486 5 = 4984950747736066695120251 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_6 : alphaPart 486 6 = 6513179186029278332979058 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_7 : alphaPart 486 7 = 5461487438321530311411419 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_8 : alphaPart 486 8 = 5070473758347807563200883 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_9 : alphaPart 486 9 = 7797898333990240630375875 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_10 : alphaPart 486 10 = 5569761691776395412471427 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_11 : alphaPart 486 11 = 6429047630520332199885291 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_12 : alphaPart 486 12 = 4323814157890150543076164 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_13 : alphaPart 486 13 = 6755205147626706447697381 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_14 : alphaPart 486 14 = 4534030385453375648497557 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_15 : alphaPart 486 15 = 4137331566330347632406129 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_16 : alphaPart 486 16 = 5487386367228202600781774 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_17 : alphaPart 486 17 = 5446517858348456537293808 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_18 : alphaPart 486 18 = 6521860228033576528479467 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_19 : alphaPart 486 19 = 6511718011648349065197480 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_20 : alphaPart 486 20 = 3718061427626288322415312 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_21 : alphaPart 486 21 = 6980913983525208875122059 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_22 : alphaPart 486 22 = 3046435505273722917051204 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_23 : alphaPart 486 23 = 6725014363851076895469151 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_24 : alphaPart 486 24 = 5930221689022422890213608 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_25 : alphaPart 486 25 = 7018725681085577798325068 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_26 : alphaPart 486 26 = 5277076044128028332565606 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_27 : alphaPart 486 27 = 4417530332942057174828967 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_28 : alphaPart 486 28 = 5778912144279939987016667 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_29 : alphaPart 486 29 = 4818781218883357769208208 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_30 : alphaPart 486 30 = 6928780459762352175447339 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_31 : alphaPart 486 31 = 5931836839601029605809994 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_32 : alphaPart 486 32 = 7617331269710478294878667 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_33 : alphaPart 486 33 = 5864077626978596970654381 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_34 : alphaPart 486 34 = 4812630168061664434961424 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_35 : alphaPart 486 35 = 5160464635616891900109829 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_36 : alphaPart 486 36 = 5823840972731289044389863 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_37 : alphaPart 486 37 = 5272008345254617505502395 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_38 : alphaPart 486 38 = 4714269338132415609732188 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_39 : alphaPart 486 39 = 6157005040827228896639962 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_40 : alphaPart 486 40 = 5012702528884084022428183 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_41 : alphaPart 486 41 = 6266982170744799840687307 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_42 : alphaPart 486 42 = 4482225902801623186587049 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_43 : alphaPart 486 43 = 6485712415033872239510997 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_44 : alphaPart 486 44 = 6128199629354686085138193 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_45 : alphaPart 486 45 = 5996385792448111513922662 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_46 : alphaPart 486 46 = 6633184432746112334083324 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_47 : alphaPart 486 47 = 4971481595190383008307063 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_48 : alphaPart 486 48 = 5854436738108033794068857 := by
  rw [alpha_special_eq_486]
  decide +kernel
theorem alpha_part_486_49 : alphaPart 486 49 = 5673256182098511258751915 := by
  rw [alpha_special_eq_486]
  decide +kernel

def alphaValues486 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4881840721149632633998828 else (if b < 2 then 5656414835894620201435926 else 5193663777782077135725593)) else (if b < 4 then 5893522746633353805477064 else (if b < 5 then 5550842842432796048101158 else 4984950747736066695120251))) else (if b < 9 then (if b < 7 then 6513179186029278332979058 else (if b < 8 then 5461487438321530311411419 else 5070473758347807563200883)) else (if b < 10 then 7797898333990240630375875 else (if b < 11 then 5569761691776395412471427 else 6429047630520332199885291)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4323814157890150543076164 else (if b < 14 then 6755205147626706447697381 else 4534030385453375648497557)) else (if b < 16 then 4137331566330347632406129 else (if b < 17 then 5487386367228202600781774 else 5446517858348456537293808))) else (if b < 21 then (if b < 19 then 6521860228033576528479467 else (if b < 20 then 6511718011648349065197480 else 3718061427626288322415312)) else (if b < 23 then (if b < 22 then 6980913983525208875122059 else 3046435505273722917051204) else (if b < 24 then 6725014363851076895469151 else 5930221689022422890213608))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7018725681085577798325068 else (if b < 27 then 5277076044128028332565606 else 4417530332942057174828967)) else (if b < 29 then 5778912144279939987016667 else (if b < 30 then 4818781218883357769208208 else 6928780459762352175447339))) else (if b < 34 then (if b < 32 then 5931836839601029605809994 else (if b < 33 then 7617331269710478294878667 else 5864077626978596970654381)) else (if b < 35 then 4812630168061664434961424 else (if b < 36 then 5160464635616891900109829 else 5823840972731289044389863)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5272008345254617505502395 else (if b < 39 then 4714269338132415609732188 else 6157005040827228896639962)) else (if b < 41 then 5012702528884084022428183 else (if b < 42 then 6266982170744799840687307 else 4482225902801623186587049))) else (if b < 46 then (if b < 44 then 6485712415033872239510997 else (if b < 45 then 6128199629354686085138193 else 5996385792448111513922662)) else (if b < 48 then (if b < 47 then 6633184432746112334083324 else 4971481595190383008307063) else (if b < 49 then 5854436738108033794068857 else 5673256182098511258751915))))))

theorem alpha_row_486 : alphaRow 486 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 486 380000000000000000000000000 alphaValues486
  · intro b
    fin_cases b
    · exact alpha_part_486_0
    · exact alpha_part_486_1
    · exact alpha_part_486_2
    · exact alpha_part_486_3
    · exact alpha_part_486_4
    · exact alpha_part_486_5
    · exact alpha_part_486_6
    · exact alpha_part_486_7
    · exact alpha_part_486_8
    · exact alpha_part_486_9
    · exact alpha_part_486_10
    · exact alpha_part_486_11
    · exact alpha_part_486_12
    · exact alpha_part_486_13
    · exact alpha_part_486_14
    · exact alpha_part_486_15
    · exact alpha_part_486_16
    · exact alpha_part_486_17
    · exact alpha_part_486_18
    · exact alpha_part_486_19
    · exact alpha_part_486_20
    · exact alpha_part_486_21
    · exact alpha_part_486_22
    · exact alpha_part_486_23
    · exact alpha_part_486_24
    · exact alpha_part_486_25
    · exact alpha_part_486_26
    · exact alpha_part_486_27
    · exact alpha_part_486_28
    · exact alpha_part_486_29
    · exact alpha_part_486_30
    · exact alpha_part_486_31
    · exact alpha_part_486_32
    · exact alpha_part_486_33
    · exact alpha_part_486_34
    · exact alpha_part_486_35
    · exact alpha_part_486_36
    · exact alpha_part_486_37
    · exact alpha_part_486_38
    · exact alpha_part_486_39
    · exact alpha_part_486_40
    · exact alpha_part_486_41
    · exact alpha_part_486_42
    · exact alpha_part_486_43
    · exact alpha_part_486_44
    · exact alpha_part_486_45
    · exact alpha_part_486_46
    · exact alpha_part_486_47
    · exact alpha_part_486_48
    · exact alpha_part_486_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
