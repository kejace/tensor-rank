module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized825 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219171764765886835564806 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r492 col / rDen col % 65536) + 1212774502447725801122758 * (r985 col / rDen col % 65536))) + (1190481242730995978120736 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r502 col / rDen col % 65536) + 1437987775357038028608676 * (r995 col / rDen col % 65536))) + (1028042134147644514756936 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r512 col / rDen col % 65536) + 902487340876925233328416 * (r1005 col / rDen col % 65536))) + (1230536738846190547550566 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r522 col / rDen col % 65536) + 1189178379033636619734746 * (r1015 col / rDen col % 65536))) + (1268043037450352652902476 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r532 col / rDen col % 65536) + 1243533675975924864976276 * (r1025 col / rDen col % 65536))) + (1332038012355942119154140 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r542 col / rDen col % 65536) + 1360830986408346190879818 * (r1035 col / rDen col % 65536))) + (1119074971779369433305374 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r552 col / rDen col % 65536) + 1337782046765923895447651 * (r1045 col / rDen col % 65536))) + (1202696646737048534852986 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r562 col / rDen col % 65536) + 1180888249469978262752446 * (r1055 col / rDen col % 65536))) + (1210443825385093582947088 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r572 col / rDen col % 65536) + 1199543292899743812624496 * (r1065 col / rDen col % 65536))) + (1176366491743788285262033 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r582 col / rDen col % 65536) + 1192874644169185012035817 * (r1075 col / rDen col % 65536))) + (1182623404983988398813346 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r592 col / rDen col % 65536) + 1198372391628218441801896 * (r1085 col / rDen col % 65536))) + (1213491804847551623627776 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r602 col / rDen col % 65536) + 1216349091334728129283360 * (r1095 col / rDen col % 65536))) + (1017564927551025845789321 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r612 col / rDen col % 65536) + 1083985894304013836553866 * (r1105 col / rDen col % 65536))) + (1234138835233935922443776 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r622 col / rDen col % 65536) + 1195400345164860790581376 * (r1115 col / rDen col % 65536))) + (1168218171928212429570112 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r632 col / rDen col % 65536) + 1142357691124882611890200 * (r1125 col / rDen col % 65536))) + (1305626864210784687045562 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r642 col / rDen col % 65536) + 1330990834364669363970466 * (r1135 col / rDen col % 65536))) + (1338852041318577000357606 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r652 col / rDen col % 65536) + 1271797407926693045367309 * (r1145 col / rDen col % 65536))) + (1077498340197734951057860 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r662 col / rDen col % 65536) + 1280144125524852602122483 * (r1155 col / rDen col % 65536))) + (1037536231554212504263930 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r672 col / rDen col % 65536) + 1342855469035734832849654 * (r1165 col / rDen col % 65536))) + (1147516039684559835702316 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r682 col / rDen col % 65536) + 1167271681187406685541392 * (r1175 col / rDen col % 65536))) + (1187295878323479466746282 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r692 col / rDen col % 65536) + 1201538359617419915894589 * (r1185 col / rDen col % 65536))) + (1290282759807708781881616 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r702 col / rDen col % 65536) + 1186610958474577582005526 * (r1195 col / rDen col % 65536))) + (1115938735227405996122010 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r712 col / rDen col % 65536) + 1151650912125397786515382 * (r1205 col / rDen col % 65536))) + (1066658525036477650814032 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r722 col / rDen col % 65536) + 1322363733648015382314628 * (r1215 col / rDen col % 65536))) + (1322494596978323388575021 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r732 col / rDen col % 65536) + 1108626923462134787514610 * (r1225 col / rDen col % 65536))) + (1250008183762075504134419 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r742 col / rDen col % 65536) + 1248796399384983200422461 * (r1235 col / rDen col % 65536))) + (1198044825130218733892484 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r752 col / rDen col % 65536) + 1208555154293300414414136 * (r1245 col / rDen col % 65536))) + (1078034076656942662249726 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r762 col / rDen col % 65536) + 1708697212117804132278484 * (r1255 col / rDen col % 65536))) + (1130622311582860990720306 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r772 col / rDen col % 65536) + 1057828118107929472050730 * (r1265 col / rDen col % 65536))) + (1203012668317095913509266 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r782 col / rDen col % 65536) + 1211130769791905026087566 * (r1275 col / rDen col % 65536))) + (1180455550098794456459596 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r792 col / rDen col % 65536) + 1220671214446322701066233 * (r1285 col / rDen col % 65536))) + (1314855091758453919543867 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r802 col / rDen col % 65536) + 1315620635855683338672985 * (r1295 col / rDen col % 65536))) + (1263327842884295963068448 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r812 col / rDen col % 65536) + 1147904154037020578968656 * (r1305 col / rDen col % 65536))) + (1188954354187375121991984 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r822 col / rDen col % 65536) + 1236801788382017175193624 * (r1315 col / rDen col % 65536))) + (1209847330933993583640626 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r832 col / rDen col % 65536) + 1209472839715005794580283 * (r1325 col / rDen col % 65536))) + (1253223203748239253889912 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r842 col / rDen col % 65536) + 995765816935590260107828 * (r1335 col / rDen col % 65536))) + (1184611551850084311226048 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r852 col / rDen col % 65536) + 1176729039190371593380944 * (r1345 col / rDen col % 65536))) + (1338410084719369361958832 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r862 col / rDen col % 65536) + 1123592665979958780752752 * (r1355 col / rDen col % 65536))) + (1205397057666388388834035 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r872 col / rDen col % 65536) + 1204031594634550881892222 * (r1365 col / rDen col % 65536))) + (1206588138442023064530528 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r882 col / rDen col % 65536) + 1240192465122193942592490 * (r1375 col / rDen col % 65536))) + (1158586944419890644711712 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r892 col / rDen col % 65536) + 1136086592008660119070036 * (r1385 col / rDen col % 65536))) + (1143309236321055967251688 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r902 col / rDen col % 65536) + 1254320605632772946095034 * (r1395 col / rDen col % 65536))) + (1316502377830695797879488 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r912 col / rDen col % 65536) + 1164822583673117907749056 * (r1405 col / rDen col % 65536))) + (1399843984171110356640251 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r922 col / rDen col % 65536) + 906459775137134664691176 * (r1415 col / rDen col % 65536))) + (1241430808902026518594480 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r932 col / rDen col % 65536) + 1232548695896959295113648 * (r1425 col / rDen col % 65536))) + (1196828107170118818329344 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r942 col / rDen col % 65536) + 1206590624573804488229632 * (r1435 col / rDen col % 65536))) + (1209274230794699803565967 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r952 col / rDen col % 65536) + 1205632437644989784917944 * (r1445 col / rDen col % 65536))) + (1216435972774758869083510 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r962 col / rDen col % 65536) + 1201134100676327218845489 * (r1455 col / rDen col % 65536))) + (1175883922077190199657576 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r972 col / rDen col % 65536) + 1232803526886374783897096 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177682886640222179349859592 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_825 (col : Nat) : specialized825 col = jrNat 825 col := by
  rfl

def alphaSpecial825 (b : Nat) : Nat :=
  sumNat (fun j => (specialized825 (20*b+j) - if 825 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_825 (b : Nat) : alphaPart 825 b = alphaSpecial825 b := by
  unfold alphaPart alphaSpecial825
  simp only [specialized_correct_825]

theorem alpha_part_825_0 : alphaPart 825 0 = 6193015901772130111185443 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_1 : alphaPart 825 1 = 5931879630600915046204623 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_2 : alphaPart 825 2 = 8304095506762335047731713 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_3 : alphaPart 825 3 = 4422622231437111879524680 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_4 : alphaPart 825 4 = 5270972883583062112505828 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_5 : alphaPart 825 5 = 5252393610245546027328330 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_6 : alphaPart 825 6 = 4940190532940134780597181 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_7 : alphaPart 825 7 = 7044979771380946539879942 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_8 : alphaPart 825 8 = 6078378190128886867827001 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_9 : alphaPart 825 9 = 4953278831801251618752970 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_10 : alphaPart 825 10 = 6228884850600835197228038 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_11 : alphaPart 825 11 = 5933598475664423827632053 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_12 : alphaPart 825 12 = 6456279683500916520790405 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_13 : alphaPart 825 13 = 5794516341493421753481002 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_14 : alphaPart 825 14 = 5900098643031236494962597 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_15 : alphaPart 825 15 = 7600981047480197326586337 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_16 : alphaPart 825 16 = 5464238369619766179230706 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_17 : alphaPart 825 17 = 6822851042460735662133480 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_18 : alphaPart 825 18 = 5775332700159715473588614 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_19 : alphaPart 825 19 = 5897330805673555522542517 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_20 : alphaPart 825 20 = 6702793675705922002284831 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_21 : alphaPart 825 21 = 5637682301849737451767613 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_22 : alphaPart 825 22 = 5894820570623378361839681 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_23 : alphaPart 825 23 = 5234972595665382475966666 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_24 : alphaPart 825 24 = 5514890177164212352619063 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_25 : alphaPart 825 25 = 7148356676188857522730767 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_26 : alphaPart 825 26 = 4962033917123520621767052 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_27 : alphaPart 825 27 = 4058919536629464797562294 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_28 : alphaPart 825 28 = 5595691331349191727711175 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_29 : alphaPart 825 29 = 5099511141622787146654703 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_30 : alphaPart 825 30 = 4813549574708076471889969 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_31 : alphaPart 825 31 = 6832550202399757443328977 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_32 : alphaPart 825 32 = 6871860963431866512566914 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_33 : alphaPart 825 33 = 5492057992623734788519444 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_34 : alphaPart 825 34 = 5973120511978075021424831 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_35 : alphaPart 825 35 = 5413199692245121895619343 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_36 : alphaPart 825 36 = 5563721458166520873448557 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_37 : alphaPart 825 37 = 6333547568273187125208815 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_38 : alphaPart 825 38 = 5668082173082139882918734 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_39 : alphaPart 825 39 = 5366259119565075157523976 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_40 : alphaPart 825 40 = 5059241519098512068906147 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_41 : alphaPart 825 41 = 6785098179657294540608792 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_42 : alphaPart 825 42 = 6532502116867245359597190 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_43 : alphaPart 825 43 = 5611121492425000391733283 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_44 : alphaPart 825 44 = 7605296736686106418671617 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_45 : alphaPart 825 45 = 6769767536493445864478320 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_46 : alphaPart 825 46 = 5476556258300814315501387 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_47 : alphaPart 825 47 = 3672248827013412470103520 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_48 : alphaPart 825 48 = 5533019115102153393041256 := by
  rw [alpha_special_eq_825]
  decide +kernel
theorem alpha_part_825_49 : alphaPart 825 49 = 8889515667628859904412928 := by
  rw [alpha_special_eq_825]
  decide +kernel

def alphaValues825 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6193015901772130111185443 else (if b < 2 then 5931879630600915046204623 else 8304095506762335047731713)) else (if b < 4 then 4422622231437111879524680 else (if b < 5 then 5270972883583062112505828 else 5252393610245546027328330))) else (if b < 9 then (if b < 7 then 4940190532940134780597181 else (if b < 8 then 7044979771380946539879942 else 6078378190128886867827001)) else (if b < 10 then 4953278831801251618752970 else (if b < 11 then 6228884850600835197228038 else 5933598475664423827632053)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6456279683500916520790405 else (if b < 14 then 5794516341493421753481002 else 5900098643031236494962597)) else (if b < 16 then 7600981047480197326586337 else (if b < 17 then 5464238369619766179230706 else 6822851042460735662133480))) else (if b < 21 then (if b < 19 then 5775332700159715473588614 else (if b < 20 then 5897330805673555522542517 else 6702793675705922002284831)) else (if b < 23 then (if b < 22 then 5637682301849737451767613 else 5894820570623378361839681) else (if b < 24 then 5234972595665382475966666 else 5514890177164212352619063))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7148356676188857522730767 else (if b < 27 then 4962033917123520621767052 else 4058919536629464797562294)) else (if b < 29 then 5595691331349191727711175 else (if b < 30 then 5099511141622787146654703 else 4813549574708076471889969))) else (if b < 34 then (if b < 32 then 6832550202399757443328977 else (if b < 33 then 6871860963431866512566914 else 5492057992623734788519444)) else (if b < 35 then 5973120511978075021424831 else (if b < 36 then 5413199692245121895619343 else 5563721458166520873448557)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6333547568273187125208815 else (if b < 39 then 5668082173082139882918734 else 5366259119565075157523976)) else (if b < 41 then 5059241519098512068906147 else (if b < 42 then 6785098179657294540608792 else 6532502116867245359597190))) else (if b < 46 then (if b < 44 then 5611121492425000391733283 else (if b < 45 then 7605296736686106418671617 else 6769767536493445864478320)) else (if b < 48 then (if b < 47 then 5476556258300814315501387 else 3672248827013412470103520) else (if b < 49 then 5533019115102153393041256 else 8889515667628859904412928))))))

theorem alpha_row_825 : alphaRow 825 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 825 380000000000000000000000000 alphaValues825
  · intro b
    fin_cases b
    · exact alpha_part_825_0
    · exact alpha_part_825_1
    · exact alpha_part_825_2
    · exact alpha_part_825_3
    · exact alpha_part_825_4
    · exact alpha_part_825_5
    · exact alpha_part_825_6
    · exact alpha_part_825_7
    · exact alpha_part_825_8
    · exact alpha_part_825_9
    · exact alpha_part_825_10
    · exact alpha_part_825_11
    · exact alpha_part_825_12
    · exact alpha_part_825_13
    · exact alpha_part_825_14
    · exact alpha_part_825_15
    · exact alpha_part_825_16
    · exact alpha_part_825_17
    · exact alpha_part_825_18
    · exact alpha_part_825_19
    · exact alpha_part_825_20
    · exact alpha_part_825_21
    · exact alpha_part_825_22
    · exact alpha_part_825_23
    · exact alpha_part_825_24
    · exact alpha_part_825_25
    · exact alpha_part_825_26
    · exact alpha_part_825_27
    · exact alpha_part_825_28
    · exact alpha_part_825_29
    · exact alpha_part_825_30
    · exact alpha_part_825_31
    · exact alpha_part_825_32
    · exact alpha_part_825_33
    · exact alpha_part_825_34
    · exact alpha_part_825_35
    · exact alpha_part_825_36
    · exact alpha_part_825_37
    · exact alpha_part_825_38
    · exact alpha_part_825_39
    · exact alpha_part_825_40
    · exact alpha_part_825_41
    · exact alpha_part_825_42
    · exact alpha_part_825_43
    · exact alpha_part_825_44
    · exact alpha_part_825_45
    · exact alpha_part_825_46
    · exact alpha_part_825_47
    · exact alpha_part_825_48
    · exact alpha_part_825_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
