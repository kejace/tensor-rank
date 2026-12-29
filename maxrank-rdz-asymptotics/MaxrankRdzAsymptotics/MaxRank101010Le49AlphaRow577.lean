module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized577 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1173194837210183080317340 * (r5 col / rDen col % 65536) + 1142759785182944097500728 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r987 col / rDen col % 65536))) + (1226377679585603405744090 * (r15 col / rDen col % 65536) + 1199007379749361814605404 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r997 col / rDen col % 65536))) + (1299132387971749706888041 * (r25 col / rDen col % 65536) + 1134724544639030290898481 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1007 col / rDen col % 65536))) + (1221144557446662228012572 * (r35 col / rDen col % 65536) + 1206304553197477867916092 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1017 col / rDen col % 65536))) + (1103724982169877850648944 * (r45 col / rDen col % 65536) + 1248035775755404951570828 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1027 col / rDen col % 65536))) + (1242801400861818040086004 * (r55 col / rDen col % 65536) + 1301094466605337769184496 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1037 col / rDen col % 65536))) + (1253495846591870843136726 * (r65 col / rDen col % 65536) + 1078838398243727576649701 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1047 col / rDen col % 65536))) + (1195050011392901009757856 * (r75 col / rDen col % 65536) + 1429992046937367809578176 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1057 col / rDen col % 65536))) + (1223637437556119959239206 * (r85 col / rDen col % 65536) + 1185416213085943357087336 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1067 col / rDen col % 65536))) + (1213807919362462509475454 * (r95 col / rDen col % 65536) + 1208524913671808396555281 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1077 col / rDen col % 65536))) + (1231313380985844746968081 * (r105 col / rDen col % 65536) + 1251518600385402178873936 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1087 col / rDen col % 65536))) + (1068755558725205595290276 * (r115 col / rDen col % 65536) + 921806900556026883220873 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1097 col / rDen col % 65536))) + (1420744933001993461400164 * (r125 col / rDen col % 65536) + 1186177405467447955376644 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1107 col / rDen col % 65536))) + (1196903503614750441490094 * (r135 col / rDen col % 65536) + 1232979425038087446259118 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1117 col / rDen col % 65536))) + (992874490522109112484985 * (r145 col / rDen col % 65536) + 1291698863262589983419387 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1127 col / rDen col % 65536))) + (1241577031894617290731764 * (r155 col / rDen col % 65536) + 1283669217584524803725832 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1137 col / rDen col % 65536))) + (1354377561295578432391072 * (r165 col / rDen col % 65536) + 1342566884449456536875264 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1147 col / rDen col % 65536))) + (1296712168944898769192380 * (r175 col / rDen col % 65536) + 1218363537095799613290364 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1157 col / rDen col % 65536))) + (1434235865020890821036938 * (r185 col / rDen col % 65536) + 1003756304063288676860782 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1167 col / rDen col % 65536))) + (1119429687471921677228012 * (r195 col / rDen col % 65536) + 1223074570837185615411720 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1177 col / rDen col % 65536))) + (1244199491330984474124364 * (r205 col / rDen col % 65536) + 1207516252724046253246648 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1187 col / rDen col % 65536))) + (1177870099575154007056692 * (r215 col / rDen col % 65536) + 1388072598697962874704820 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1197 col / rDen col % 65536))) + (1222123089604410227572540 * (r225 col / rDen col % 65536) + 1201596641874489778074792 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1207 col / rDen col % 65536))) + (1017650901130385453654011 * (r235 col / rDen col % 65536) + 1097856418832029094023474 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1217 col / rDen col % 65536))) + (1429275672459519262682539 * (r245 col / rDen col % 65536) + 1022792972088923145636156 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1227 col / rDen col % 65536))) + (1209878843974824488041237 * (r255 col / rDen col % 65536) + 1253454453596796850523317 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1237 col / rDen col % 65536))) + (1232472484758290649359872 * (r265 col / rDen col % 65536) + 1208671251243639828666880 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1247 col / rDen col % 65536))) + (1273580320070573697187270 * (r275 col / rDen col % 65536) + 1123514009157667734759538 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1257 col / rDen col % 65536))) + (1205951889221388828880285 * (r285 col / rDen col % 65536) + 1199223369686875761634785 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1267 col / rDen col % 65536))) + (1299228942069207564218098 * (r295 col / rDen col % 65536) + 1159649484325710031020308 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1277 col / rDen col % 65536))) + (1151973879107324326250232 * (r305 col / rDen col % 65536) + 1206139560378206802672814 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1287 col / rDen col % 65536))) + (1204916235482257934156992 * (r315 col / rDen col % 65536) + 1200079663087288149662422 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1297 col / rDen col % 65536))) + (1222569010065226952885751 * (r325 col / rDen col % 65536) + 1187584303585755855744351 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1307 col / rDen col % 65536))) + (1340796168329360705771344 * (r335 col / rDen col % 65536) + 1190451334125532834273160 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1317 col / rDen col % 65536))) + (1215479290015615060581849 * (r345 col / rDen col % 65536) + 1215589225168695422367534 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1327 col / rDen col % 65536))) + (1176504875932592601777600 * (r355 col / rDen col % 65536) + 1130173727169166789633616 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1337 col / rDen col % 65536))) + (1296248647419069545961234 * (r365 col / rDen col % 65536) + 1184667522303232614413084 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1347 col / rDen col % 65536))) + (1010339277928481990701354 * (r375 col / rDen col % 65536) + 1084449379458183165410899 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1357 col / rDen col % 65536))) + (1161498429122099823708426 * (r385 col / rDen col % 65536) + 1169918647488090881545326 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1367 col / rDen col % 65536))) + (1255808081297116736390650 * (r395 col / rDen col % 65536) + 1272795676996997843611519 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1377 col / rDen col % 65536))) + (1231941924284306885864532 * (r405 col / rDen col % 65536) + 1250755050521244301601396 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1387 col / rDen col % 65536))) + (1223333776350991720860076 * (r415 col / rDen col % 65536) + 1168949940558966222439701 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1397 col / rDen col % 65536))) + (1134846468216830330404764 * (r425 col / rDen col % 65536) + 1376009519933102084666616 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1407 col / rDen col % 65536))) + (1158644079581514171393991 * (r435 col / rDen col % 65536) + 1267732839782713661748623 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1417 col / rDen col % 65536))) + (1123850638695456857747956 * (r445 col / rDen col % 65536) + 1208582120697838537171108 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1427 col / rDen col % 65536))) + (1154405755326199629965681 * (r455 col / rDen col % 65536) + 1211540290669488315570221 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1437 col / rDen col % 65536))) + (1246000143744100608823831 * (r465 col / rDen col % 65536) + 1197835183758120955880743 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1447 col / rDen col % 65536))) + (1164324846617824623573392 * (r475 col / rDen col % 65536) + 1095076923132736818673686 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1457 col / rDen col % 65536))) + (1108364810308563993951371 * (r485 col / rDen col % 65536) + 982390145053590301172706 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177391719811223917745449074 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_577 (col : Nat) : specialized577 col = jrNat 577 col := by
  rfl

def alphaSpecial577 (b : Nat) : Nat :=
  sumNat (fun j => (specialized577 (20*b+j) - if 577 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_577 (b : Nat) : alphaPart 577 b = alphaSpecial577 b := by
  unfold alphaPart alphaSpecial577
  simp only [specialized_correct_577]

theorem alpha_part_577_0 : alphaPart 577 0 = 4245515226435117070552367 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_1 : alphaPart 577 1 = 4798960833782570219493690 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_2 : alphaPart 577 2 = 5631451287212705903613956 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_3 : alphaPart 577 3 = 5624297024388607225682054 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_4 : alphaPart 577 4 = 4457963305775808088801830 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_5 : alphaPart 577 5 = 5205428501537228708720664 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_6 : alphaPart 577 6 = 4293425445626323969378446 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_7 : alphaPart 577 7 = 4189170755995002223404740 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_8 : alphaPart 577 8 = 6870220932137290746603796 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_9 : alphaPart 577 9 = 4794070398511416988181061 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_10 : alphaPart 577 10 = 4680411750043464445620904 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_11 : alphaPart 577 11 = 4358380913885234110645139 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_12 : alphaPart 577 12 = 4978114380708181686097705 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_13 : alphaPart 577 13 = 4508760671128211555414190 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_14 : alphaPart 577 14 = 5954539302036562078748496 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_15 : alphaPart 577 15 = 5271929647499978602799896 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_16 : alphaPart 577 16 = 5969483332821105917971484 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_17 : alphaPart 577 17 = 6064586716080100344549229 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_18 : alphaPart 577 18 = 4939350848448114649086196 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_19 : alphaPart 577 19 = 3607257901947062674355047 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_20 : alphaPart 577 20 = 5512258216669802818364441 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_21 : alphaPart 577 21 = 4082791209473821732954827 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_22 : alphaPart 577 22 = 5070768436347530525611824 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_23 : alphaPart 577 23 = 5064937803199337686610924 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_24 : alphaPart 577 24 = 5998456598316995015298244 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_25 : alphaPart 577 25 = 4970846877294292292094486 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_26 : alphaPart 577 26 = 7034830736617804273726777 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_27 : alphaPart 577 27 = 5697013372943661366293900 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_28 : alphaPart 577 28 = 4988377110177266749145484 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_29 : alphaPart 577 29 = 5411815919183771456995520 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_30 : alphaPart 577 30 = 4943330763714962807082057 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_31 : alphaPart 577 31 = 4447642508009950126287313 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_32 : alphaPart 577 32 = 4345054686616959362252568 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_33 : alphaPart 577 33 = 5598380492983818520117816 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_34 : alphaPart 577 34 = 5740232844750521159183817 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_35 : alphaPart 577 35 = 4885084209454811819247899 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_36 : alphaPart 577 36 = 4843156372967629802339408 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_37 : alphaPart 577 37 = 6904753264462050167312852 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_38 : alphaPart 577 38 = 5541032957189387356240381 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_39 : alphaPart 577 39 = 4049272020749261223873856 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_40 : alphaPart 577 40 = 5339921626729212718513583 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_41 : alphaPart 577 41 = 4085209096990185228334533 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_42 : alphaPart 577 42 = 5680968541972362653750886 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_43 : alphaPart 577 43 = 4320826333727687203349369 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_44 : alphaPart 577 44 = 3808968929096916033801328 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_45 : alphaPart 577 45 = 6356708441684345682144229 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_46 : alphaPart 577 46 = 5031615865823256113414988 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_47 : alphaPart 577 47 = 5086713859051827242796948 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_48 : alphaPart 577 48 = 4783784299205419190247492 := by
  rw [alpha_special_eq_577]
  decide +kernel
theorem alpha_part_577_49 : alphaPart 577 49 = 4515664250607759737025486 := by
  rw [alpha_special_eq_577]
  decide +kernel

def alphaValues577 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4245515226435117070552367 else (if b < 2 then 4798960833782570219493690 else 5631451287212705903613956)) else (if b < 4 then 5624297024388607225682054 else (if b < 5 then 4457963305775808088801830 else 5205428501537228708720664))) else (if b < 9 then (if b < 7 then 4293425445626323969378446 else (if b < 8 then 4189170755995002223404740 else 6870220932137290746603796)) else (if b < 10 then 4794070398511416988181061 else (if b < 11 then 4680411750043464445620904 else 4358380913885234110645139)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4978114380708181686097705 else (if b < 14 then 4508760671128211555414190 else 5954539302036562078748496)) else (if b < 16 then 5271929647499978602799896 else (if b < 17 then 5969483332821105917971484 else 6064586716080100344549229))) else (if b < 21 then (if b < 19 then 4939350848448114649086196 else (if b < 20 then 3607257901947062674355047 else 5512258216669802818364441)) else (if b < 23 then (if b < 22 then 4082791209473821732954827 else 5070768436347530525611824) else (if b < 24 then 5064937803199337686610924 else 5998456598316995015298244))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4970846877294292292094486 else (if b < 27 then 7034830736617804273726777 else 5697013372943661366293900)) else (if b < 29 then 4988377110177266749145484 else (if b < 30 then 5411815919183771456995520 else 4943330763714962807082057))) else (if b < 34 then (if b < 32 then 4447642508009950126287313 else (if b < 33 then 4345054686616959362252568 else 5598380492983818520117816)) else (if b < 35 then 5740232844750521159183817 else (if b < 36 then 4885084209454811819247899 else 4843156372967629802339408)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6904753264462050167312852 else (if b < 39 then 5541032957189387356240381 else 4049272020749261223873856)) else (if b < 41 then 5339921626729212718513583 else (if b < 42 then 4085209096990185228334533 else 5680968541972362653750886))) else (if b < 46 then (if b < 44 then 4320826333727687203349369 else (if b < 45 then 3808968929096916033801328 else 6356708441684345682144229)) else (if b < 48 then (if b < 47 then 5031615865823256113414988 else 5086713859051827242796948) else (if b < 49 then 4783784299205419190247492 else 4515664250607759737025486))))))

theorem alpha_row_577 : alphaRow 577 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 577 380000000000000000000000000 alphaValues577
  · intro b
    fin_cases b
    · exact alpha_part_577_0
    · exact alpha_part_577_1
    · exact alpha_part_577_2
    · exact alpha_part_577_3
    · exact alpha_part_577_4
    · exact alpha_part_577_5
    · exact alpha_part_577_6
    · exact alpha_part_577_7
    · exact alpha_part_577_8
    · exact alpha_part_577_9
    · exact alpha_part_577_10
    · exact alpha_part_577_11
    · exact alpha_part_577_12
    · exact alpha_part_577_13
    · exact alpha_part_577_14
    · exact alpha_part_577_15
    · exact alpha_part_577_16
    · exact alpha_part_577_17
    · exact alpha_part_577_18
    · exact alpha_part_577_19
    · exact alpha_part_577_20
    · exact alpha_part_577_21
    · exact alpha_part_577_22
    · exact alpha_part_577_23
    · exact alpha_part_577_24
    · exact alpha_part_577_25
    · exact alpha_part_577_26
    · exact alpha_part_577_27
    · exact alpha_part_577_28
    · exact alpha_part_577_29
    · exact alpha_part_577_30
    · exact alpha_part_577_31
    · exact alpha_part_577_32
    · exact alpha_part_577_33
    · exact alpha_part_577_34
    · exact alpha_part_577_35
    · exact alpha_part_577_36
    · exact alpha_part_577_37
    · exact alpha_part_577_38
    · exact alpha_part_577_39
    · exact alpha_part_577_40
    · exact alpha_part_577_41
    · exact alpha_part_577_42
    · exact alpha_part_577_43
    · exact alpha_part_577_44
    · exact alpha_part_577_45
    · exact alpha_part_577_46
    · exact alpha_part_577_47
    · exact alpha_part_577_48
    · exact alpha_part_577_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
