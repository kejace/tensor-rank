module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized596 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178039471752604772061544973 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_596 (col : Nat) : specialized596 col = jrNat 596 col := by
  rfl

def alphaSpecial596 (b : Nat) : Nat :=
  sumNat (fun j => (specialized596 (20*b+j) - if 596 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_596 (b : Nat) : alphaPart 596 b = alphaSpecial596 b := by
  unfold alphaPart alphaSpecial596
  simp only [specialized_correct_596]

theorem alpha_part_596_0 : alphaPart 596 0 = 5447355424740498498399134 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_1 : alphaPart 596 1 = 3823701699526927329225564 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_2 : alphaPart 596 2 = 4602755766108781205760174 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_3 : alphaPart 596 3 = 5462852645115258518817439 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_4 : alphaPart 596 4 = 4740915129279688593945738 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_5 : alphaPart 596 5 = 6157475445131044535112548 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_6 : alphaPart 596 6 = 4787401020300385812805906 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_7 : alphaPart 596 7 = 6402435736132771518895104 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_8 : alphaPart 596 8 = 4954459526497038984616658 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_9 : alphaPart 596 9 = 5502737838396949743084546 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_10 : alphaPart 596 10 = 5099253377582139294803371 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_11 : alphaPart 596 11 = 5430242119312265653781174 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_12 : alphaPart 596 12 = 4866819109682379919778773 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_13 : alphaPart 596 13 = 5755678094439463882516692 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_14 : alphaPart 596 14 = 4907810137462444555895621 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_15 : alphaPart 596 15 = 5090689072047490069691119 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_16 : alphaPart 596 16 = 4358068069927067468435765 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_17 : alphaPart 596 17 = 5113482491484787166780633 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_18 : alphaPart 596 18 = 5417208305089941459332276 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_19 : alphaPart 596 19 = 4133433612761101179711770 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_20 : alphaPart 596 20 = 4520270345751077954907539 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_21 : alphaPart 596 21 = 4587945433720848894143416 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_22 : alphaPart 596 22 = 5594602532781270747917465 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_23 : alphaPart 596 23 = 4180719726609822351287247 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_24 : alphaPart 596 24 = 5697519627488421434969205 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_25 : alphaPart 596 25 = 5754343299737434435575095 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_26 : alphaPart 596 26 = 7739370936320781406715749 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_27 : alphaPart 596 27 = 5625793465177116114601882 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_28 : alphaPart 596 28 = 4356664997245888306568646 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_29 : alphaPart 596 29 = 4790321229166569597514660 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_30 : alphaPart 596 30 = 7578286835237786582801695 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_31 : alphaPart 596 31 = 5651187987213081948126004 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_32 : alphaPart 596 32 = 4449993165771970958080196 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_33 : alphaPart 596 33 = 5824931995011403973007800 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_34 : alphaPart 596 34 = 4147368002146168969286624 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_35 : alphaPart 596 35 = 4700057106213933099767983 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_36 : alphaPart 596 36 = 4330006011197096030564430 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_37 : alphaPart 596 37 = 4826496951231088390289146 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_38 : alphaPart 596 38 = 6320156008295275949216513 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_39 : alphaPart 596 39 = 7582832715976835531409590 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_40 : alphaPart 596 40 = 5662255555938330494425796 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_41 : alphaPart 596 41 = 6464232674952584783445342 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_42 : alphaPart 596 42 = 5456972534528180813223293 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_43 : alphaPart 596 43 = 5508442215669033961506801 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_44 : alphaPart 596 44 = 4517824810497308389336497 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_45 : alphaPart 596 45 = 4907972506741412792017004 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_46 : alphaPart 596 46 = 6373731581234926458900585 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_47 : alphaPart 596 47 = 5979877900305886340064079 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_48 : alphaPart 596 48 = 6691722273945413250846560 := by
  rw [alpha_special_eq_596]
  decide +kernel
theorem alpha_part_596_49 : alphaPart 596 49 = 6084824810274188883201977 := by
  rw [alpha_special_eq_596]
  decide +kernel

def alphaValues596 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5447355424740498498399134 else (if b < 2 then 3823701699526927329225564 else 4602755766108781205760174)) else (if b < 4 then 5462852645115258518817439 else (if b < 5 then 4740915129279688593945738 else 6157475445131044535112548))) else (if b < 9 then (if b < 7 then 4787401020300385812805906 else (if b < 8 then 6402435736132771518895104 else 4954459526497038984616658)) else (if b < 10 then 5502737838396949743084546 else (if b < 11 then 5099253377582139294803371 else 5430242119312265653781174)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4866819109682379919778773 else (if b < 14 then 5755678094439463882516692 else 4907810137462444555895621)) else (if b < 16 then 5090689072047490069691119 else (if b < 17 then 4358068069927067468435765 else 5113482491484787166780633))) else (if b < 21 then (if b < 19 then 5417208305089941459332276 else (if b < 20 then 4133433612761101179711770 else 4520270345751077954907539)) else (if b < 23 then (if b < 22 then 4587945433720848894143416 else 5594602532781270747917465) else (if b < 24 then 4180719726609822351287247 else 5697519627488421434969205))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5754343299737434435575095 else (if b < 27 then 7739370936320781406715749 else 5625793465177116114601882)) else (if b < 29 then 4356664997245888306568646 else (if b < 30 then 4790321229166569597514660 else 7578286835237786582801695))) else (if b < 34 then (if b < 32 then 5651187987213081948126004 else (if b < 33 then 4449993165771970958080196 else 5824931995011403973007800)) else (if b < 35 then 4147368002146168969286624 else (if b < 36 then 4700057106213933099767983 else 4330006011197096030564430)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4826496951231088390289146 else (if b < 39 then 6320156008295275949216513 else 7582832715976835531409590)) else (if b < 41 then 5662255555938330494425796 else (if b < 42 then 6464232674952584783445342 else 5456972534528180813223293))) else (if b < 46 then (if b < 44 then 5508442215669033961506801 else (if b < 45 then 4517824810497308389336497 else 4907972506741412792017004)) else (if b < 48 then (if b < 47 then 6373731581234926458900585 else 5979877900305886340064079) else (if b < 49 then 6691722273945413250846560 else 6084824810274188883201977))))))

theorem alpha_row_596 : alphaRow 596 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 596 380000000000000000000000000 alphaValues596
  · intro b
    fin_cases b
    · exact alpha_part_596_0
    · exact alpha_part_596_1
    · exact alpha_part_596_2
    · exact alpha_part_596_3
    · exact alpha_part_596_4
    · exact alpha_part_596_5
    · exact alpha_part_596_6
    · exact alpha_part_596_7
    · exact alpha_part_596_8
    · exact alpha_part_596_9
    · exact alpha_part_596_10
    · exact alpha_part_596_11
    · exact alpha_part_596_12
    · exact alpha_part_596_13
    · exact alpha_part_596_14
    · exact alpha_part_596_15
    · exact alpha_part_596_16
    · exact alpha_part_596_17
    · exact alpha_part_596_18
    · exact alpha_part_596_19
    · exact alpha_part_596_20
    · exact alpha_part_596_21
    · exact alpha_part_596_22
    · exact alpha_part_596_23
    · exact alpha_part_596_24
    · exact alpha_part_596_25
    · exact alpha_part_596_26
    · exact alpha_part_596_27
    · exact alpha_part_596_28
    · exact alpha_part_596_29
    · exact alpha_part_596_30
    · exact alpha_part_596_31
    · exact alpha_part_596_32
    · exact alpha_part_596_33
    · exact alpha_part_596_34
    · exact alpha_part_596_35
    · exact alpha_part_596_36
    · exact alpha_part_596_37
    · exact alpha_part_596_38
    · exact alpha_part_596_39
    · exact alpha_part_596_40
    · exact alpha_part_596_41
    · exact alpha_part_596_42
    · exact alpha_part_596_43
    · exact alpha_part_596_44
    · exact alpha_part_596_45
    · exact alpha_part_596_46
    · exact alpha_part_596_47
    · exact alpha_part_596_48
    · exact alpha_part_596_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
