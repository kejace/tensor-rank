module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized168 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178085700767770671198214693 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_168 (col : Nat) : specialized168 col = jrNat 168 col := by
  rfl

def alphaSpecial168 (b : Nat) : Nat :=
  sumNat (fun j => (specialized168 (20*b+j) - if 168 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_168 (b : Nat) : alphaPart 168 b = alphaSpecial168 b := by
  unfold alphaPart alphaSpecial168
  simp only [specialized_correct_168]

theorem alpha_part_168_0 : alphaPart 168 0 = 4763957848244999676937823 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_1 : alphaPart 168 1 = 6800804796544748244018915 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_2 : alphaPart 168 2 = 4959315430182125393402783 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_3 : alphaPart 168 3 = 6985591204602771497419389 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_4 : alphaPart 168 4 = 4130702755138183910910723 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_5 : alphaPart 168 5 = 6744271349825597836609888 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_6 : alphaPart 168 6 = 4163020633448980718012070 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_7 : alphaPart 168 7 = 6759680838532045595062133 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_8 : alphaPart 168 8 = 4898500977795924063140254 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_9 : alphaPart 168 9 = 4892451585986133536963725 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_10 : alphaPart 168 10 = 5008153325503326809693767 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_11 : alphaPart 168 11 = 6156962714232598531200671 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_12 : alphaPart 168 12 = 3877075113771310603549125 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_13 : alphaPart 168 13 = 5820736033774040849440995 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_14 : alphaPart 168 14 = 5408435961236767374270826 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_15 : alphaPart 168 15 = 3592856618272908420659477 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_16 : alphaPart 168 16 = 6282478439987587117200763 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_17 : alphaPart 168 17 = 5781446296460725913637634 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_18 : alphaPart 168 18 = 8862212961618817314456861 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_19 : alphaPart 168 19 = 7439087678274965335250136 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_20 : alphaPart 168 20 = 4915898466939126535030000 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_21 : alphaPart 168 21 = 5133745932374648388918379 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_22 : alphaPart 168 22 = 4162404024142900433429332 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_23 : alphaPart 168 23 = 4683631373891100057536369 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_24 : alphaPart 168 24 = 6498483194873139160852849 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_25 : alphaPart 168 25 = 5055133289265091428892630 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_26 : alphaPart 168 26 = 7887067843522010120166450 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_27 : alphaPart 168 27 = 3883079936133652200946715 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_28 : alphaPart 168 28 = 5879562798492606025868080 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_29 : alphaPart 168 29 = 4526476259803365935403204 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_30 : alphaPart 168 30 = 5541189677862315886668238 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_31 : alphaPart 168 31 = 5799671952027840427711496 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_32 : alphaPart 168 32 = 5732486816739733073911028 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_33 : alphaPart 168 33 = 4887833316858581133647765 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_34 : alphaPart 168 34 = 4736026018934454078947659 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_35 : alphaPart 168 35 = 5824952294870429965340136 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_36 : alphaPart 168 36 = 3074267813685661952910768 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_37 : alphaPart 168 37 = 5195730850241620620423873 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_38 : alphaPart 168 38 = 4791151434590988614331629 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_39 : alphaPart 168 39 = 5077041106721755217900172 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_40 : alphaPart 168 40 = 6585113102642178545096800 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_41 : alphaPart 168 41 = 7081928058705106800645113 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_42 : alphaPart 168 42 = 4421475703972487247416132 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_43 : alphaPart 168 43 = 6786362245400580049002253 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_44 : alphaPart 168 44 = 5721984255526411023733637 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_45 : alphaPart 168 45 = 5397971978770764158901536 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_46 : alphaPart 168 46 = 7340163520963221652689494 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_47 : alphaPart 168 47 = 4476364553538980257466089 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_48 : alphaPart 168 48 = 5162791090980040022488848 := by
  rw [alpha_special_eq_168]
  decide +kernel
theorem alpha_part_168_49 : alphaPart 168 49 = 6011581518759588483172733 := by
  rw [alpha_special_eq_168]
  decide +kernel

def alphaValues168 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4763957848244999676937823 else (if b < 2 then 6800804796544748244018915 else 4959315430182125393402783)) else (if b < 4 then 6985591204602771497419389 else (if b < 5 then 4130702755138183910910723 else 6744271349825597836609888))) else (if b < 9 then (if b < 7 then 4163020633448980718012070 else (if b < 8 then 6759680838532045595062133 else 4898500977795924063140254)) else (if b < 10 then 4892451585986133536963725 else (if b < 11 then 5008153325503326809693767 else 6156962714232598531200671)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3877075113771310603549125 else (if b < 14 then 5820736033774040849440995 else 5408435961236767374270826)) else (if b < 16 then 3592856618272908420659477 else (if b < 17 then 6282478439987587117200763 else 5781446296460725913637634))) else (if b < 21 then (if b < 19 then 8862212961618817314456861 else (if b < 20 then 7439087678274965335250136 else 4915898466939126535030000)) else (if b < 23 then (if b < 22 then 5133745932374648388918379 else 4162404024142900433429332) else (if b < 24 then 4683631373891100057536369 else 6498483194873139160852849))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5055133289265091428892630 else (if b < 27 then 7887067843522010120166450 else 3883079936133652200946715)) else (if b < 29 then 5879562798492606025868080 else (if b < 30 then 4526476259803365935403204 else 5541189677862315886668238))) else (if b < 34 then (if b < 32 then 5799671952027840427711496 else (if b < 33 then 5732486816739733073911028 else 4887833316858581133647765)) else (if b < 35 then 4736026018934454078947659 else (if b < 36 then 5824952294870429965340136 else 3074267813685661952910768)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5195730850241620620423873 else (if b < 39 then 4791151434590988614331629 else 5077041106721755217900172)) else (if b < 41 then 6585113102642178545096800 else (if b < 42 then 7081928058705106800645113 else 4421475703972487247416132))) else (if b < 46 then (if b < 44 then 6786362245400580049002253 else (if b < 45 then 5721984255526411023733637 else 5397971978770764158901536)) else (if b < 48 then (if b < 47 then 7340163520963221652689494 else 4476364553538980257466089) else (if b < 49 then 5162791090980040022488848 else 6011581518759588483172733))))))

theorem alpha_row_168 : alphaRow 168 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 168 380000000000000000000000000 alphaValues168
  · intro b
    fin_cases b
    · exact alpha_part_168_0
    · exact alpha_part_168_1
    · exact alpha_part_168_2
    · exact alpha_part_168_3
    · exact alpha_part_168_4
    · exact alpha_part_168_5
    · exact alpha_part_168_6
    · exact alpha_part_168_7
    · exact alpha_part_168_8
    · exact alpha_part_168_9
    · exact alpha_part_168_10
    · exact alpha_part_168_11
    · exact alpha_part_168_12
    · exact alpha_part_168_13
    · exact alpha_part_168_14
    · exact alpha_part_168_15
    · exact alpha_part_168_16
    · exact alpha_part_168_17
    · exact alpha_part_168_18
    · exact alpha_part_168_19
    · exact alpha_part_168_20
    · exact alpha_part_168_21
    · exact alpha_part_168_22
    · exact alpha_part_168_23
    · exact alpha_part_168_24
    · exact alpha_part_168_25
    · exact alpha_part_168_26
    · exact alpha_part_168_27
    · exact alpha_part_168_28
    · exact alpha_part_168_29
    · exact alpha_part_168_30
    · exact alpha_part_168_31
    · exact alpha_part_168_32
    · exact alpha_part_168_33
    · exact alpha_part_168_34
    · exact alpha_part_168_35
    · exact alpha_part_168_36
    · exact alpha_part_168_37
    · exact alpha_part_168_38
    · exact alpha_part_168_39
    · exact alpha_part_168_40
    · exact alpha_part_168_41
    · exact alpha_part_168_42
    · exact alpha_part_168_43
    · exact alpha_part_168_44
    · exact alpha_part_168_45
    · exact alpha_part_168_46
    · exact alpha_part_168_47
    · exact alpha_part_168_48
    · exact alpha_part_168_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
