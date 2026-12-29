module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized980 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r9 col / rDen col % 65536) + 1207280790295550882841024 * (r498 col / rDen col % 65536) + 1207559010025977144756952 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r19 col / rDen col % 65536) + 1277439340423520300058112 * (r508 col / rDen col % 65536) + 1285448869125283468253440 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r29 col / rDen col % 65536) + 1213581532886081483803807 * (r518 col / rDen col % 65536) + 1178696545070343567176210 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r39 col / rDen col % 65536) + 1310448664984179051198829 * (r528 col / rDen col % 65536) + 1068291728432172982380546 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r49 col / rDen col % 65536) + 1237918013264413631320467 * (r538 col / rDen col % 65536) + 1221888182289541369621716 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r59 col / rDen col % 65536) + 1215253742005835929625781 * (r548 col / rDen col % 65536) + 1217692743294375198936655 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r69 col / rDen col % 65536) + 1137502060268880962318646 * (r558 col / rDen col % 65536) + 1159115806254944623121726 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r79 col / rDen col % 65536) + 1255293165291921490573048 * (r568 col / rDen col % 65536) + 1275725771266251171160768 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r89 col / rDen col % 65536) + 1237827972069203429359216 * (r578 col / rDen col % 65536) + 1186623071466092320416352 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r99 col / rDen col % 65536) + 1223533646236169565030400 * (r588 col / rDen col % 65536) + 1237894222289043448703488 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r109 col / rDen col % 65536) + 1335154671087428888084532 * (r598 col / rDen col % 65536) + 966017405564190078363518 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r119 col / rDen col % 65536) + 1195807377759271296034151 * (r608 col / rDen col % 65536) + 1157878498799884037559166 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r129 col / rDen col % 65536) + 1215357996149211925036946 * (r618 col / rDen col % 65536) + 1203226213845806759412618 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r139 col / rDen col % 65536) + 1169599948719798246809232 * (r628 col / rDen col % 65536) + 1223243655950712978536080 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r149 col / rDen col % 65536) + 1330685483137332544803334 * (r638 col / rDen col % 65536) + 1254259276342926886314018 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r159 col / rDen col % 65536) + 1220086445886969423403652 * (r648 col / rDen col % 65536) + 1199090532444495634985675 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r169 col / rDen col % 65536) + 1087172267702318630689360 * (r658 col / rDen col % 65536) + 882923399766896142978808 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r179 col / rDen col % 65536) + 1199563027931487718685744 * (r668 col / rDen col % 65536) + 1159214951137453200979992 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r189 col / rDen col % 65536) + 1342147301874098533081015 * (r678 col / rDen col % 65536) + 1342156063954818583527247 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r199 col / rDen col % 65536) + 1491368497993483081439515 * (r688 col / rDen col % 65536) + 1279829345033921081749019 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r209 col / rDen col % 65536) + 1207435933929002969596433 * (r698 col / rDen col % 65536) + 1215131056932564370096587 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r219 col / rDen col % 65536) + 1029704055201101194215365 * (r708 col / rDen col % 65536) + 1163937055700599040385913 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r229 col / rDen col % 65536) + 1169010694434335388114607 * (r718 col / rDen col % 65536) + 1126455855172084257038437 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r239 col / rDen col % 65536) + 1130637589265480507321816 * (r728 col / rDen col % 65536) + 1277352620678848454179601 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r249 col / rDen col % 65536) + 1320610801591121785262953 * (r738 col / rDen col % 65536) + 1405346789307970989169184 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r259 col / rDen col % 65536) + 1260606513175958361271945 * (r748 col / rDen col % 65536) + 1183002499086294475552411 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r269 col / rDen col % 65536) + 1180759118375238358155896 * (r758 col / rDen col % 65536) + 1185335187260829039606756 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r279 col / rDen col % 65536) + 1167894153861889746621952 * (r768 col / rDen col % 65536) + 1173097067804136246919168 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r289 col / rDen col % 65536) + 1372810800870781073736381 * (r778 col / rDen col % 65536) + 1033695410720692515515644 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r299 col / rDen col % 65536) + 1203583635382144628789615 * (r788 col / rDen col % 65536) + 1262009349825949365462155 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r309 col / rDen col % 65536) + 1545486491580767854020844 * (r798 col / rDen col % 65536) + 1361629291738823562679816 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r319 col / rDen col % 65536) + 1211045483836488170307312 * (r808 col / rDen col % 65536) + 1220197109652992872224912 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r329 col / rDen col % 65536) + 1220436237226383156079222 * (r818 col / rDen col % 65536) + 1191699730291502459860377 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r339 col / rDen col % 65536) + 1196748204444973387098224 * (r828 col / rDen col % 65536) + 1222739561060494138569520 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r349 col / rDen col % 65536) + 1079796766661181298808271 * (r838 col / rDen col % 65536) + 884031709658064535430356 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r359 col / rDen col % 65536) + 1167001832577944518774906 * (r848 col / rDen col % 65536) + 1257911152916879464123396 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r369 col / rDen col % 65536) + 1189781671309202448191488 * (r858 col / rDen col % 65536) + 1131967822096296673021408 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r379 col / rDen col % 65536) + 1342287354146395489681932 * (r868 col / rDen col % 65536) + 1091538932970247633245740 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r389 col / rDen col % 65536) + 1261527377486556862127494 * (r878 col / rDen col % 65536) + 1237611703499877588107338 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r399 col / rDen col % 65536) + 1070748986462343068668888 * (r888 col / rDen col % 65536) + 1263984229266929899242718 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r409 col / rDen col % 65536) + 1231087701216497164189272 * (r898 col / rDen col % 65536) + 1221654558476607010088896 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r419 col / rDen col % 65536) + 1219992664481399865325376 * (r908 col / rDen col % 65536) + 1486254497412491681478576 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r429 col / rDen col % 65536) + 1076683670960453015100316 * (r918 col / rDen col % 65536) + 1161750501206170515290116 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r439 col / rDen col % 65536) + 1207206052386118233432256 * (r928 col / rDen col % 65536) + 1197202087720595190076288 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r449 col / rDen col % 65536) + 1264587270926393677634731 * (r938 col / rDen col % 65536) + 1207766038467607806888801 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r459 col / rDen col % 65536) + 1253711975221115216024153 * (r948 col / rDen col % 65536) + 1189094847313198857953959 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r469 col / rDen col % 65536) + 1188467244597058153740076 * (r958 col / rDen col % 65536) + 1167445934294223757476176 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r479 col / rDen col % 65536) + 1194245275590131953685382 * (r968 col / rDen col % 65536) + 1204722313402518411132982 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r489 col / rDen col % 65536) + 1198920362327564205123198 * (r978 col / rDen col % 65536) + 1207056088981622707360539 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178243150821130099869525930 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_980 (col : Nat) : specialized980 col = jrNat 980 col := by
  rfl

def alphaSpecial980 (b : Nat) : Nat :=
  sumNat (fun j => (specialized980 (20*b+j) - if 980 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_980 (b : Nat) : alphaPart 980 b = alphaSpecial980 b := by
  unfold alphaPart alphaSpecial980
  simp only [specialized_correct_980]

theorem alpha_part_980_0 : alphaPart 980 0 = 5997222408422018232996353 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_1 : alphaPart 980 1 = 6047728096376532972850137 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_2 : alphaPart 980 2 = 7232363556947595246983210 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_3 : alphaPart 980 3 = 4792864137665516547190914 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_4 : alphaPart 980 4 = 5263703363895632404959274 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_5 : alphaPart 980 5 = 7322522912065860947357971 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_6 : alphaPart 980 6 = 7372792657463938911219237 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_7 : alphaPart 980 7 = 5640156263821000584063786 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_8 : alphaPart 980 8 = 4834100780786079343878136 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_9 : alphaPart 980 9 = 6961532068096854683556611 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_10 : alphaPart 980 10 = 6616570817964755833496891 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_11 : alphaPart 980 11 = 5171795025116507280352488 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_12 : alphaPart 980 12 = 5346306880998793983271589 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_13 : alphaPart 980 13 = 5223759181070904036983028 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_14 : alphaPart 980 14 = 7324460958178406613422590 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_15 : alphaPart 980 15 = 6425766005498062706669672 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_16 : alphaPart 980 16 = 5764143532164951701881856 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_17 : alphaPart 980 17 = 6020674995365873737005183 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_18 : alphaPart 980 18 = 6069247852854646033205857 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_19 : alphaPart 980 19 = 5841310499305406836836622 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_20 : alphaPart 980 20 = 4993200354541538635320421 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_21 : alphaPart 980 21 = 6273891129429601946133011 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_22 : alphaPart 980 22 = 5501753219484550305108339 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_23 : alphaPart 980 23 = 7175293314028205122092099 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_24 : alphaPart 980 24 = 7755882132664973906222779 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_25 : alphaPart 980 25 = 5799667731446387593327947 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_26 : alphaPart 980 26 = 6271922224543661631508570 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_27 : alphaPart 980 27 = 7357299534251113889137173 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_28 : alphaPart 980 28 = 5151005017485477842919751 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_29 : alphaPart 980 29 = 5718535805227553916626392 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_30 : alphaPart 980 30 = 7003681261277090354953877 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_31 : alphaPart 980 31 = 4880949125620401984892816 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_32 : alphaPart 980 32 = 5470286675136712719266561 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_33 : alphaPart 980 33 = 5499042182874719503909609 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_34 : alphaPart 980 34 = 5779264262883339823920522 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_35 : alphaPart 980 35 = 5056421064344777184393243 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_36 : alphaPart 980 36 = 6093562962208947121664762 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_37 : alphaPart 980 37 = 6640112129052039751660671 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_38 : alphaPart 980 38 = 5594104441057127045086108 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_39 : alphaPart 980 39 = 6271978613159563877370891 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_40 : alphaPart 980 40 = 6526323150530872753273873 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_41 : alphaPart 980 41 = 7582282804483585351645108 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_42 : alphaPart 980 42 = 6812516738063619203207445 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_43 : alphaPart 980 43 = 7956450753309208912917101 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_44 : alphaPart 980 44 = 4382756953045179458844125 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_45 : alphaPart 980 45 = 7699997136635006996796717 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_46 : alphaPart 980 46 = 5830001811290278094307651 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_47 : alphaPart 980 47 = 5045821846628617946834543 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_48 : alphaPart 980 48 = 6490599161020391876321997 := by
  rw [alpha_special_eq_980]
  decide +kernel
theorem alpha_part_980_49 : alphaPart 980 49 = 6217496031008924774849927 := by
  rw [alpha_special_eq_980]
  decide +kernel

def alphaValues980 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5997222408422018232996353 else (if b < 2 then 6047728096376532972850137 else 7232363556947595246983210)) else (if b < 4 then 4792864137665516547190914 else (if b < 5 then 5263703363895632404959274 else 7322522912065860947357971))) else (if b < 9 then (if b < 7 then 7372792657463938911219237 else (if b < 8 then 5640156263821000584063786 else 4834100780786079343878136)) else (if b < 10 then 6961532068096854683556611 else (if b < 11 then 6616570817964755833496891 else 5171795025116507280352488)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5346306880998793983271589 else (if b < 14 then 5223759181070904036983028 else 7324460958178406613422590)) else (if b < 16 then 6425766005498062706669672 else (if b < 17 then 5764143532164951701881856 else 6020674995365873737005183))) else (if b < 21 then (if b < 19 then 6069247852854646033205857 else (if b < 20 then 5841310499305406836836622 else 4993200354541538635320421)) else (if b < 23 then (if b < 22 then 6273891129429601946133011 else 5501753219484550305108339) else (if b < 24 then 7175293314028205122092099 else 7755882132664973906222779))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5799667731446387593327947 else (if b < 27 then 6271922224543661631508570 else 7357299534251113889137173)) else (if b < 29 then 5151005017485477842919751 else (if b < 30 then 5718535805227553916626392 else 7003681261277090354953877))) else (if b < 34 then (if b < 32 then 4880949125620401984892816 else (if b < 33 then 5470286675136712719266561 else 5499042182874719503909609)) else (if b < 35 then 5779264262883339823920522 else (if b < 36 then 5056421064344777184393243 else 6093562962208947121664762)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6640112129052039751660671 else (if b < 39 then 5594104441057127045086108 else 6271978613159563877370891)) else (if b < 41 then 6526323150530872753273873 else (if b < 42 then 7582282804483585351645108 else 6812516738063619203207445))) else (if b < 46 then (if b < 44 then 7956450753309208912917101 else (if b < 45 then 4382756953045179458844125 else 7699997136635006996796717)) else (if b < 48 then (if b < 47 then 5830001811290278094307651 else 5045821846628617946834543) else (if b < 49 then 6490599161020391876321997 else 6217496031008924774849927))))))

theorem alpha_row_980 : alphaRow 980 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 980 380000000000000000000000000 alphaValues980
  · intro b
    fin_cases b
    · exact alpha_part_980_0
    · exact alpha_part_980_1
    · exact alpha_part_980_2
    · exact alpha_part_980_3
    · exact alpha_part_980_4
    · exact alpha_part_980_5
    · exact alpha_part_980_6
    · exact alpha_part_980_7
    · exact alpha_part_980_8
    · exact alpha_part_980_9
    · exact alpha_part_980_10
    · exact alpha_part_980_11
    · exact alpha_part_980_12
    · exact alpha_part_980_13
    · exact alpha_part_980_14
    · exact alpha_part_980_15
    · exact alpha_part_980_16
    · exact alpha_part_980_17
    · exact alpha_part_980_18
    · exact alpha_part_980_19
    · exact alpha_part_980_20
    · exact alpha_part_980_21
    · exact alpha_part_980_22
    · exact alpha_part_980_23
    · exact alpha_part_980_24
    · exact alpha_part_980_25
    · exact alpha_part_980_26
    · exact alpha_part_980_27
    · exact alpha_part_980_28
    · exact alpha_part_980_29
    · exact alpha_part_980_30
    · exact alpha_part_980_31
    · exact alpha_part_980_32
    · exact alpha_part_980_33
    · exact alpha_part_980_34
    · exact alpha_part_980_35
    · exact alpha_part_980_36
    · exact alpha_part_980_37
    · exact alpha_part_980_38
    · exact alpha_part_980_39
    · exact alpha_part_980_40
    · exact alpha_part_980_41
    · exact alpha_part_980_42
    · exact alpha_part_980_43
    · exact alpha_part_980_44
    · exact alpha_part_980_45
    · exact alpha_part_980_46
    · exact alpha_part_980_47
    · exact alpha_part_980_48
    · exact alpha_part_980_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
