module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized460 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176278715588674740050677963 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_460 (col : Nat) : specialized460 col = jrNat 460 col := by
  rfl

def alphaSpecial460 (b : Nat) : Nat :=
  sumNat (fun j => (specialized460 (20*b+j) - if 460 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_460 (b : Nat) : alphaPart 460 b = alphaSpecial460 b := by
  unfold alphaPart alphaSpecial460
  simp only [specialized_correct_460]

theorem alpha_part_460_0 : alphaPart 460 0 = 5768767412695433853623274 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_1 : alphaPart 460 1 = 8741928047825730448090866 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_2 : alphaPart 460 2 = 7936892835192235967041352 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_3 : alphaPart 460 3 = 7903235961210829585020964 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_4 : alphaPart 460 4 = 5273619475210819880703751 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_5 : alphaPart 460 5 = 8880803044693594750188049 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_6 : alphaPart 460 6 = 7498299653758664413821279 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_7 : alphaPart 460 7 = 5914677439366291874729796 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_8 : alphaPart 460 8 = 7265394734421126642670645 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_9 : alphaPart 460 9 = 7547027070953663717507281 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_10 : alphaPart 460 10 = 6846753006233834783696373 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_11 : alphaPart 460 11 = 5522572552048510714486599 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_12 : alphaPart 460 12 = 8642106687701055485582983 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_13 : alphaPart 460 13 = 7868705159347911201554093 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_14 : alphaPart 460 14 = 5704415145971584969616896 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_15 : alphaPart 460 15 = 5395723603794750200226123 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_16 : alphaPart 460 16 = 7660420465748723776166794 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_17 : alphaPart 460 17 = 5663095094318688906977914 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_18 : alphaPart 460 18 = 6243173154802028416330895 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_19 : alphaPart 460 19 = 8780362115076993051833191 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_20 : alphaPart 460 20 = 6976372136140309689160723 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_21 : alphaPart 460 21 = 7319205402230209848838244 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_22 : alphaPart 460 22 = 4977338789784540773629728 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_23 : alphaPart 460 23 = 6975209603163602022347989 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_24 : alphaPart 460 24 = 7782706050142582697989174 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_25 : alphaPart 460 25 = 5143926485144244793583352 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_26 : alphaPart 460 26 = 5734446924554695703243473 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_27 : alphaPart 460 27 = 5470155901801585052761140 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_28 : alphaPart 460 28 = 4931364067131116189887201 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_29 : alphaPart 460 29 = 9814869416150349819499632 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_30 : alphaPart 460 30 = 6949998652450250074488816 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_31 : alphaPart 460 31 = 8065392068355217953602027 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_32 : alphaPart 460 32 = 8892765872807420779454606 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_33 : alphaPart 460 33 = 7018247794865538771698615 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_34 : alphaPart 460 34 = 8699251902008060765329072 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_35 : alphaPart 460 35 = 9036369077468710014673571 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_36 : alphaPart 460 36 = 7731664056641736528690112 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_37 : alphaPart 460 37 = 9112498606758817753686478 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_38 : alphaPart 460 38 = 8836930880869940489791380 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_39 : alphaPart 460 39 = 6951221291354301030944816 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_40 : alphaPart 460 40 = 7639289173392260992312835 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_41 : alphaPart 460 41 = 7611168992299576719070078 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_42 : alphaPart 460 42 = 7283161215588930764198681 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_43 : alphaPart 460 43 = 5585599056606300988566057 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_44 : alphaPart 460 44 = 10638623494278495408545063 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_45 : alphaPart 460 45 = 7326335474590761743279044 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_46 : alphaPart 460 46 = 5893151332193924719170861 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_47 : alphaPart 460 47 = 5619785100023881246710082 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_48 : alphaPart 460 48 = 7233698308795979958295061 := by
  rw [alpha_special_eq_460]
  decide +kernel
theorem alpha_part_460_49 : alphaPart 460 49 = 5554492840048069160683178 := by
  rw [alpha_special_eq_460]
  decide +kernel

def alphaValues460 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5768767412695433853623274 else (if b < 2 then 8741928047825730448090866 else 7936892835192235967041352)) else (if b < 4 then 7903235961210829585020964 else (if b < 5 then 5273619475210819880703751 else 8880803044693594750188049))) else (if b < 9 then (if b < 7 then 7498299653758664413821279 else (if b < 8 then 5914677439366291874729796 else 7265394734421126642670645)) else (if b < 10 then 7547027070953663717507281 else (if b < 11 then 6846753006233834783696373 else 5522572552048510714486599)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8642106687701055485582983 else (if b < 14 then 7868705159347911201554093 else 5704415145971584969616896)) else (if b < 16 then 5395723603794750200226123 else (if b < 17 then 7660420465748723776166794 else 5663095094318688906977914))) else (if b < 21 then (if b < 19 then 6243173154802028416330895 else (if b < 20 then 8780362115076993051833191 else 6976372136140309689160723)) else (if b < 23 then (if b < 22 then 7319205402230209848838244 else 4977338789784540773629728) else (if b < 24 then 6975209603163602022347989 else 7782706050142582697989174))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5143926485144244793583352 else (if b < 27 then 5734446924554695703243473 else 5470155901801585052761140)) else (if b < 29 then 4931364067131116189887201 else (if b < 30 then 9814869416150349819499632 else 6949998652450250074488816))) else (if b < 34 then (if b < 32 then 8065392068355217953602027 else (if b < 33 then 8892765872807420779454606 else 7018247794865538771698615)) else (if b < 35 then 8699251902008060765329072 else (if b < 36 then 9036369077468710014673571 else 7731664056641736528690112)))) else (if b < 43 then (if b < 40 then (if b < 38 then 9112498606758817753686478 else (if b < 39 then 8836930880869940489791380 else 6951221291354301030944816)) else (if b < 41 then 7639289173392260992312835 else (if b < 42 then 7611168992299576719070078 else 7283161215588930764198681))) else (if b < 46 then (if b < 44 then 5585599056606300988566057 else (if b < 45 then 10638623494278495408545063 else 7326335474590761743279044)) else (if b < 48 then (if b < 47 then 5893151332193924719170861 else 5619785100023881246710082) else (if b < 49 then 7233698308795979958295061 else 5554492840048069160683178))))))

theorem alpha_row_460 : alphaRow 460 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 460 380000000000000000000000000 alphaValues460
  · intro b
    fin_cases b
    · exact alpha_part_460_0
    · exact alpha_part_460_1
    · exact alpha_part_460_2
    · exact alpha_part_460_3
    · exact alpha_part_460_4
    · exact alpha_part_460_5
    · exact alpha_part_460_6
    · exact alpha_part_460_7
    · exact alpha_part_460_8
    · exact alpha_part_460_9
    · exact alpha_part_460_10
    · exact alpha_part_460_11
    · exact alpha_part_460_12
    · exact alpha_part_460_13
    · exact alpha_part_460_14
    · exact alpha_part_460_15
    · exact alpha_part_460_16
    · exact alpha_part_460_17
    · exact alpha_part_460_18
    · exact alpha_part_460_19
    · exact alpha_part_460_20
    · exact alpha_part_460_21
    · exact alpha_part_460_22
    · exact alpha_part_460_23
    · exact alpha_part_460_24
    · exact alpha_part_460_25
    · exact alpha_part_460_26
    · exact alpha_part_460_27
    · exact alpha_part_460_28
    · exact alpha_part_460_29
    · exact alpha_part_460_30
    · exact alpha_part_460_31
    · exact alpha_part_460_32
    · exact alpha_part_460_33
    · exact alpha_part_460_34
    · exact alpha_part_460_35
    · exact alpha_part_460_36
    · exact alpha_part_460_37
    · exact alpha_part_460_38
    · exact alpha_part_460_39
    · exact alpha_part_460_40
    · exact alpha_part_460_41
    · exact alpha_part_460_42
    · exact alpha_part_460_43
    · exact alpha_part_460_44
    · exact alpha_part_460_45
    · exact alpha_part_460_46
    · exact alpha_part_460_47
    · exact alpha_part_460_48
    · exact alpha_part_460_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
