module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized895 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r499 col / rDen col % 65536) + 1170117145735757949407170 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r509 col / rDen col % 65536) + 1304285324877893596164676 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r519 col / rDen col % 65536) + 1132286504127560475069520 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r529 col / rDen col % 65536) + 1252321565592398872006048 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r539 col / rDen col % 65536) + 1184605554269438934354643 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r549 col / rDen col % 65536) + 1185151943712036919249514 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r559 col / rDen col % 65536) + 913800844627014694781001 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r569 col / rDen col % 65536) + 1351377253059087729836074 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r579 col / rDen col % 65536) + 1268847276160952857985641 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r589 col / rDen col % 65536) + 1264544424843155607407263 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r599 col / rDen col % 65536) + 1197670871670756645907248 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r609 col / rDen col % 65536) + 1205007273628202391017654 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r619 col / rDen col % 65536) + 1249367577296229507629846 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r629 col / rDen col % 65536) + 1349957135387048335296448 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r639 col / rDen col % 65536) + 1173705834131301423010447 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r649 col / rDen col % 65536) + 1096491956248558266827106 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r659 col / rDen col % 65536) + 1217331005155517115691832 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r669 col / rDen col % 65536) + 1181692633592978276121430 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r679 col / rDen col % 65536) + 1213541867540452881073912 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r689 col / rDen col % 65536) + 1150642539950850729910216 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r699 col / rDen col % 65536) + 1232230159381069321343437 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r709 col / rDen col % 65536) + 1210160844991759553367441 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r719 col / rDen col % 65536) + 1188518347938819925761304 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r729 col / rDen col % 65536) + 1259189462397854804300770 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r739 col / rDen col % 65536) + 1201981546162009570485724 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r749 col / rDen col % 65536) + 1120255151743767850549601 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r759 col / rDen col % 65536) + 1196597135246481580070846 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r769 col / rDen col % 65536) + 1039916282914293487061800 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r779 col / rDen col % 65536) + 1136041185429775506794545 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r789 col / rDen col % 65536) + 1214054946702889962233882 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r799 col / rDen col % 65536) + 1226481610399011189981159 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r809 col / rDen col % 65536) + 1180903621484005418389945 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r819 col / rDen col % 65536) + 1180911759472287224481856 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r829 col / rDen col % 65536) + 1247562288086391368813371 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r839 col / rDen col % 65536) + 1246305232902421794735961 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r849 col / rDen col % 65536) + 1614724493871185032059726 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r859 col / rDen col % 65536) + 1185433040033708515773408 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r869 col / rDen col % 65536) + 1231167486647394606831049 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r879 col / rDen col % 65536) + 1236171653396818660975072 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r889 col / rDen col % 65536) + 1249487338148251024869385 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r899 col / rDen col % 65536) + 1554723658603678470683056 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r909 col / rDen col % 65536) + 1213520123924772736943497 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r919 col / rDen col % 65536) + 1210046665793612129109031 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r929 col / rDen col % 65536) + 1308290195988629710212976 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r939 col / rDen col % 65536) + 1258229791719074232054787 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r949 col / rDen col % 65536) + 1264685263956880268879499 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r959 col / rDen col % 65536) + 1218267882143492417017488 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r969 col / rDen col % 65536) + 936112848622223615165483 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r979 col / rDen col % 65536) + 1183318150668086357140128 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178194135820353842305006264 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_895 (col : Nat) : specialized895 col = jrNat 895 col := by
  rfl

def alphaSpecial895 (b : Nat) : Nat :=
  sumNat (fun j => (specialized895 (20*b+j) - if 895 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_895 (b : Nat) : alphaPart 895 b = alphaSpecial895 b := by
  unfold alphaPart alphaSpecial895
  simp only [specialized_correct_895]

theorem alpha_part_895_0 : alphaPart 895 0 = 5042492443744356957542017 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_1 : alphaPart 895 1 = 7095641495206756219474827 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_2 : alphaPart 895 2 = 7413591149965012062252616 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_3 : alphaPart 895 3 = 4639197106166929060929048 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_4 : alphaPart 895 4 = 5387176479128980753197844 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_5 : alphaPart 895 5 = 6342688889132874827862280 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_6 : alphaPart 895 6 = 5837409040094557277855219 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_7 : alphaPart 895 7 = 6711462955347200384733035 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_8 : alphaPart 895 8 = 7800904228738626189243202 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_9 : alphaPart 895 9 = 7356478571437687410479681 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_10 : alphaPart 895 10 = 5199313454476415505164237 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_11 : alphaPart 895 11 = 5616092415729971330698092 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_12 : alphaPart 895 12 = 5595504135455495813239137 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_13 : alphaPart 895 13 = 5064140196800050504814316 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_14 : alphaPart 895 14 = 7273572156793793634495612 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_15 : alphaPart 895 15 = 6633154801492403503931702 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_16 : alphaPart 895 16 = 6622342841334376174428230 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_17 : alphaPart 895 17 = 6305869356627984627933011 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_18 : alphaPart 895 18 = 5992684338640896143106706 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_19 : alphaPart 895 19 = 6670921257968277324613199 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_20 : alphaPart 895 20 = 6029841141123541308069997 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_21 : alphaPart 895 21 = 6013021467076002385826311 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_22 : alphaPart 895 22 = 5888244271497065086083738 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_23 : alphaPart 895 23 = 4140871638465930072711315 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_24 : alphaPart 895 24 = 6506022273091340098239608 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_25 : alphaPart 895 25 = 5755885213706937222777134 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_26 : alphaPart 895 26 = 5052009724764583517591291 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_27 : alphaPart 895 27 = 6497182722521979867435286 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_28 : alphaPart 895 28 = 6975683044576071093528864 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_29 : alphaPart 895 29 = 6777767893214237647121750 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_30 : alphaPart 895 30 = 7186141572251010999905042 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_31 : alphaPart 895 31 = 8587886906204084378190251 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_32 : alphaPart 895 32 = 5193384675381300055370629 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_33 : alphaPart 895 33 = 5227258230743868472558343 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_34 : alphaPart 895 34 = 5863808126304721374274375 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_35 : alphaPart 895 35 = 4907803488689761871439812 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_36 : alphaPart 895 36 = 5713952272642685143097316 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_37 : alphaPart 895 37 = 6003325503181862638291386 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_38 : alphaPart 895 38 = 6067028513069952638170649 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_39 : alphaPart 895 39 = 5765589340344740416169689 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_40 : alphaPart 895 40 = 5892534881582177191665501 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_41 : alphaPart 895 41 = 6829639633839056645729360 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_42 : alphaPart 895 42 = 6378497020965890401249040 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_43 : alphaPart 895 43 = 7768661664507182646868520 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_44 : alphaPart 895 44 = 7052169061139353042097529 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_45 : alphaPart 895 45 = 5781732478502337256909227 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_46 : alphaPart 895 46 = 5136999295244999383701414 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_47 : alphaPart 895 47 = 6313048835869509761628619 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_48 : alphaPart 895 48 = 5448490285453902978601142 := by
  rw [alpha_special_eq_895]
  decide +kernel
theorem alpha_part_895_49 : alphaPart 895 49 = 6471837306732603183298857 := by
  rw [alpha_special_eq_895]
  decide +kernel

def alphaValues895 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5042492443744356957542017 else (if b < 2 then 7095641495206756219474827 else 7413591149965012062252616)) else (if b < 4 then 4639197106166929060929048 else (if b < 5 then 5387176479128980753197844 else 6342688889132874827862280))) else (if b < 9 then (if b < 7 then 5837409040094557277855219 else (if b < 8 then 6711462955347200384733035 else 7800904228738626189243202)) else (if b < 10 then 7356478571437687410479681 else (if b < 11 then 5199313454476415505164237 else 5616092415729971330698092)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5595504135455495813239137 else (if b < 14 then 5064140196800050504814316 else 7273572156793793634495612)) else (if b < 16 then 6633154801492403503931702 else (if b < 17 then 6622342841334376174428230 else 6305869356627984627933011))) else (if b < 21 then (if b < 19 then 5992684338640896143106706 else (if b < 20 then 6670921257968277324613199 else 6029841141123541308069997)) else (if b < 23 then (if b < 22 then 6013021467076002385826311 else 5888244271497065086083738) else (if b < 24 then 4140871638465930072711315 else 6506022273091340098239608))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5755885213706937222777134 else (if b < 27 then 5052009724764583517591291 else 6497182722521979867435286)) else (if b < 29 then 6975683044576071093528864 else (if b < 30 then 6777767893214237647121750 else 7186141572251010999905042))) else (if b < 34 then (if b < 32 then 8587886906204084378190251 else (if b < 33 then 5193384675381300055370629 else 5227258230743868472558343)) else (if b < 35 then 5863808126304721374274375 else (if b < 36 then 4907803488689761871439812 else 5713952272642685143097316)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6003325503181862638291386 else (if b < 39 then 6067028513069952638170649 else 5765589340344740416169689)) else (if b < 41 then 5892534881582177191665501 else (if b < 42 then 6829639633839056645729360 else 6378497020965890401249040))) else (if b < 46 then (if b < 44 then 7768661664507182646868520 else (if b < 45 then 7052169061139353042097529 else 5781732478502337256909227)) else (if b < 48 then (if b < 47 then 5136999295244999383701414 else 6313048835869509761628619) else (if b < 49 then 5448490285453902978601142 else 6471837306732603183298857))))))

theorem alpha_row_895 : alphaRow 895 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 895 380000000000000000000000000 alphaValues895
  · intro b
    fin_cases b
    · exact alpha_part_895_0
    · exact alpha_part_895_1
    · exact alpha_part_895_2
    · exact alpha_part_895_3
    · exact alpha_part_895_4
    · exact alpha_part_895_5
    · exact alpha_part_895_6
    · exact alpha_part_895_7
    · exact alpha_part_895_8
    · exact alpha_part_895_9
    · exact alpha_part_895_10
    · exact alpha_part_895_11
    · exact alpha_part_895_12
    · exact alpha_part_895_13
    · exact alpha_part_895_14
    · exact alpha_part_895_15
    · exact alpha_part_895_16
    · exact alpha_part_895_17
    · exact alpha_part_895_18
    · exact alpha_part_895_19
    · exact alpha_part_895_20
    · exact alpha_part_895_21
    · exact alpha_part_895_22
    · exact alpha_part_895_23
    · exact alpha_part_895_24
    · exact alpha_part_895_25
    · exact alpha_part_895_26
    · exact alpha_part_895_27
    · exact alpha_part_895_28
    · exact alpha_part_895_29
    · exact alpha_part_895_30
    · exact alpha_part_895_31
    · exact alpha_part_895_32
    · exact alpha_part_895_33
    · exact alpha_part_895_34
    · exact alpha_part_895_35
    · exact alpha_part_895_36
    · exact alpha_part_895_37
    · exact alpha_part_895_38
    · exact alpha_part_895_39
    · exact alpha_part_895_40
    · exact alpha_part_895_41
    · exact alpha_part_895_42
    · exact alpha_part_895_43
    · exact alpha_part_895_44
    · exact alpha_part_895_45
    · exact alpha_part_895_46
    · exact alpha_part_895_47
    · exact alpha_part_895_48
    · exact alpha_part_895_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
