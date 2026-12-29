module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized296 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177787974927118043175414193 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_296 (col : Nat) : specialized296 col = jrNat 296 col := by
  rfl

def alphaSpecial296 (b : Nat) : Nat :=
  sumNat (fun j => (specialized296 (20*b+j) - if 296 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_296 (b : Nat) : alphaPart 296 b = alphaSpecial296 b := by
  unfold alphaPart alphaSpecial296
  simp only [specialized_correct_296]

theorem alpha_part_296_0 : alphaPart 296 0 = 4932467170145017498775264 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_1 : alphaPart 296 1 = 4526631228624827758357290 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_2 : alphaPart 296 2 = 4450530593537730375078267 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_3 : alphaPart 296 3 = 4947924011264578304050676 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_4 : alphaPart 296 4 = 4682018988038256288947339 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_5 : alphaPart 296 5 = 4264332949238834063459333 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_6 : alphaPart 296 6 = 4598296961119584361209095 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_7 : alphaPart 296 7 = 4650147877123856427838537 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_8 : alphaPart 296 8 = 3686499702293305799999763 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_9 : alphaPart 296 9 = 5567892811881627786131359 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_10 : alphaPart 296 10 = 4230215135049727052085149 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_11 : alphaPart 296 11 = 4707597479443376779895522 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_12 : alphaPart 296 12 = 3646639309520803819799677 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_13 : alphaPart 296 13 = 4303989657666067392637991 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_14 : alphaPart 296 14 = 5253649577903418336888548 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_15 : alphaPart 296 15 = 3195003558718009515216981 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_16 : alphaPart 296 16 = 4150109706127834546935022 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_17 : alphaPart 296 17 = 3674059584873779782679158 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_18 : alphaPart 296 18 = 4601862432164840505787087 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_19 : alphaPart 296 19 = 6944296992665847021771548 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_20 : alphaPart 296 20 = 5043415697893723122323290 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_21 : alphaPart 296 21 = 5396627364485073447026936 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_22 : alphaPart 296 22 = 4605868167859680034418710 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_23 : alphaPart 296 23 = 5463202102791048869484639 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_24 : alphaPart 296 24 = 5169356390628992950360566 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_25 : alphaPart 296 25 = 4387835048640924471108982 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_26 : alphaPart 296 26 = 3183641137104236077228844 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_27 : alphaPart 296 27 = 4790785674849073773819319 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_28 : alphaPart 296 28 = 4110649365199872113251267 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_29 : alphaPart 296 29 = 5552582115966867236883924 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_30 : alphaPart 296 30 = 4639169036020042626238166 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_31 : alphaPart 296 31 = 4463912920200133575345674 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_32 : alphaPart 296 32 = 4264775408446716043887211 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_33 : alphaPart 296 33 = 5620081270652578207981027 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_34 : alphaPart 296 34 = 4158100380368864762569614 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_35 : alphaPart 296 35 = 4755353215452736570380760 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_36 : alphaPart 296 36 = 4106114929526884228752806 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_37 : alphaPart 296 37 = 3779203742701714918934440 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_38 : alphaPart 296 38 = 5118958011571428224863018 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_39 : alphaPart 296 39 = 5258307070612517579259994 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_40 : alphaPart 296 40 = 4809939642581751019420419 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_41 : alphaPart 296 41 = 6275425678998956225274544 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_42 : alphaPart 296 42 = 3675808676394890125499035 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_43 : alphaPart 296 43 = 4675064399904169138095114 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_44 : alphaPart 296 44 = 4348785123850484520766218 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_45 : alphaPart 296 45 = 5318710120768376993301050 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_46 : alphaPart 296 46 = 5059153894018739271399703 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_47 : alphaPart 296 47 = 3534767667907911155929996 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_48 : alphaPart 296 48 = 5399802449375817580755587 := by
  rw [alpha_special_eq_296]
  decide +kernel
theorem alpha_part_296_49 : alphaPart 296 49 = 4698791639007171819413060 := by
  rw [alpha_special_eq_296]
  decide +kernel

def alphaValues296 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4932467170145017498775264 else (if b < 2 then 4526631228624827758357290 else 4450530593537730375078267)) else (if b < 4 then 4947924011264578304050676 else (if b < 5 then 4682018988038256288947339 else 4264332949238834063459333))) else (if b < 9 then (if b < 7 then 4598296961119584361209095 else (if b < 8 then 4650147877123856427838537 else 3686499702293305799999763)) else (if b < 10 then 5567892811881627786131359 else (if b < 11 then 4230215135049727052085149 else 4707597479443376779895522)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3646639309520803819799677 else (if b < 14 then 4303989657666067392637991 else 5253649577903418336888548)) else (if b < 16 then 3195003558718009515216981 else (if b < 17 then 4150109706127834546935022 else 3674059584873779782679158))) else (if b < 21 then (if b < 19 then 4601862432164840505787087 else (if b < 20 then 6944296992665847021771548 else 5043415697893723122323290)) else (if b < 23 then (if b < 22 then 5396627364485073447026936 else 4605868167859680034418710) else (if b < 24 then 5463202102791048869484639 else 5169356390628992950360566))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4387835048640924471108982 else (if b < 27 then 3183641137104236077228844 else 4790785674849073773819319)) else (if b < 29 then 4110649365199872113251267 else (if b < 30 then 5552582115966867236883924 else 4639169036020042626238166))) else (if b < 34 then (if b < 32 then 4463912920200133575345674 else (if b < 33 then 4264775408446716043887211 else 5620081270652578207981027)) else (if b < 35 then 4158100380368864762569614 else (if b < 36 then 4755353215452736570380760 else 4106114929526884228752806)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3779203742701714918934440 else (if b < 39 then 5118958011571428224863018 else 5258307070612517579259994)) else (if b < 41 then 4809939642581751019420419 else (if b < 42 then 6275425678998956225274544 else 3675808676394890125499035))) else (if b < 46 then (if b < 44 then 4675064399904169138095114 else (if b < 45 then 4348785123850484520766218 else 5318710120768376993301050)) else (if b < 48 then (if b < 47 then 5059153894018739271399703 else 3534767667907911155929996) else (if b < 49 then 5399802449375817580755587 else 4698791639007171819413060))))))

theorem alpha_row_296 : alphaRow 296 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 296 380000000000000000000000000 alphaValues296
  · intro b
    fin_cases b
    · exact alpha_part_296_0
    · exact alpha_part_296_1
    · exact alpha_part_296_2
    · exact alpha_part_296_3
    · exact alpha_part_296_4
    · exact alpha_part_296_5
    · exact alpha_part_296_6
    · exact alpha_part_296_7
    · exact alpha_part_296_8
    · exact alpha_part_296_9
    · exact alpha_part_296_10
    · exact alpha_part_296_11
    · exact alpha_part_296_12
    · exact alpha_part_296_13
    · exact alpha_part_296_14
    · exact alpha_part_296_15
    · exact alpha_part_296_16
    · exact alpha_part_296_17
    · exact alpha_part_296_18
    · exact alpha_part_296_19
    · exact alpha_part_296_20
    · exact alpha_part_296_21
    · exact alpha_part_296_22
    · exact alpha_part_296_23
    · exact alpha_part_296_24
    · exact alpha_part_296_25
    · exact alpha_part_296_26
    · exact alpha_part_296_27
    · exact alpha_part_296_28
    · exact alpha_part_296_29
    · exact alpha_part_296_30
    · exact alpha_part_296_31
    · exact alpha_part_296_32
    · exact alpha_part_296_33
    · exact alpha_part_296_34
    · exact alpha_part_296_35
    · exact alpha_part_296_36
    · exact alpha_part_296_37
    · exact alpha_part_296_38
    · exact alpha_part_296_39
    · exact alpha_part_296_40
    · exact alpha_part_296_41
    · exact alpha_part_296_42
    · exact alpha_part_296_43
    · exact alpha_part_296_44
    · exact alpha_part_296_45
    · exact alpha_part_296_46
    · exact alpha_part_296_47
    · exact alpha_part_296_48
    · exact alpha_part_296_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
