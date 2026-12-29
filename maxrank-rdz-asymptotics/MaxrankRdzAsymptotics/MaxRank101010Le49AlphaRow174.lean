module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized174 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253818396481422336625974 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r984 col / rDen col % 65536))) + (1099663350844111960001388 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r994 col / rDen col % 65536))) + (1142225546249746773357907 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1004 col / rDen col % 65536))) + (1280980567564770733885348 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1014 col / rDen col % 65536))) + (1283776675867724845166204 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1024 col / rDen col % 65536))) + (1178891439944861227379539 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1034 col / rDen col % 65536))) + (1167480972374310544570430 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1044 col / rDen col % 65536))) + (1193693462258751187264768 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1054 col / rDen col % 65536))) + (1146002847242369558766510 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1064 col / rDen col % 65536))) + (1159158487671370769157704 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1074 col / rDen col % 65536))) + (1273954892273580621519076 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1084 col / rDen col % 65536))) + (1205603408872322036647976 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1094 col / rDen col % 65536))) + (1384285160003704976862532 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1104 col / rDen col % 65536))) + (1233000810641876915936270 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1114 col / rDen col % 65536))) + (1167455791654273350829201 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1124 col / rDen col % 65536))) + (1329662977605954859954680 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1134 col / rDen col % 65536))) + (1285698727848305107557256 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1144 col / rDen col % 65536))) + (1366695298307748352614520 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1154 col / rDen col % 65536))) + (1146500506590201390608891 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1164 col / rDen col % 65536))) + (1275410348486893738588195 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1174 col / rDen col % 65536))) + (1278382817816485249124137 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1184 col / rDen col % 65536))) + (1204424439274472651375491 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1194 col / rDen col % 65536))) + (1107143243158790411026732 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1204 col / rDen col % 65536))) + (1173725647961004161793111 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1214 col / rDen col % 65536))) + (1264115032061007450470458 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1224 col / rDen col % 65536))) + (1213309319089791460362871 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1234 col / rDen col % 65536))) + (1276144726130933831321665 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1244 col / rDen col % 65536))) + (1351439772764386790091796 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1254 col / rDen col % 65536))) + (1264055394303296371831495 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1264 col / rDen col % 65536))) + (1131567345965301839839462 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1274 col / rDen col % 65536))) + (1316456842395610632396216 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1284 col / rDen col % 65536))) + (1167840574705464864939232 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1294 col / rDen col % 65536))) + (1253860115556793648604604 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1304 col / rDen col % 65536))) + (1340819143683994499568088 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1314 col / rDen col % 65536))) + (1222826820241634085620293 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1324 col / rDen col % 65536))) + (1146987849628362800824108 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1334 col / rDen col % 65536))) + (1160494749990987159885601 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1344 col / rDen col % 65536))) + (1300118484126558602757888 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1354 col / rDen col % 65536))) + (1266527178116544999142506 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1364 col / rDen col % 65536))) + (1179967241075638164612808 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1374 col / rDen col % 65536))) + (1139075656999000494992841 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1384 col / rDen col % 65536))) + (1208493374417833510131652 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1394 col / rDen col % 65536))) + (1195013982930903331759286 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1404 col / rDen col % 65536))) + (1371393757510129809661396 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1414 col / rDen col % 65536))) + (1279280784961423139258596 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1424 col / rDen col % 65536))) + (1124366692519735744351878 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1434 col / rDen col % 65536))) + (1190545992982370373346561 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1444 col / rDen col % 65536))) + (1159802529122965379980152 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1454 col / rDen col % 65536))) + (1128904790530403962543220 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178219604027713086810376635 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_174 (col : Nat) : specialized174 col = jrNat 174 col := by
  rfl

def alphaSpecial174 (b : Nat) : Nat :=
  sumNat (fun j => (specialized174 (20*b+j) - if 174 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_174 (b : Nat) : alphaPart 174 b = alphaSpecial174 b := by
  unfold alphaPart alphaSpecial174
  simp only [specialized_correct_174]

theorem alpha_part_174_0 : alphaPart 174 0 = 6199305329639820901548443 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_1 : alphaPart 174 1 = 5852797169804470316240578 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_2 : alphaPart 174 2 = 5372993510510367623293496 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_3 : alphaPart 174 3 = 6206603030046371268922566 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_4 : alphaPart 174 4 = 4422889154433469058213543 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_5 : alphaPart 174 5 = 6264945050156529667605980 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_6 : alphaPart 174 6 = 4587749163422696180872636 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_7 : alphaPart 174 7 = 6680459476365607293150641 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_8 : alphaPart 174 8 = 6054791166518601123607358 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_9 : alphaPart 174 9 = 5806913944421132516641529 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_10 : alphaPart 174 10 = 7079544311123084118383649 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_11 : alphaPart 174 11 = 6479833953830307530010862 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_12 : alphaPart 174 12 = 5760417089545474989311428 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_13 : alphaPart 174 13 = 4841139179554489841103091 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_14 : alphaPart 174 14 = 6075639901053891100336833 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_15 : alphaPart 174 15 = 5393840562167954368862107 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_16 : alphaPart 174 16 = 5251142989617097778902895 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_17 : alphaPart 174 17 = 4489655230536941429354876 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_18 : alphaPart 174 18 = 5772120894743547348663813 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_19 : alphaPart 174 19 = 6112993060917397675138235 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_20 : alphaPart 174 20 = 2904605193777334668844829 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_21 : alphaPart 174 21 = 4944145650492218903038065 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_22 : alphaPart 174 22 = 5071678912982368963894959 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_23 : alphaPart 174 23 = 5080832724997338301292322 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_24 : alphaPart 174 24 = 6360286395211320878605272 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_25 : alphaPart 174 25 = 6151275680655575346603414 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_26 : alphaPart 174 26 = 4225831909663535522859413 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_27 : alphaPart 174 27 = 5700021445395586072223411 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_28 : alphaPart 174 28 = 4940267260437257124082126 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_29 : alphaPart 174 29 = 4645706379956182382893232 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_30 : alphaPart 174 30 = 5714751102531466571409926 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_31 : alphaPart 174 31 = 6289267973238571892040277 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_32 : alphaPart 174 32 = 7053452407275793994460023 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_33 : alphaPart 174 33 = 5681220926043972130320903 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_34 : alphaPart 174 34 = 5308847608129393515490740 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_35 : alphaPart 174 35 = 6123777968969298718542243 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_36 : alphaPart 174 36 = 4972284514680247803010286 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_37 : alphaPart 174 37 = 6390292668194249236479587 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_38 : alphaPart 174 38 = 7192315163891243716817961 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_39 : alphaPart 174 39 = 7150488492098754341761574 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_40 : alphaPart 174 40 = 5526038637298359405226417 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_41 : alphaPart 174 41 = 5890143853852625405323554 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_42 : alphaPart 174 42 = 4743726610960536743451625 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_43 : alphaPart 174 43 = 5048275709052173640341799 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_44 : alphaPart 174 44 = 6400758733448742315944243 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_45 : alphaPart 174 45 = 6257015738375310831179303 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_46 : alphaPart 174 46 = 5395404502263451510639812 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_47 : alphaPart 174 47 = 5374865124765228320880187 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_48 : alphaPart 174 48 = 6448642345739800989984894 := by
  rw [alpha_special_eq_174]
  decide +kernel
theorem alpha_part_174_49 : alphaPart 174 49 = 4285057460514411687218472 := by
  rw [alpha_special_eq_174]
  decide +kernel

def alphaValues174 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6199305329639820901548443 else (if b < 2 then 5852797169804470316240578 else 5372993510510367623293496)) else (if b < 4 then 6206603030046371268922566 else (if b < 5 then 4422889154433469058213543 else 6264945050156529667605980))) else (if b < 9 then (if b < 7 then 4587749163422696180872636 else (if b < 8 then 6680459476365607293150641 else 6054791166518601123607358)) else (if b < 10 then 5806913944421132516641529 else (if b < 11 then 7079544311123084118383649 else 6479833953830307530010862)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5760417089545474989311428 else (if b < 14 then 4841139179554489841103091 else 6075639901053891100336833)) else (if b < 16 then 5393840562167954368862107 else (if b < 17 then 5251142989617097778902895 else 4489655230536941429354876))) else (if b < 21 then (if b < 19 then 5772120894743547348663813 else (if b < 20 then 6112993060917397675138235 else 2904605193777334668844829)) else (if b < 23 then (if b < 22 then 4944145650492218903038065 else 5071678912982368963894959) else (if b < 24 then 5080832724997338301292322 else 6360286395211320878605272))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6151275680655575346603414 else (if b < 27 then 4225831909663535522859413 else 5700021445395586072223411)) else (if b < 29 then 4940267260437257124082126 else (if b < 30 then 4645706379956182382893232 else 5714751102531466571409926))) else (if b < 34 then (if b < 32 then 6289267973238571892040277 else (if b < 33 then 7053452407275793994460023 else 5681220926043972130320903)) else (if b < 35 then 5308847608129393515490740 else (if b < 36 then 6123777968969298718542243 else 4972284514680247803010286)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6390292668194249236479587 else (if b < 39 then 7192315163891243716817961 else 7150488492098754341761574)) else (if b < 41 then 5526038637298359405226417 else (if b < 42 then 5890143853852625405323554 else 4743726610960536743451625))) else (if b < 46 then (if b < 44 then 5048275709052173640341799 else (if b < 45 then 6400758733448742315944243 else 6257015738375310831179303)) else (if b < 48 then (if b < 47 then 5395404502263451510639812 else 5374865124765228320880187) else (if b < 49 then 6448642345739800989984894 else 4285057460514411687218472))))))

theorem alpha_row_174 : alphaRow 174 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 174 380000000000000000000000000 alphaValues174
  · intro b
    fin_cases b
    · exact alpha_part_174_0
    · exact alpha_part_174_1
    · exact alpha_part_174_2
    · exact alpha_part_174_3
    · exact alpha_part_174_4
    · exact alpha_part_174_5
    · exact alpha_part_174_6
    · exact alpha_part_174_7
    · exact alpha_part_174_8
    · exact alpha_part_174_9
    · exact alpha_part_174_10
    · exact alpha_part_174_11
    · exact alpha_part_174_12
    · exact alpha_part_174_13
    · exact alpha_part_174_14
    · exact alpha_part_174_15
    · exact alpha_part_174_16
    · exact alpha_part_174_17
    · exact alpha_part_174_18
    · exact alpha_part_174_19
    · exact alpha_part_174_20
    · exact alpha_part_174_21
    · exact alpha_part_174_22
    · exact alpha_part_174_23
    · exact alpha_part_174_24
    · exact alpha_part_174_25
    · exact alpha_part_174_26
    · exact alpha_part_174_27
    · exact alpha_part_174_28
    · exact alpha_part_174_29
    · exact alpha_part_174_30
    · exact alpha_part_174_31
    · exact alpha_part_174_32
    · exact alpha_part_174_33
    · exact alpha_part_174_34
    · exact alpha_part_174_35
    · exact alpha_part_174_36
    · exact alpha_part_174_37
    · exact alpha_part_174_38
    · exact alpha_part_174_39
    · exact alpha_part_174_40
    · exact alpha_part_174_41
    · exact alpha_part_174_42
    · exact alpha_part_174_43
    · exact alpha_part_174_44
    · exact alpha_part_174_45
    · exact alpha_part_174_46
    · exact alpha_part_174_47
    · exact alpha_part_174_48
    · exact alpha_part_174_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
