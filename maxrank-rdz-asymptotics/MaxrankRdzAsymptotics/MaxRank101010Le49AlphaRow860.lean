module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized860 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178473839069888864924864967 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_860 (col : Nat) : specialized860 col = jrNat 860 col := by
  rfl

def alphaSpecial860 (b : Nat) : Nat :=
  sumNat (fun j => (specialized860 (20*b+j) - if 860 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_860 (b : Nat) : alphaPart 860 b = alphaSpecial860 b := by
  unfold alphaPart alphaSpecial860
  simp only [specialized_correct_860]

theorem alpha_part_860_0 : alphaPart 860 0 = 5098508107023520541101607 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_1 : alphaPart 860 1 = 7033241667187673330696416 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_2 : alphaPart 860 2 = 6250348680803993027774429 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_3 : alphaPart 860 3 = 6343209301001791829000671 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_4 : alphaPart 860 4 = 5447888486559461490068859 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_5 : alphaPart 860 5 = 5070056691190433194152237 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_6 : alphaPart 860 6 = 5195182047261015028476274 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_7 : alphaPart 860 7 = 5327567374550053829887085 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_8 : alphaPart 860 8 = 5892626836798002113859970 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_9 : alphaPart 860 9 = 6128345934695615449433044 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_10 : alphaPart 860 10 = 4810371697048779644904131 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_11 : alphaPart 860 11 = 4390836398164809311484508 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_12 : alphaPart 860 12 = 5841279804966715856071986 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_13 : alphaPart 860 13 = 6783628903929697258868295 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_14 : alphaPart 860 14 = 5329211424512385628240774 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_15 : alphaPart 860 15 = 4786319060991959960638182 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_16 : alphaPart 860 16 = 6505755841073352125187636 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_17 : alphaPart 860 17 = 5181645576210569419824418 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_18 : alphaPart 860 18 = 4680805105530224335583211 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_19 : alphaPart 860 19 = 3482005822222780473706998 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_20 : alphaPart 860 20 = 4449548905000120256226529 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_21 : alphaPart 860 21 = 7452288897671448734751246 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_22 : alphaPart 860 22 = 5745683027586435803772548 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_23 : alphaPart 860 23 = 5458575499581008194428913 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_24 : alphaPart 860 24 = 4729528342646190659419015 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_25 : alphaPart 860 25 = 4818986346062536275839216 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_26 : alphaPart 860 26 = 5054569562241169732649877 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_27 : alphaPart 860 27 = 4486086754458230918595096 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_28 : alphaPart 860 28 = 5306263528464715216190255 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_29 : alphaPart 860 29 = 5048625371245880694230651 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_30 : alphaPart 860 30 = 3399821168646945078640975 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_31 : alphaPart 860 31 = 5131200424820015142633021 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_32 : alphaPart 860 32 = 5642386507151080291902132 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_33 : alphaPart 860 33 = 6692749247045235709376878 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_34 : alphaPart 860 34 = 6232494149568414606891405 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_35 : alphaPart 860 35 = 4802566952382716656419825 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_36 : alphaPart 860 36 = 4503627765282895393290041 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_37 : alphaPart 860 37 = 5143894645955771031415295 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_38 : alphaPart 860 38 = 7511948354437867962176203 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_39 : alphaPart 860 39 = 5336489376572631890290874 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_40 : alphaPart 860 40 = 4609141653929334634520090 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_41 : alphaPart 860 41 = 5423515732629726605637876 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_42 : alphaPart 860 42 = 5800779403906469318817141 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_43 : alphaPart 860 43 = 5856783368656245192279650 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_44 : alphaPart 860 44 = 4420637071792969744099159 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_45 : alphaPart 860 45 = 5993109987423876703574627 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_46 : alphaPart 860 46 = 4850898914064143790569724 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_47 : alphaPart 860 47 = 5673342210271109097251368 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_48 : alphaPart 860 48 = 5394694793730418341832430 := by
  rw [alpha_special_eq_860]
  decide +kernel
theorem alpha_part_860_49 : alphaPart 860 49 = 4811006159558590713347373 := by
  rw [alpha_special_eq_860]
  decide +kernel

def alphaValues860 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5098508107023520541101607 else (if b < 2 then 7033241667187673330696416 else 6250348680803993027774429)) else (if b < 4 then 6343209301001791829000671 else (if b < 5 then 5447888486559461490068859 else 5070056691190433194152237))) else (if b < 9 then (if b < 7 then 5195182047261015028476274 else (if b < 8 then 5327567374550053829887085 else 5892626836798002113859970)) else (if b < 10 then 6128345934695615449433044 else (if b < 11 then 4810371697048779644904131 else 4390836398164809311484508)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5841279804966715856071986 else (if b < 14 then 6783628903929697258868295 else 5329211424512385628240774)) else (if b < 16 then 4786319060991959960638182 else (if b < 17 then 6505755841073352125187636 else 5181645576210569419824418))) else (if b < 21 then (if b < 19 then 4680805105530224335583211 else (if b < 20 then 3482005822222780473706998 else 4449548905000120256226529)) else (if b < 23 then (if b < 22 then 7452288897671448734751246 else 5745683027586435803772548) else (if b < 24 then 5458575499581008194428913 else 4729528342646190659419015))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4818986346062536275839216 else (if b < 27 then 5054569562241169732649877 else 4486086754458230918595096)) else (if b < 29 then 5306263528464715216190255 else (if b < 30 then 5048625371245880694230651 else 3399821168646945078640975))) else (if b < 34 then (if b < 32 then 5131200424820015142633021 else (if b < 33 then 5642386507151080291902132 else 6692749247045235709376878)) else (if b < 35 then 6232494149568414606891405 else (if b < 36 then 4802566952382716656419825 else 4503627765282895393290041)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5143894645955771031415295 else (if b < 39 then 7511948354437867962176203 else 5336489376572631890290874)) else (if b < 41 then 4609141653929334634520090 else (if b < 42 then 5423515732629726605637876 else 5800779403906469318817141))) else (if b < 46 then (if b < 44 then 5856783368656245192279650 else (if b < 45 then 4420637071792969744099159 else 5993109987423876703574627)) else (if b < 48 then (if b < 47 then 4850898914064143790569724 else 5673342210271109097251368) else (if b < 49 then 5394694793730418341832430 else 4811006159558590713347373))))))

theorem alpha_row_860 : alphaRow 860 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 860 380000000000000000000000000 alphaValues860
  · intro b
    fin_cases b
    · exact alpha_part_860_0
    · exact alpha_part_860_1
    · exact alpha_part_860_2
    · exact alpha_part_860_3
    · exact alpha_part_860_4
    · exact alpha_part_860_5
    · exact alpha_part_860_6
    · exact alpha_part_860_7
    · exact alpha_part_860_8
    · exact alpha_part_860_9
    · exact alpha_part_860_10
    · exact alpha_part_860_11
    · exact alpha_part_860_12
    · exact alpha_part_860_13
    · exact alpha_part_860_14
    · exact alpha_part_860_15
    · exact alpha_part_860_16
    · exact alpha_part_860_17
    · exact alpha_part_860_18
    · exact alpha_part_860_19
    · exact alpha_part_860_20
    · exact alpha_part_860_21
    · exact alpha_part_860_22
    · exact alpha_part_860_23
    · exact alpha_part_860_24
    · exact alpha_part_860_25
    · exact alpha_part_860_26
    · exact alpha_part_860_27
    · exact alpha_part_860_28
    · exact alpha_part_860_29
    · exact alpha_part_860_30
    · exact alpha_part_860_31
    · exact alpha_part_860_32
    · exact alpha_part_860_33
    · exact alpha_part_860_34
    · exact alpha_part_860_35
    · exact alpha_part_860_36
    · exact alpha_part_860_37
    · exact alpha_part_860_38
    · exact alpha_part_860_39
    · exact alpha_part_860_40
    · exact alpha_part_860_41
    · exact alpha_part_860_42
    · exact alpha_part_860_43
    · exact alpha_part_860_44
    · exact alpha_part_860_45
    · exact alpha_part_860_46
    · exact alpha_part_860_47
    · exact alpha_part_860_48
    · exact alpha_part_860_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
