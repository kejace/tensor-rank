module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized80 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178629763937424292418839222 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_80 (col : Nat) : specialized80 col = jrNat 80 col := by
  rfl

def alphaSpecial80 (b : Nat) : Nat :=
  sumNat (fun j => (specialized80 (20*b+j) - if 80 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_80 (b : Nat) : alphaPart 80 b = alphaSpecial80 b := by
  unfold alphaPart alphaSpecial80
  simp only [specialized_correct_80]

theorem alpha_part_80_0 : alphaPart 80 0 = 6631465918447967441770809 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_1 : alphaPart 80 1 = 6549443328752693995515772 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_2 : alphaPart 80 2 = 5444630519836124019842384 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_3 : alphaPart 80 3 = 7813683267996462173497152 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_4 : alphaPart 80 4 = 6303122480562879806941245 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_5 : alphaPart 80 5 = 5972186415254515758181949 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_6 : alphaPart 80 6 = 5777627336554322616041089 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_7 : alphaPart 80 7 = 5379704278720576775935127 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_8 : alphaPart 80 8 = 4715118392859857018443804 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_9 : alphaPart 80 9 = 7050180397846597477154379 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_10 : alphaPart 80 10 = 6170623414625645676701035 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_11 : alphaPart 80 11 = 5737686803722203107053599 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_12 : alphaPart 80 12 = 7789032224646535728557718 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_13 : alphaPart 80 13 = 7088946183285164003278356 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_14 : alphaPart 80 14 = 6329838055021672121378534 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_15 : alphaPart 80 15 = 8055813737155793768765731 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_16 : alphaPart 80 16 = 5231486341844352526639744 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_17 : alphaPart 80 17 = 7340898232685306611648952 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_18 : alphaPart 80 18 = 8070823077409852367249609 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_19 : alphaPart 80 19 = 6607121533976176104721428 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_20 : alphaPart 80 20 = 8258255902995925694478508 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_21 : alphaPart 80 21 = 6003011246743531976688717 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_22 : alphaPart 80 22 = 6584189575945098457367361 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_23 : alphaPart 80 23 = 5242363225612653924455582 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_24 : alphaPart 80 24 = 4259434731588814210673469 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_25 : alphaPart 80 25 = 6435142232189648385737025 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_26 : alphaPart 80 26 = 6765609621201856760654748 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_27 : alphaPart 80 27 = 6429681667692570750801335 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_28 : alphaPart 80 28 = 6937752405556385887352047 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_29 : alphaPart 80 29 = 4952213767283560253580255 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_30 : alphaPart 80 30 = 6100829435214615639861340 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_31 : alphaPart 80 31 = 6537691137130132923354661 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_32 : alphaPart 80 32 = 6566745092476630979401728 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_33 : alphaPart 80 33 = 6824256508831082515432938 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_34 : alphaPart 80 34 = 7098707606082379407917511 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_35 : alphaPart 80 35 = 7181844369585155756298179 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_36 : alphaPart 80 36 = 6997240416992981562710194 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_37 : alphaPart 80 37 = 6534155365322279764104814 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_38 : alphaPart 80 38 = 7438863724285427639844448 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_39 : alphaPart 80 39 = 5659881185984815955181776 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_40 : alphaPart 80 40 = 7907274772641217198387836 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_41 : alphaPart 80 41 = 7221049572026632392690387 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_42 : alphaPart 80 42 = 5188802545835896695319140 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_43 : alphaPart 80 43 = 5695610964849602398172235 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_44 : alphaPart 80 44 = 6167036579496869081675144 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_45 : alphaPart 80 45 = 5628640952848210708816611 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_46 : alphaPart 80 46 = 4812595405901689515969789 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_47 : alphaPart 80 47 = 6882234608061267396742112 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_48 : alphaPart 80 48 = 4206407735959082292048386 := by
  rw [alpha_special_eq_80]
  decide +kernel
theorem alpha_part_80_49 : alphaPart 80 49 = 6924265425170276496328342 := by
  rw [alpha_special_eq_80]
  decide +kernel

def alphaValues80 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6631465918447967441770809 else (if b < 2 then 6549443328752693995515772 else 5444630519836124019842384)) else (if b < 4 then 7813683267996462173497152 else (if b < 5 then 6303122480562879806941245 else 5972186415254515758181949))) else (if b < 9 then (if b < 7 then 5777627336554322616041089 else (if b < 8 then 5379704278720576775935127 else 4715118392859857018443804)) else (if b < 10 then 7050180397846597477154379 else (if b < 11 then 6170623414625645676701035 else 5737686803722203107053599)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7789032224646535728557718 else (if b < 14 then 7088946183285164003278356 else 6329838055021672121378534)) else (if b < 16 then 8055813737155793768765731 else (if b < 17 then 5231486341844352526639744 else 7340898232685306611648952))) else (if b < 21 then (if b < 19 then 8070823077409852367249609 else (if b < 20 then 6607121533976176104721428 else 8258255902995925694478508)) else (if b < 23 then (if b < 22 then 6003011246743531976688717 else 6584189575945098457367361) else (if b < 24 then 5242363225612653924455582 else 4259434731588814210673469))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6435142232189648385737025 else (if b < 27 then 6765609621201856760654748 else 6429681667692570750801335)) else (if b < 29 then 6937752405556385887352047 else (if b < 30 then 4952213767283560253580255 else 6100829435214615639861340))) else (if b < 34 then (if b < 32 then 6537691137130132923354661 else (if b < 33 then 6566745092476630979401728 else 6824256508831082515432938)) else (if b < 35 then 7098707606082379407917511 else (if b < 36 then 7181844369585155756298179 else 6997240416992981562710194)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6534155365322279764104814 else (if b < 39 then 7438863724285427639844448 else 5659881185984815955181776)) else (if b < 41 then 7907274772641217198387836 else (if b < 42 then 7221049572026632392690387 else 5188802545835896695319140))) else (if b < 46 then (if b < 44 then 5695610964849602398172235 else (if b < 45 then 6167036579496869081675144 else 5628640952848210708816611)) else (if b < 48 then (if b < 47 then 4812595405901689515969789 else 6882234608061267396742112) else (if b < 49 then 4206407735959082292048386 else 6924265425170276496328342))))))

theorem alpha_row_80 : alphaRow 80 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 80 380000000000000000000000000 alphaValues80
  · intro b
    fin_cases b
    · exact alpha_part_80_0
    · exact alpha_part_80_1
    · exact alpha_part_80_2
    · exact alpha_part_80_3
    · exact alpha_part_80_4
    · exact alpha_part_80_5
    · exact alpha_part_80_6
    · exact alpha_part_80_7
    · exact alpha_part_80_8
    · exact alpha_part_80_9
    · exact alpha_part_80_10
    · exact alpha_part_80_11
    · exact alpha_part_80_12
    · exact alpha_part_80_13
    · exact alpha_part_80_14
    · exact alpha_part_80_15
    · exact alpha_part_80_16
    · exact alpha_part_80_17
    · exact alpha_part_80_18
    · exact alpha_part_80_19
    · exact alpha_part_80_20
    · exact alpha_part_80_21
    · exact alpha_part_80_22
    · exact alpha_part_80_23
    · exact alpha_part_80_24
    · exact alpha_part_80_25
    · exact alpha_part_80_26
    · exact alpha_part_80_27
    · exact alpha_part_80_28
    · exact alpha_part_80_29
    · exact alpha_part_80_30
    · exact alpha_part_80_31
    · exact alpha_part_80_32
    · exact alpha_part_80_33
    · exact alpha_part_80_34
    · exact alpha_part_80_35
    · exact alpha_part_80_36
    · exact alpha_part_80_37
    · exact alpha_part_80_38
    · exact alpha_part_80_39
    · exact alpha_part_80_40
    · exact alpha_part_80_41
    · exact alpha_part_80_42
    · exact alpha_part_80_43
    · exact alpha_part_80_44
    · exact alpha_part_80_45
    · exact alpha_part_80_46
    · exact alpha_part_80_47
    · exact alpha_part_80_48
    · exact alpha_part_80_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
