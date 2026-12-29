module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized81 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176773999308706022692401279 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_81 (col : Nat) : specialized81 col = jrNat 81 col := by
  rfl

def alphaSpecial81 (b : Nat) : Nat :=
  sumNat (fun j => (specialized81 (20*b+j) - if 81 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_81 (b : Nat) : alphaPart 81 b = alphaSpecial81 b := by
  unfold alphaPart alphaSpecial81
  simp only [specialized_correct_81]

theorem alpha_part_81_0 : alphaPart 81 0 = 4464634381104970077590222 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_1 : alphaPart 81 1 = 6328909082552200762343576 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_2 : alphaPart 81 2 = 6094767371331432447168597 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_3 : alphaPart 81 3 = 6033622695389544470335494 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_4 : alphaPart 81 4 = 6024585565384720210612303 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_5 : alphaPart 81 5 = 6052844083356859516712781 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_6 : alphaPart 81 6 = 7084264353458102149640402 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_7 : alphaPart 81 7 = 4245440221130633939532979 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_8 : alphaPart 81 8 = 6356504122599047693990375 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_9 : alphaPart 81 9 = 5693832903088053313069672 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_10 : alphaPart 81 10 = 6116271271119008757522072 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_11 : alphaPart 81 11 = 5893252324256842650269175 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_12 : alphaPart 81 12 = 6724360068081708881619260 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_13 : alphaPart 81 13 = 6159480562040422426069008 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_14 : alphaPart 81 14 = 5559860854807097878389211 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_15 : alphaPart 81 15 = 7965841266080762998627324 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_16 : alphaPart 81 16 = 5393041607090800094084109 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_17 : alphaPart 81 17 = 4993635770198287388961175 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_18 : alphaPart 81 18 = 5960710201072871368578283 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_19 : alphaPart 81 19 = 6794791946462563175010001 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_20 : alphaPart 81 20 = 5232693829619961073771445 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_21 : alphaPart 81 21 = 5634194598696837674076774 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_22 : alphaPart 81 22 = 7606662887635706411837653 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_23 : alphaPart 81 23 = 6776775635852960893600358 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_24 : alphaPart 81 24 = 5538196046728874447276013 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_25 : alphaPart 81 25 = 3900133537349272136604744 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_26 : alphaPart 81 26 = 4177621556373563132853985 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_27 : alphaPart 81 27 = 7466152391420567531907545 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_28 : alphaPart 81 28 = 4303427471570277751416287 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_29 : alphaPart 81 29 = 6993900113798978862681260 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_30 : alphaPart 81 30 = 5089636091994412602400064 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_31 : alphaPart 81 31 = 5186054548646004508159898 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_32 : alphaPart 81 32 = 6389550651422481597920912 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_33 : alphaPart 81 33 = 5148299378812854642019875 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_34 : alphaPart 81 34 = 4940708389218426924440834 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_35 : alphaPart 81 35 = 5463695407064294397751189 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_36 : alphaPart 81 36 = 5677249129188712886565688 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_37 : alphaPart 81 37 = 5397854086957143222428098 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_38 : alphaPart 81 38 = 6362369170236007258423329 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_39 : alphaPart 81 39 = 5291401914462708522192347 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_40 : alphaPart 81 40 = 10521564595388759362920240 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_41 : alphaPart 81 41 = 6093020775707046781319507 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_42 : alphaPart 81 42 = 5680220595077988516467032 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_43 : alphaPart 81 43 = 4089231636457200415135852 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_44 : alphaPart 81 44 = 7304340351134005363525273 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_45 : alphaPart 81 45 = 8586255147408161190688987 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_46 : alphaPart 81 46 = 7589771552843586194632404 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_47 : alphaPart 81 47 = 5503577017801694880941827 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_48 : alphaPart 81 48 = 8497648982762630079198692 := by
  rw [alpha_special_eq_81]
  decide +kernel
theorem alpha_part_81_49 : alphaPart 81 49 = 7301567837323544903928879 := by
  rw [alpha_special_eq_81]
  decide +kernel

def alphaValues81 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4464634381104970077590222 else (if b < 2 then 6328909082552200762343576 else 6094767371331432447168597)) else (if b < 4 then 6033622695389544470335494 else (if b < 5 then 6024585565384720210612303 else 6052844083356859516712781))) else (if b < 9 then (if b < 7 then 7084264353458102149640402 else (if b < 8 then 4245440221130633939532979 else 6356504122599047693990375)) else (if b < 10 then 5693832903088053313069672 else (if b < 11 then 6116271271119008757522072 else 5893252324256842650269175)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6724360068081708881619260 else (if b < 14 then 6159480562040422426069008 else 5559860854807097878389211)) else (if b < 16 then 7965841266080762998627324 else (if b < 17 then 5393041607090800094084109 else 4993635770198287388961175))) else (if b < 21 then (if b < 19 then 5960710201072871368578283 else (if b < 20 then 6794791946462563175010001 else 5232693829619961073771445)) else (if b < 23 then (if b < 22 then 5634194598696837674076774 else 7606662887635706411837653) else (if b < 24 then 6776775635852960893600358 else 5538196046728874447276013))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3900133537349272136604744 else (if b < 27 then 4177621556373563132853985 else 7466152391420567531907545)) else (if b < 29 then 4303427471570277751416287 else (if b < 30 then 6993900113798978862681260 else 5089636091994412602400064))) else (if b < 34 then (if b < 32 then 5186054548646004508159898 else (if b < 33 then 6389550651422481597920912 else 5148299378812854642019875)) else (if b < 35 then 4940708389218426924440834 else (if b < 36 then 5463695407064294397751189 else 5677249129188712886565688)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5397854086957143222428098 else (if b < 39 then 6362369170236007258423329 else 5291401914462708522192347)) else (if b < 41 then 10521564595388759362920240 else (if b < 42 then 6093020775707046781319507 else 5680220595077988516467032))) else (if b < 46 then (if b < 44 then 4089231636457200415135852 else (if b < 45 then 7304340351134005363525273 else 8586255147408161190688987)) else (if b < 48 then (if b < 47 then 7589771552843586194632404 else 5503577017801694880941827) else (if b < 49 then 8497648982762630079198692 else 7301567837323544903928879))))))

theorem alpha_row_81 : alphaRow 81 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 81 380000000000000000000000000 alphaValues81
  · intro b
    fin_cases b
    · exact alpha_part_81_0
    · exact alpha_part_81_1
    · exact alpha_part_81_2
    · exact alpha_part_81_3
    · exact alpha_part_81_4
    · exact alpha_part_81_5
    · exact alpha_part_81_6
    · exact alpha_part_81_7
    · exact alpha_part_81_8
    · exact alpha_part_81_9
    · exact alpha_part_81_10
    · exact alpha_part_81_11
    · exact alpha_part_81_12
    · exact alpha_part_81_13
    · exact alpha_part_81_14
    · exact alpha_part_81_15
    · exact alpha_part_81_16
    · exact alpha_part_81_17
    · exact alpha_part_81_18
    · exact alpha_part_81_19
    · exact alpha_part_81_20
    · exact alpha_part_81_21
    · exact alpha_part_81_22
    · exact alpha_part_81_23
    · exact alpha_part_81_24
    · exact alpha_part_81_25
    · exact alpha_part_81_26
    · exact alpha_part_81_27
    · exact alpha_part_81_28
    · exact alpha_part_81_29
    · exact alpha_part_81_30
    · exact alpha_part_81_31
    · exact alpha_part_81_32
    · exact alpha_part_81_33
    · exact alpha_part_81_34
    · exact alpha_part_81_35
    · exact alpha_part_81_36
    · exact alpha_part_81_37
    · exact alpha_part_81_38
    · exact alpha_part_81_39
    · exact alpha_part_81_40
    · exact alpha_part_81_41
    · exact alpha_part_81_42
    · exact alpha_part_81_43
    · exact alpha_part_81_44
    · exact alpha_part_81_45
    · exact alpha_part_81_46
    · exact alpha_part_81_47
    · exact alpha_part_81_48
    · exact alpha_part_81_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
