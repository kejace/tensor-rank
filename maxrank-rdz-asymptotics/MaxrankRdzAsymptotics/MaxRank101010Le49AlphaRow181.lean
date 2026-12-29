module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized181 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178074688832843478587951156 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_181 (col : Nat) : specialized181 col = jrNat 181 col := by
  rfl

def alphaSpecial181 (b : Nat) : Nat :=
  sumNat (fun j => (specialized181 (20*b+j) - if 181 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_181 (b : Nat) : alphaPart 181 b = alphaSpecial181 b := by
  unfold alphaPart alphaSpecial181
  simp only [specialized_correct_181]

theorem alpha_part_181_0 : alphaPart 181 0 = 6274623431107364327941150 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_1 : alphaPart 181 1 = 6323287819842934050823202 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_2 : alphaPart 181 2 = 7024555912214419921444692 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_3 : alphaPart 181 3 = 6686469305234571516129123 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_4 : alphaPart 181 4 = 7392357401596718433609242 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_5 : alphaPart 181 5 = 6699242686387829017190034 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_6 : alphaPart 181 6 = 5965378077537088966256867 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_7 : alphaPart 181 7 = 7045574401036213851127790 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_8 : alphaPart 181 8 = 6302076908024883790067006 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_9 : alphaPart 181 9 = 8074255476922276676305954 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_10 : alphaPart 181 10 = 6152960182508354003125054 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_11 : alphaPart 181 11 = 5865174318127150069933968 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_12 : alphaPart 181 12 = 5282209591422354773499735 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_13 : alphaPart 181 13 = 4800035075391283670049706 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_14 : alphaPart 181 14 = 7223417428119586190774672 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_15 : alphaPart 181 15 = 7469242473364261527926953 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_16 : alphaPart 181 16 = 6281589408696143067476306 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_17 : alphaPart 181 17 = 4812997610141694837230738 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_18 : alphaPart 181 18 = 6548533274254454396364023 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_19 : alphaPart 181 19 = 6559000464221657860843372 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_20 : alphaPart 181 20 = 9037288572056727486563190 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_21 : alphaPart 181 21 = 5389715477195783226918430 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_22 : alphaPart 181 22 = 7919291756560509247857170 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_23 : alphaPart 181 23 = 7084532250547935873508325 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_24 : alphaPart 181 24 = 5572835458966629931588249 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_25 : alphaPart 181 25 = 5680969268201566773187881 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_26 : alphaPart 181 26 = 6750144529481646064334635 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_27 : alphaPart 181 27 = 6409236047674677131774581 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_28 : alphaPart 181 28 = 6388432850620306126721374 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_29 : alphaPart 181 29 = 5979879876796710627340856 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_30 : alphaPart 181 30 = 6034191468037001323533415 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_31 : alphaPart 181 31 = 6240344346556104866189829 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_32 : alphaPart 181 32 = 6640715385808101040602345 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_33 : alphaPart 181 33 = 8062508278611656783576746 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_34 : alphaPart 181 34 = 7695728081086285912140311 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_35 : alphaPart 181 35 = 5708842609411082164304407 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_36 : alphaPart 181 36 = 6293605171188539905837735 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_37 : alphaPart 181 37 = 7597183828901120785329030 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_38 : alphaPart 181 38 = 9184587418991820673136534 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_39 : alphaPart 181 39 = 6876963495077420163718450 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_40 : alphaPart 181 40 = 6480222374884683745613336 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_41 : alphaPart 181 41 = 4400196930738695840499784 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_42 : alphaPart 181 42 = 5051031835979072090064496 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_43 : alphaPart 181 43 = 6620977623080408958949357 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_44 : alphaPart 181 44 = 6754666941529079572220145 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_45 : alphaPart 181 45 = 4580849439659834868552453 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_46 : alphaPart 181 46 = 7527650502078373909550404 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_47 : alphaPart 181 47 = 5236163160370562020096705 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_48 : alphaPart 181 48 = 6045002142568111511177327 := by
  rw [alpha_special_eq_181]
  decide +kernel
theorem alpha_part_181_49 : alphaPart 181 49 = 7222866698953140991446268 := by
  rw [alpha_special_eq_181]
  decide +kernel

def alphaValues181 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6274623431107364327941150 else (if b < 2 then 6323287819842934050823202 else 7024555912214419921444692)) else (if b < 4 then 6686469305234571516129123 else (if b < 5 then 7392357401596718433609242 else 6699242686387829017190034))) else (if b < 9 then (if b < 7 then 5965378077537088966256867 else (if b < 8 then 7045574401036213851127790 else 6302076908024883790067006)) else (if b < 10 then 8074255476922276676305954 else (if b < 11 then 6152960182508354003125054 else 5865174318127150069933968)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5282209591422354773499735 else (if b < 14 then 4800035075391283670049706 else 7223417428119586190774672)) else (if b < 16 then 7469242473364261527926953 else (if b < 17 then 6281589408696143067476306 else 4812997610141694837230738))) else (if b < 21 then (if b < 19 then 6548533274254454396364023 else (if b < 20 then 6559000464221657860843372 else 9037288572056727486563190)) else (if b < 23 then (if b < 22 then 5389715477195783226918430 else 7919291756560509247857170) else (if b < 24 then 7084532250547935873508325 else 5572835458966629931588249))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5680969268201566773187881 else (if b < 27 then 6750144529481646064334635 else 6409236047674677131774581)) else (if b < 29 then 6388432850620306126721374 else (if b < 30 then 5979879876796710627340856 else 6034191468037001323533415))) else (if b < 34 then (if b < 32 then 6240344346556104866189829 else (if b < 33 then 6640715385808101040602345 else 8062508278611656783576746)) else (if b < 35 then 7695728081086285912140311 else (if b < 36 then 5708842609411082164304407 else 6293605171188539905837735)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7597183828901120785329030 else (if b < 39 then 9184587418991820673136534 else 6876963495077420163718450)) else (if b < 41 then 6480222374884683745613336 else (if b < 42 then 4400196930738695840499784 else 5051031835979072090064496))) else (if b < 46 then (if b < 44 then 6620977623080408958949357 else (if b < 45 then 6754666941529079572220145 else 4580849439659834868552453)) else (if b < 48 then (if b < 47 then 7527650502078373909550404 else 5236163160370562020096705) else (if b < 49 then 6045002142568111511177327 else 7222866698953140991446268))))))

theorem alpha_row_181 : alphaRow 181 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 181 380000000000000000000000000 alphaValues181
  · intro b
    fin_cases b
    · exact alpha_part_181_0
    · exact alpha_part_181_1
    · exact alpha_part_181_2
    · exact alpha_part_181_3
    · exact alpha_part_181_4
    · exact alpha_part_181_5
    · exact alpha_part_181_6
    · exact alpha_part_181_7
    · exact alpha_part_181_8
    · exact alpha_part_181_9
    · exact alpha_part_181_10
    · exact alpha_part_181_11
    · exact alpha_part_181_12
    · exact alpha_part_181_13
    · exact alpha_part_181_14
    · exact alpha_part_181_15
    · exact alpha_part_181_16
    · exact alpha_part_181_17
    · exact alpha_part_181_18
    · exact alpha_part_181_19
    · exact alpha_part_181_20
    · exact alpha_part_181_21
    · exact alpha_part_181_22
    · exact alpha_part_181_23
    · exact alpha_part_181_24
    · exact alpha_part_181_25
    · exact alpha_part_181_26
    · exact alpha_part_181_27
    · exact alpha_part_181_28
    · exact alpha_part_181_29
    · exact alpha_part_181_30
    · exact alpha_part_181_31
    · exact alpha_part_181_32
    · exact alpha_part_181_33
    · exact alpha_part_181_34
    · exact alpha_part_181_35
    · exact alpha_part_181_36
    · exact alpha_part_181_37
    · exact alpha_part_181_38
    · exact alpha_part_181_39
    · exact alpha_part_181_40
    · exact alpha_part_181_41
    · exact alpha_part_181_42
    · exact alpha_part_181_43
    · exact alpha_part_181_44
    · exact alpha_part_181_45
    · exact alpha_part_181_46
    · exact alpha_part_181_47
    · exact alpha_part_181_48
    · exact alpha_part_181_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
