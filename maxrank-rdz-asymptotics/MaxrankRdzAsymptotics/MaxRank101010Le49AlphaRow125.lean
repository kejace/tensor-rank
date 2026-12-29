module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized125 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219171764765886835564806 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r985 col / rDen col % 65536))) + (1190481242730995978120736 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r995 col / rDen col % 65536))) + (1028042134147644514756936 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1005 col / rDen col % 65536))) + (1230536738846190547550566 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1015 col / rDen col % 65536))) + (1268043037450352652902476 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1025 col / rDen col % 65536))) + (1332038012355942119154140 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1035 col / rDen col % 65536))) + (1119074971779369433305374 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1045 col / rDen col % 65536))) + (1202696646737048534852986 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1055 col / rDen col % 65536))) + (1210443825385093582947088 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1065 col / rDen col % 65536))) + (1176366491743788285262033 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1075 col / rDen col % 65536))) + (1182623404983988398813346 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1085 col / rDen col % 65536))) + (1213491804847551623627776 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1095 col / rDen col % 65536))) + (1017564927551025845789321 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1105 col / rDen col % 65536))) + (1234138835233935922443776 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1115 col / rDen col % 65536))) + (1168218171928212429570112 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1125 col / rDen col % 65536))) + (1305626864210784687045562 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1135 col / rDen col % 65536))) + (1338852041318577000357606 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1145 col / rDen col % 65536))) + (1077498340197734951057860 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1155 col / rDen col % 65536))) + (1037536231554212504263930 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1165 col / rDen col % 65536))) + (1147516039684559835702316 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1175 col / rDen col % 65536))) + (1187295878323479466746282 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1185 col / rDen col % 65536))) + (1290282759807708781881616 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1195 col / rDen col % 65536))) + (1115938735227405996122010 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1205 col / rDen col % 65536))) + (1066658525036477650814032 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1215 col / rDen col % 65536))) + (1322494596978323388575021 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1225 col / rDen col % 65536))) + (1250008183762075504134419 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1235 col / rDen col % 65536))) + (1198044825130218733892484 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1245 col / rDen col % 65536))) + (1078034076656942662249726 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1255 col / rDen col % 65536))) + (1130622311582860990720306 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1265 col / rDen col % 65536))) + (1203012668317095913509266 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1275 col / rDen col % 65536))) + (1180455550098794456459596 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1285 col / rDen col % 65536))) + (1314855091758453919543867 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1295 col / rDen col % 65536))) + (1263327842884295963068448 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1305 col / rDen col % 65536))) + (1188954354187375121991984 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1315 col / rDen col % 65536))) + (1209847330933993583640626 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1325 col / rDen col % 65536))) + (1253223203748239253889912 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1335 col / rDen col % 65536))) + (1184611551850084311226048 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1345 col / rDen col % 65536))) + (1338410084719369361958832 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1355 col / rDen col % 65536))) + (1205397057666388388834035 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1365 col / rDen col % 65536))) + (1206588138442023064530528 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1375 col / rDen col % 65536))) + (1158586944419890644711712 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1385 col / rDen col % 65536))) + (1143309236321055967251688 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1395 col / rDen col % 65536))) + (1316502377830695797879488 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1405 col / rDen col % 65536))) + (1399843984171110356640251 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1415 col / rDen col % 65536))) + (1241430808902026518594480 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1425 col / rDen col % 65536))) + (1196828107170118818329344 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1435 col / rDen col % 65536))) + (1209274230794699803565967 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1445 col / rDen col % 65536))) + (1216435972774758869083510 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1455 col / rDen col % 65536))) + (1175883922077190199657576 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177393129992021094448839040 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_125 (col : Nat) : specialized125 col = jrNat 125 col := by
  rfl

def alphaSpecial125 (b : Nat) : Nat :=
  sumNat (fun j => (specialized125 (20*b+j) - if 125 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_125 (b : Nat) : alphaPart 125 b = alphaSpecial125 b := by
  unfold alphaPart alphaSpecial125
  simp only [specialized_correct_125]

theorem alpha_part_125_0 : alphaPart 125 0 = 6313613790518438227080763 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_1 : alphaPart 125 1 = 6615941281272361825564325 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_2 : alphaPart 125 2 = 5199427948488062764880802 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_3 : alphaPart 125 3 = 6099099185269302679058259 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_4 : alphaPart 125 4 = 4283751414619497793339502 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_5 : alphaPart 125 5 = 5268719598211090532022253 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_6 : alphaPart 125 6 = 5304928955418843933788099 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_7 : alphaPart 125 7 = 5423711978900889647003100 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_8 : alphaPart 125 8 = 6066995463329863933737404 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_9 : alphaPart 125 9 = 5489634833193407525854141 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_10 : alphaPart 125 10 = 6985516207657692941195501 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_11 : alphaPart 125 11 = 4958886138265526543572126 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_12 : alphaPart 125 12 = 6339073623319544335855399 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_13 : alphaPart 125 13 = 6399454732407042765008582 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_14 : alphaPart 125 14 = 6564639489404910772970760 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_15 : alphaPart 125 15 = 4188058151285394894648167 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_16 : alphaPart 125 16 = 5376334150289723738942248 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_17 : alphaPart 125 17 = 7642564104345383342650697 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_18 : alphaPart 125 18 = 6481386987254868730359010 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_19 : alphaPart 125 19 = 5647192490577932450259344 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_20 : alphaPart 125 20 = 5905703338676881487726120 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_21 : alphaPart 125 21 = 3545577749187130690360450 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_22 : alphaPart 125 22 = 5580768973824243195059930 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_23 : alphaPart 125 23 = 4565928774205878607298820 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_24 : alphaPart 125 24 = 5683221197515603143800949 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_25 : alphaPart 125 25 = 6103691282738928485620337 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_26 : alphaPart 125 26 = 5131548907968865138154729 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_27 : alphaPart 125 27 = 4498356126276637448799631 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_28 : alphaPart 125 28 = 5297647092623387619133994 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_29 : alphaPart 125 29 = 4354310037213622492785590 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_30 : alphaPart 125 30 = 4767788081978343090919323 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_31 : alphaPart 125 31 = 6990355701349560503885092 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_32 : alphaPart 125 32 = 4684139497477510881158139 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_33 : alphaPart 125 33 = 6767907996075140373483983 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_34 : alphaPart 125 34 = 4307772202224836855606307 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_35 : alphaPart 125 35 = 3874376933103579851674244 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_36 : alphaPart 125 36 = 5780665707474963096027441 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_37 : alphaPart 125 37 = 4958614427072879931599856 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_38 : alphaPart 125 38 = 4692299080811486142759959 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_39 : alphaPart 125 39 = 4286108506459308340163573 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_40 : alphaPart 125 40 = 5545082861969704948357375 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_41 : alphaPart 125 41 = 4764187236166484522747464 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_42 : alphaPart 125 42 = 4756609835754905400855197 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_43 : alphaPart 125 43 = 4705358938687142928196895 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_44 : alphaPart 125 44 = 6655370427248171911778463 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_45 : alphaPart 125 45 = 6818548684219727863470309 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_46 : alphaPart 125 46 = 5727237018051843641913523 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_47 : alphaPart 125 47 = 5792822055429679930591246 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_48 : alphaPart 125 48 = 5070999583931121421888432 := by
  rw [alpha_special_eq_125]
  decide +kernel
theorem alpha_part_125_49 : alphaPart 125 49 = 3930968393012890070859941 := by
  rw [alpha_special_eq_125]
  decide +kernel

def alphaValues125 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6313613790518438227080763 else (if b < 2 then 6615941281272361825564325 else 5199427948488062764880802)) else (if b < 4 then 6099099185269302679058259 else (if b < 5 then 4283751414619497793339502 else 5268719598211090532022253))) else (if b < 9 then (if b < 7 then 5304928955418843933788099 else (if b < 8 then 5423711978900889647003100 else 6066995463329863933737404)) else (if b < 10 then 5489634833193407525854141 else (if b < 11 then 6985516207657692941195501 else 4958886138265526543572126)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6339073623319544335855399 else (if b < 14 then 6399454732407042765008582 else 6564639489404910772970760)) else (if b < 16 then 4188058151285394894648167 else (if b < 17 then 5376334150289723738942248 else 7642564104345383342650697))) else (if b < 21 then (if b < 19 then 6481386987254868730359010 else (if b < 20 then 5647192490577932450259344 else 5905703338676881487726120)) else (if b < 23 then (if b < 22 then 3545577749187130690360450 else 5580768973824243195059930) else (if b < 24 then 4565928774205878607298820 else 5683221197515603143800949))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6103691282738928485620337 else (if b < 27 then 5131548907968865138154729 else 4498356126276637448799631)) else (if b < 29 then 5297647092623387619133994 else (if b < 30 then 4354310037213622492785590 else 4767788081978343090919323))) else (if b < 34 then (if b < 32 then 6990355701349560503885092 else (if b < 33 then 4684139497477510881158139 else 6767907996075140373483983)) else (if b < 35 then 4307772202224836855606307 else (if b < 36 then 3874376933103579851674244 else 5780665707474963096027441)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4958614427072879931599856 else (if b < 39 then 4692299080811486142759959 else 4286108506459308340163573)) else (if b < 41 then 5545082861969704948357375 else (if b < 42 then 4764187236166484522747464 else 4756609835754905400855197))) else (if b < 46 then (if b < 44 then 4705358938687142928196895 else (if b < 45 then 6655370427248171911778463 else 6818548684219727863470309)) else (if b < 48 then (if b < 47 then 5727237018051843641913523 else 5792822055429679930591246) else (if b < 49 then 5070999583931121421888432 else 3930968393012890070859941))))))

theorem alpha_row_125 : alphaRow 125 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 125 380000000000000000000000000 alphaValues125
  · intro b
    fin_cases b
    · exact alpha_part_125_0
    · exact alpha_part_125_1
    · exact alpha_part_125_2
    · exact alpha_part_125_3
    · exact alpha_part_125_4
    · exact alpha_part_125_5
    · exact alpha_part_125_6
    · exact alpha_part_125_7
    · exact alpha_part_125_8
    · exact alpha_part_125_9
    · exact alpha_part_125_10
    · exact alpha_part_125_11
    · exact alpha_part_125_12
    · exact alpha_part_125_13
    · exact alpha_part_125_14
    · exact alpha_part_125_15
    · exact alpha_part_125_16
    · exact alpha_part_125_17
    · exact alpha_part_125_18
    · exact alpha_part_125_19
    · exact alpha_part_125_20
    · exact alpha_part_125_21
    · exact alpha_part_125_22
    · exact alpha_part_125_23
    · exact alpha_part_125_24
    · exact alpha_part_125_25
    · exact alpha_part_125_26
    · exact alpha_part_125_27
    · exact alpha_part_125_28
    · exact alpha_part_125_29
    · exact alpha_part_125_30
    · exact alpha_part_125_31
    · exact alpha_part_125_32
    · exact alpha_part_125_33
    · exact alpha_part_125_34
    · exact alpha_part_125_35
    · exact alpha_part_125_36
    · exact alpha_part_125_37
    · exact alpha_part_125_38
    · exact alpha_part_125_39
    · exact alpha_part_125_40
    · exact alpha_part_125_41
    · exact alpha_part_125_42
    · exact alpha_part_125_43
    · exact alpha_part_125_44
    · exact alpha_part_125_45
    · exact alpha_part_125_46
    · exact alpha_part_125_47
    · exact alpha_part_125_48
    · exact alpha_part_125_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
