module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized171 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1318397616000483124067068 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r981 col / rDen col % 65536))) + (1241000498206238310786436 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r991 col / rDen col % 65536))) + (1048031339118828237240787 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1001 col / rDen col % 65536))) + (936322057886863486482327 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1011 col / rDen col % 65536))) + (1466124516897920249979724 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1021 col / rDen col % 65536))) + (1223636323286830811175742 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1031 col / rDen col % 65536))) + (1272840407041326761794886 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1041 col / rDen col % 65536))) + (1214689037943250642297504 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1051 col / rDen col % 65536))) + (1112109030839984521908582 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1061 col / rDen col % 65536))) + (1198625190378117841203158 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1071 col / rDen col % 65536))) + (1236952436559212686775711 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1081 col / rDen col % 65536))) + (1188025503820517388899076 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1091 col / rDen col % 65536))) + (781407954476778304230321 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1101 col / rDen col % 65536))) + (1195766626576431393148137 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1111 col / rDen col % 65536))) + (1213789275533596693121308 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1121 col / rDen col % 65536))) + (1233449100695598436944420 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1131 col / rDen col % 65536))) + (1043734448549073765530026 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1141 col / rDen col % 65536))) + (788065052078467850167732 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1151 col / rDen col % 65536))) + (1265796252780460831909620 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1161 col / rDen col % 65536))) + (1121963242229962508659376 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1171 col / rDen col % 65536))) + (1238239514717218140476338 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1181 col / rDen col % 65536))) + (1198781322441077617124448 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1191 col / rDen col % 65536))) + (1119093923861657184967414 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1201 col / rDen col % 65536))) + (1246229730209044287701116 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1211 col / rDen col % 65536))) + (1052320899470405342512711 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1221 col / rDen col % 65536))) + (1205702082318228086631271 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1231 col / rDen col % 65536))) + (1215756999299816555002768 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1241 col / rDen col % 65536))) + (1203639053904767595611178 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1251 col / rDen col % 65536))) + (1208113924122506286840109 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1261 col / rDen col % 65536))) + (1184646534475169625913036 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1271 col / rDen col % 65536))) + (1158452382013201851152600 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1281 col / rDen col % 65536))) + (1194858481718248598233568 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1291 col / rDen col % 65536))) + (1253335609962494029817605 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1301 col / rDen col % 65536))) + (954227365183966032531880 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1311 col / rDen col % 65536))) + (1093713868387815857085670 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1321 col / rDen col % 65536))) + (1211506141311099032314168 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1331 col / rDen col % 65536))) + (1259092138537359763197302 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1341 col / rDen col % 65536))) + (1173174133645160330744614 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1351 col / rDen col % 65536))) + (1210849995050310360804076 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1361 col / rDen col % 65536))) + (1203883520958514752995992 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1371 col / rDen col % 65536))) + (1301418276979889982373477 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1381 col / rDen col % 65536))) + (1191258406381979035543564 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1391 col / rDen col % 65536))) + (1187488859529770819093913 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1401 col / rDen col % 65536))) + (1323410265254259629189986 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1411 col / rDen col % 65536))) + (1378189378413190552023916 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1421 col / rDen col % 65536))) + (1193295145993397149092919 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1431 col / rDen col % 65536))) + (1208239123696839653192491 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1441 col / rDen col % 65536))) + (1195035942951607351888800 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1451 col / rDen col % 65536))) + (1144481563169500914673004 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176093787071265400667006318 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_171 (col : Nat) : specialized171 col = jrNat 171 col := by
  rfl

def alphaSpecial171 (b : Nat) : Nat :=
  sumNat (fun j => (specialized171 (20*b+j) - if 171 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_171 (b : Nat) : alphaPart 171 b = alphaSpecial171 b := by
  unfold alphaPart alphaSpecial171
  simp only [specialized_correct_171]

theorem alpha_part_171_0 : alphaPart 171 0 = 7211107545005207294359615 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_1 : alphaPart 171 1 = 6399826794125748719462973 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_2 : alphaPart 171 2 = 10025022302213141934031500 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_3 : alphaPart 171 3 = 7067542961715050803470063 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_4 : alphaPart 171 4 = 6094922835087231037964127 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_5 : alphaPart 171 5 = 6260932392429418498389248 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_6 : alphaPart 171 6 = 7048669168926788787516276 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_7 : alphaPart 171 7 = 8150455059917739790114878 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_8 : alphaPart 171 8 = 6768957141057971379473106 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_9 : alphaPart 171 9 = 8666901279481350288718069 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_10 : alphaPart 171 10 = 7665922998860053198474791 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_11 : alphaPart 171 11 = 5439607429843569785595538 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_12 : alphaPart 171 12 = 7463907290026495642845340 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_13 : alphaPart 171 13 = 9239644600532306555610133 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_14 : alphaPart 171 14 = 9604292900692447380012553 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_15 : alphaPart 171 15 = 8020747567249013972474132 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_16 : alphaPart 171 16 = 7581926435742294304706196 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_17 : alphaPart 171 17 = 6387110217746192223761256 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_18 : alphaPart 171 18 = 7478081661652804679525333 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_19 : alphaPart 171 19 = 6668478160646584910282499 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_20 : alphaPart 171 20 = 6699850814842361622012796 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_21 : alphaPart 171 21 = 8727339289710242796557282 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_22 : alphaPart 171 22 = 8674290735544980899859574 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_23 : alphaPart 171 23 = 5096010986354319376794781 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_24 : alphaPart 171 24 = 6864715269666331805279419 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_25 : alphaPart 171 25 = 6950251310561313053563541 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_26 : alphaPart 171 26 = 5990598466708151379247402 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_27 : alphaPart 171 27 = 4765159760871754810740597 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_28 : alphaPart 171 28 = 5804091252703335197542060 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_29 : alphaPart 171 29 = 6627672002558151565030360 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_30 : alphaPart 171 30 = 7574349765201893140127409 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_31 : alphaPart 171 31 = 6739839537732586636294364 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_32 : alphaPart 171 32 = 8317240367272631178878396 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_33 : alphaPart 171 33 = 6305842126281568160660972 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_34 : alphaPart 171 34 = 6079062109466932004202476 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_35 : alphaPart 171 35 = 7214779567534711681693490 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_36 : alphaPart 171 36 = 5421382895046867224457043 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_37 : alphaPart 171 37 = 8326117220754040712456341 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_38 : alphaPart 171 38 = 7675684600715307582801850 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_39 : alphaPart 171 39 = 7290077702739627534850438 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_40 : alphaPart 171 40 = 6789526808411483395856050 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_41 : alphaPart 171 41 = 5052441477898500611865099 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_42 : alphaPart 171 42 = 7942597400795769835384741 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_43 : alphaPart 171 43 = 7886213061289359261217990 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_44 : alphaPart 171 44 = 6603660519724063129198659 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_45 : alphaPart 171 45 = 8272064688295131157489454 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_46 : alphaPart 171 46 = 9361918912378230640607473 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_47 : alphaPart 171 47 = 6554093383743596784631740 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_48 : alphaPart 171 48 = 7019051948257883118054275 := by
  rw [alpha_special_eq_171]
  decide +kernel
theorem alpha_part_171_49 : alphaPart 171 49 = 9681733356419240986455534 := by
  rw [alpha_special_eq_171]
  decide +kernel

def alphaValues171 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7211107545005207294359615 else (if b < 2 then 6399826794125748719462973 else 10025022302213141934031500)) else (if b < 4 then 7067542961715050803470063 else (if b < 5 then 6094922835087231037964127 else 6260932392429418498389248))) else (if b < 9 then (if b < 7 then 7048669168926788787516276 else (if b < 8 then 8150455059917739790114878 else 6768957141057971379473106)) else (if b < 10 then 8666901279481350288718069 else (if b < 11 then 7665922998860053198474791 else 5439607429843569785595538)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7463907290026495642845340 else (if b < 14 then 9239644600532306555610133 else 9604292900692447380012553)) else (if b < 16 then 8020747567249013972474132 else (if b < 17 then 7581926435742294304706196 else 6387110217746192223761256))) else (if b < 21 then (if b < 19 then 7478081661652804679525333 else (if b < 20 then 6668478160646584910282499 else 6699850814842361622012796)) else (if b < 23 then (if b < 22 then 8727339289710242796557282 else 8674290735544980899859574) else (if b < 24 then 5096010986354319376794781 else 6864715269666331805279419))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6950251310561313053563541 else (if b < 27 then 5990598466708151379247402 else 4765159760871754810740597)) else (if b < 29 then 5804091252703335197542060 else (if b < 30 then 6627672002558151565030360 else 7574349765201893140127409))) else (if b < 34 then (if b < 32 then 6739839537732586636294364 else (if b < 33 then 8317240367272631178878396 else 6305842126281568160660972)) else (if b < 35 then 6079062109466932004202476 else (if b < 36 then 7214779567534711681693490 else 5421382895046867224457043)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8326117220754040712456341 else (if b < 39 then 7675684600715307582801850 else 7290077702739627534850438)) else (if b < 41 then 6789526808411483395856050 else (if b < 42 then 5052441477898500611865099 else 7942597400795769835384741))) else (if b < 46 then (if b < 44 then 7886213061289359261217990 else (if b < 45 then 6603660519724063129198659 else 8272064688295131157489454)) else (if b < 48 then (if b < 47 then 9361918912378230640607473 else 6554093383743596784631740) else (if b < 49 then 7019051948257883118054275 else 9681733356419240986455534))))))

theorem alpha_row_171 : alphaRow 171 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 171 380000000000000000000000000 alphaValues171
  · intro b
    fin_cases b
    · exact alpha_part_171_0
    · exact alpha_part_171_1
    · exact alpha_part_171_2
    · exact alpha_part_171_3
    · exact alpha_part_171_4
    · exact alpha_part_171_5
    · exact alpha_part_171_6
    · exact alpha_part_171_7
    · exact alpha_part_171_8
    · exact alpha_part_171_9
    · exact alpha_part_171_10
    · exact alpha_part_171_11
    · exact alpha_part_171_12
    · exact alpha_part_171_13
    · exact alpha_part_171_14
    · exact alpha_part_171_15
    · exact alpha_part_171_16
    · exact alpha_part_171_17
    · exact alpha_part_171_18
    · exact alpha_part_171_19
    · exact alpha_part_171_20
    · exact alpha_part_171_21
    · exact alpha_part_171_22
    · exact alpha_part_171_23
    · exact alpha_part_171_24
    · exact alpha_part_171_25
    · exact alpha_part_171_26
    · exact alpha_part_171_27
    · exact alpha_part_171_28
    · exact alpha_part_171_29
    · exact alpha_part_171_30
    · exact alpha_part_171_31
    · exact alpha_part_171_32
    · exact alpha_part_171_33
    · exact alpha_part_171_34
    · exact alpha_part_171_35
    · exact alpha_part_171_36
    · exact alpha_part_171_37
    · exact alpha_part_171_38
    · exact alpha_part_171_39
    · exact alpha_part_171_40
    · exact alpha_part_171_41
    · exact alpha_part_171_42
    · exact alpha_part_171_43
    · exact alpha_part_171_44
    · exact alpha_part_171_45
    · exact alpha_part_171_46
    · exact alpha_part_171_47
    · exact alpha_part_171_48
    · exact alpha_part_171_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
