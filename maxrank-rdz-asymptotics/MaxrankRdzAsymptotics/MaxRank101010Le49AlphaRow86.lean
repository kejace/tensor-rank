module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized86 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176922160260580157810920688 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_86 (col : Nat) : specialized86 col = jrNat 86 col := by
  rfl

def alphaSpecial86 (b : Nat) : Nat :=
  sumNat (fun j => (specialized86 (20*b+j) - if 86 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_86 (b : Nat) : alphaPart 86 b = alphaSpecial86 b := by
  unfold alphaPart alphaSpecial86
  simp only [specialized_correct_86]

theorem alpha_part_86_0 : alphaPart 86 0 = 6942195549393475297378696 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_1 : alphaPart 86 1 = 8317392574718684496670018 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_2 : alphaPart 86 2 = 4795649703852118846512019 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_3 : alphaPart 86 3 = 5040220818879854139020785 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_4 : alphaPart 86 4 = 7904838013062194501092747 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_5 : alphaPart 86 5 = 4977637947139076140381112 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_6 : alphaPart 86 6 = 8635655890540820391983982 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_7 : alphaPart 86 7 = 7542418818685495444781448 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_8 : alphaPart 86 8 = 6627242294744063980289854 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_9 : alphaPart 86 9 = 6442674875478829118549570 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_10 : alphaPart 86 10 = 8338688567971759920189963 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_11 : alphaPart 86 11 = 7358325607953861896176909 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_12 : alphaPart 86 12 = 5510083170806751710344531 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_13 : alphaPart 86 13 = 5445384887357425390131617 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_14 : alphaPart 86 14 = 6066529048894421187573943 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_15 : alphaPart 86 15 = 6365787288997024926306655 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_16 : alphaPart 86 16 = 6022709101202977595045998 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_17 : alphaPart 86 17 = 5266773815718200681439330 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_18 : alphaPart 86 18 = 6439776135849013879796929 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_19 : alphaPart 86 19 = 7338699756353178580003099 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_20 : alphaPart 86 20 = 5036351392366868069287595 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_21 : alphaPart 86 21 = 6939222033609849068475784 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_22 : alphaPart 86 22 = 5042103525586771158139335 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_23 : alphaPart 86 23 = 6866876716492477241942917 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_24 : alphaPart 86 24 = 5294237542441440925264231 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_25 : alphaPart 86 25 = 6522203141891259867402720 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_26 : alphaPart 86 26 = 8710527083140861420572501 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_27 : alphaPart 86 27 = 6582686899345302860848675 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_28 : alphaPart 86 28 = 7867725139968500026242181 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_29 : alphaPart 86 29 = 6584804068800626080950600 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_30 : alphaPart 86 30 = 5912043887514029063540385 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_31 : alphaPart 86 31 = 6107632127327859326295432 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_32 : alphaPart 86 32 = 5644847792064686177992073 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_33 : alphaPart 86 33 = 5993668912856697863107535 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_34 : alphaPart 86 34 = 8838880497057699016197134 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_35 : alphaPart 86 35 = 5121064298577149029121040 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_36 : alphaPart 86 36 = 6655158370617299495692957 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_37 : alphaPart 86 37 = 5989769880693041980569609 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_38 : alphaPart 86 38 = 5960384883372595699731179 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_39 : alphaPart 86 39 = 6611230457481253235944166 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_40 : alphaPart 86 40 = 5580175164520952218006553 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_41 : alphaPart 86 41 = 7141027405052361972519567 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_42 : alphaPart 86 42 = 7227341064278263387581861 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_43 : alphaPart 86 43 = 6352156665252648499703055 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_44 : alphaPart 86 44 = 8018589316079568148125758 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_45 : alphaPart 86 45 = 6408262024975737571947009 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_46 : alphaPart 86 46 = 6735178579989497558566466 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_47 : alphaPart 86 47 = 6501609332420059107206210 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_48 : alphaPart 86 48 = 5579522045244308832943676 := by
  rw [alpha_special_eq_86]
  decide +kernel
theorem alpha_part_86_49 : alphaPart 86 49 = 5581593705397555482542378 := by
  rw [alpha_special_eq_86]
  decide +kernel

def alphaValues86 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6942195549393475297378696 else (if b < 2 then 8317392574718684496670018 else 4795649703852118846512019)) else (if b < 4 then 5040220818879854139020785 else (if b < 5 then 7904838013062194501092747 else 4977637947139076140381112))) else (if b < 9 then (if b < 7 then 8635655890540820391983982 else (if b < 8 then 7542418818685495444781448 else 6627242294744063980289854)) else (if b < 10 then 6442674875478829118549570 else (if b < 11 then 8338688567971759920189963 else 7358325607953861896176909)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5510083170806751710344531 else (if b < 14 then 5445384887357425390131617 else 6066529048894421187573943)) else (if b < 16 then 6365787288997024926306655 else (if b < 17 then 6022709101202977595045998 else 5266773815718200681439330))) else (if b < 21 then (if b < 19 then 6439776135849013879796929 else (if b < 20 then 7338699756353178580003099 else 5036351392366868069287595)) else (if b < 23 then (if b < 22 then 6939222033609849068475784 else 5042103525586771158139335) else (if b < 24 then 6866876716492477241942917 else 5294237542441440925264231))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6522203141891259867402720 else (if b < 27 then 8710527083140861420572501 else 6582686899345302860848675)) else (if b < 29 then 7867725139968500026242181 else (if b < 30 then 6584804068800626080950600 else 5912043887514029063540385))) else (if b < 34 then (if b < 32 then 6107632127327859326295432 else (if b < 33 then 5644847792064686177992073 else 5993668912856697863107535)) else (if b < 35 then 8838880497057699016197134 else (if b < 36 then 5121064298577149029121040 else 6655158370617299495692957)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5989769880693041980569609 else (if b < 39 then 5960384883372595699731179 else 6611230457481253235944166)) else (if b < 41 then 5580175164520952218006553 else (if b < 42 then 7141027405052361972519567 else 7227341064278263387581861))) else (if b < 46 then (if b < 44 then 6352156665252648499703055 else (if b < 45 then 8018589316079568148125758 else 6408262024975737571947009)) else (if b < 48 then (if b < 47 then 6735178579989497558566466 else 6501609332420059107206210) else (if b < 49 then 5579522045244308832943676 else 5581593705397555482542378))))))

theorem alpha_row_86 : alphaRow 86 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 86 380000000000000000000000000 alphaValues86
  · intro b
    fin_cases b
    · exact alpha_part_86_0
    · exact alpha_part_86_1
    · exact alpha_part_86_2
    · exact alpha_part_86_3
    · exact alpha_part_86_4
    · exact alpha_part_86_5
    · exact alpha_part_86_6
    · exact alpha_part_86_7
    · exact alpha_part_86_8
    · exact alpha_part_86_9
    · exact alpha_part_86_10
    · exact alpha_part_86_11
    · exact alpha_part_86_12
    · exact alpha_part_86_13
    · exact alpha_part_86_14
    · exact alpha_part_86_15
    · exact alpha_part_86_16
    · exact alpha_part_86_17
    · exact alpha_part_86_18
    · exact alpha_part_86_19
    · exact alpha_part_86_20
    · exact alpha_part_86_21
    · exact alpha_part_86_22
    · exact alpha_part_86_23
    · exact alpha_part_86_24
    · exact alpha_part_86_25
    · exact alpha_part_86_26
    · exact alpha_part_86_27
    · exact alpha_part_86_28
    · exact alpha_part_86_29
    · exact alpha_part_86_30
    · exact alpha_part_86_31
    · exact alpha_part_86_32
    · exact alpha_part_86_33
    · exact alpha_part_86_34
    · exact alpha_part_86_35
    · exact alpha_part_86_36
    · exact alpha_part_86_37
    · exact alpha_part_86_38
    · exact alpha_part_86_39
    · exact alpha_part_86_40
    · exact alpha_part_86_41
    · exact alpha_part_86_42
    · exact alpha_part_86_43
    · exact alpha_part_86_44
    · exact alpha_part_86_45
    · exact alpha_part_86_46
    · exact alpha_part_86_47
    · exact alpha_part_86_48
    · exact alpha_part_86_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
