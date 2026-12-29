module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized461 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r4 col / rDen col % 65536) + 1067531162042552774945516 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r14 col / rDen col % 65536) + 1133913917395287750873316 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r24 col / rDen col % 65536) + 1127951725072110830546248 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r34 col / rDen col % 65536) + 1334427213114437715517301 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r44 col / rDen col % 65536) + 1142414084427585640303867 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r54 col / rDen col % 65536) + 1225548217976207864952478 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r64 col / rDen col % 65536) + 1355194644750141571468516 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r74 col / rDen col % 65536) + 1207404315258789237907219 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r84 col / rDen col % 65536) + 1140712376993219481064475 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r94 col / rDen col % 65536) + 1226617632368618270502358 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r104 col / rDen col % 65536) + 1315831532681227607636984 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r114 col / rDen col % 65536) + 1223391596816675990679252 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r124 col / rDen col % 65536) + 981792229078380432520931 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r134 col / rDen col % 65536) + 1170077906482646652088987 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r144 col / rDen col % 65536) + 1212287622549370753661176 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r154 col / rDen col % 65536) + 1195064694123495632988170 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r164 col / rDen col % 65536) + 1227721345454829489241976 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r174 col / rDen col % 65536) + 1399675854121666788244366 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r184 col / rDen col % 65536) + 1219862108842829664915856 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r194 col / rDen col % 65536) + 1017102411872678826586176 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r204 col / rDen col % 65536) + 1218809130192965957400480 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r214 col / rDen col % 65536) + 1309771401692849034711872 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r224 col / rDen col % 65536) + 1238607197623908786811172 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r234 col / rDen col % 65536) + 1181336235648839633423644 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r244 col / rDen col % 65536) + 1165262842435242838069111 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r254 col / rDen col % 65536) + 1191941191164742517000611 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r264 col / rDen col % 65536) + 1203026191295893461504256 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r274 col / rDen col % 65536) + 1217094071026671743288373 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r284 col / rDen col % 65536) + 1204074619054250907095216 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r294 col / rDen col % 65536) + 1210282892880395742584936 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r304 col / rDen col % 65536) + 1135794550249178067563492 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r314 col / rDen col % 65536) + 1191163363819769417655468 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r324 col / rDen col % 65536) + 1114074477940521240585586 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r334 col / rDen col % 65536) + 1299463675853489264550016 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r344 col / rDen col % 65536) + 1222724858906178519945664 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r354 col / rDen col % 65536) + 1212936154885301002019218 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r364 col / rDen col % 65536) + 1327997537963981480482862 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r374 col / rDen col % 65536) + 1219316340046526139055315 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r384 col / rDen col % 65536) + 1215761981381078230947466 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r394 col / rDen col % 65536) + 1177669509079926088172992 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r404 col / rDen col % 65536) + 1065044200674339672291634 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r414 col / rDen col % 65536) + 1168162298181037300462875 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r424 col / rDen col % 65536) + 1245399993983175547308498 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r434 col / rDen col % 65536) + 1253648587608648537353906 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r444 col / rDen col % 65536) + 1147901684938985516312685 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r454 col / rDen col % 65536) + 1238024138897148121162315 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r464 col / rDen col % 65536) + 1207703786042386202762394 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r474 col / rDen col % 65536) + 1244629422231350072815008 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r484 col / rDen col % 65536) + 1256917694866942273954240 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 175461687392673189841977276 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_461 (col : Nat) : specialized461 col = jrNat 461 col := by
  rfl

def alphaSpecial461 (b : Nat) : Nat :=
  sumNat (fun j => (specialized461 (20*b+j) - if 461 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_461 (b : Nat) : alphaPart 461 b = alphaSpecial461 b := by
  unfold alphaPart alphaSpecial461
  simp only [specialized_correct_461]

theorem alpha_part_461_0 : alphaPart 461 0 = 4674873441458828807846375 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_1 : alphaPart 461 1 = 5704652970240165913865469 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_2 : alphaPart 461 2 = 5791944265296577645227340 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_3 : alphaPart 461 3 = 6231102544529053590765010 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_4 : alphaPart 461 4 = 5713937199467751188207510 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_5 : alphaPart 461 5 = 6281490707073425656640121 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_6 : alphaPart 461 6 = 7141114109366097805835602 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_7 : alphaPart 461 7 = 6623508427157590735761042 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_8 : alphaPart 461 8 = 6672118533359874493487546 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_9 : alphaPart 461 9 = 4771202122415803653693719 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_10 : alphaPart 461 10 = 6608636541621763958853280 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_11 : alphaPart 461 11 = 6232999312431964958069873 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_12 : alphaPart 461 12 = 5051276939717984154521629 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_13 : alphaPart 461 13 = 6365806457999516500921329 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_14 : alphaPart 461 14 = 7438631778639448531764245 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_15 : alphaPart 461 15 = 5001555359489693796543261 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_16 : alphaPart 461 16 = 4775474574580182380030613 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_17 : alphaPart 461 17 = 5364300817377582232410953 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_18 : alphaPart 461 18 = 6172524116533137300886427 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_19 : alphaPart 461 19 = 6283237323960586280304443 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_20 : alphaPart 461 20 = 7625333723711897861349338 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_21 : alphaPart 461 21 = 6389296703401043842783257 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_22 : alphaPart 461 22 = 5521358222474406974424138 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_23 : alphaPart 461 23 = 4701460722044771956352786 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_24 : alphaPart 461 24 = 4122699681314333780533160 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_25 : alphaPart 461 25 = 5023557508046236782975907 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_26 : alphaPart 461 26 = 6893816986870323388033293 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_27 : alphaPart 461 27 = 5401029892600705823352439 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_28 : alphaPart 461 28 = 5934520163484730656772658 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_29 : alphaPart 461 29 = 6922280036790680228003418 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_30 : alphaPart 461 30 = 5795329379397408365024458 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_31 : alphaPart 461 31 = 7081837948514112543612305 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_32 : alphaPart 461 32 = 5233963732750856145691241 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_33 : alphaPart 461 33 = 6006143589729364401548496 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_34 : alphaPart 461 34 = 6426072660714948181603454 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_35 : alphaPart 461 35 = 7202026161537495238455466 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_36 : alphaPart 461 36 = 5504299385968053020106280 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_37 : alphaPart 461 37 = 7041401750510800412930181 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_38 : alphaPart 461 38 = 6380375435487297201110448 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_39 : alphaPart 461 39 = 6067139545246798441245444 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_40 : alphaPart 461 40 = 5283784432013199781703990 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_41 : alphaPart 461 41 = 5765242169336396526359392 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_42 : alphaPart 461 42 = 6685291951409862070677038 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_43 : alphaPart 461 43 = 4864096874499017044406907 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_44 : alphaPart 461 44 = 5499561250808928249775105 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_45 : alphaPart 461 45 = 4854192010451670532863147 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_46 : alphaPart 461 46 = 4408674925129902799993118 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_47 : alphaPart 461 47 = 5612136066939427467337082 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_48 : alphaPart 461 48 = 6308857998477630126025036 := by
  rw [alpha_special_eq_461]
  decide +kernel
theorem alpha_part_461_49 : alphaPart 461 49 = 6920333162397691429926822 := by
  rw [alpha_special_eq_461]
  decide +kernel

def alphaValues461 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4674873441458828807846375 else (if b < 2 then 5704652970240165913865469 else 5791944265296577645227340)) else (if b < 4 then 6231102544529053590765010 else (if b < 5 then 5713937199467751188207510 else 6281490707073425656640121))) else (if b < 9 then (if b < 7 then 7141114109366097805835602 else (if b < 8 then 6623508427157590735761042 else 6672118533359874493487546)) else (if b < 10 then 4771202122415803653693719 else (if b < 11 then 6608636541621763958853280 else 6232999312431964958069873)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5051276939717984154521629 else (if b < 14 then 6365806457999516500921329 else 7438631778639448531764245)) else (if b < 16 then 5001555359489693796543261 else (if b < 17 then 4775474574580182380030613 else 5364300817377582232410953))) else (if b < 21 then (if b < 19 then 6172524116533137300886427 else (if b < 20 then 6283237323960586280304443 else 7625333723711897861349338)) else (if b < 23 then (if b < 22 then 6389296703401043842783257 else 5521358222474406974424138) else (if b < 24 then 4701460722044771956352786 else 4122699681314333780533160))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5023557508046236782975907 else (if b < 27 then 6893816986870323388033293 else 5401029892600705823352439)) else (if b < 29 then 5934520163484730656772658 else (if b < 30 then 6922280036790680228003418 else 5795329379397408365024458))) else (if b < 34 then (if b < 32 then 7081837948514112543612305 else (if b < 33 then 5233963732750856145691241 else 6006143589729364401548496)) else (if b < 35 then 6426072660714948181603454 else (if b < 36 then 7202026161537495238455466 else 5504299385968053020106280)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7041401750510800412930181 else (if b < 39 then 6380375435487297201110448 else 6067139545246798441245444)) else (if b < 41 then 5283784432013199781703990 else (if b < 42 then 5765242169336396526359392 else 6685291951409862070677038))) else (if b < 46 then (if b < 44 then 4864096874499017044406907 else (if b < 45 then 5499561250808928249775105 else 4854192010451670532863147)) else (if b < 48 then (if b < 47 then 4408674925129902799993118 else 5612136066939427467337082) else (if b < 49 then 6308857998477630126025036 else 6920333162397691429926822))))))

theorem alpha_row_461 : alphaRow 461 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 461 380000000000000000000000000 alphaValues461
  · intro b
    fin_cases b
    · exact alpha_part_461_0
    · exact alpha_part_461_1
    · exact alpha_part_461_2
    · exact alpha_part_461_3
    · exact alpha_part_461_4
    · exact alpha_part_461_5
    · exact alpha_part_461_6
    · exact alpha_part_461_7
    · exact alpha_part_461_8
    · exact alpha_part_461_9
    · exact alpha_part_461_10
    · exact alpha_part_461_11
    · exact alpha_part_461_12
    · exact alpha_part_461_13
    · exact alpha_part_461_14
    · exact alpha_part_461_15
    · exact alpha_part_461_16
    · exact alpha_part_461_17
    · exact alpha_part_461_18
    · exact alpha_part_461_19
    · exact alpha_part_461_20
    · exact alpha_part_461_21
    · exact alpha_part_461_22
    · exact alpha_part_461_23
    · exact alpha_part_461_24
    · exact alpha_part_461_25
    · exact alpha_part_461_26
    · exact alpha_part_461_27
    · exact alpha_part_461_28
    · exact alpha_part_461_29
    · exact alpha_part_461_30
    · exact alpha_part_461_31
    · exact alpha_part_461_32
    · exact alpha_part_461_33
    · exact alpha_part_461_34
    · exact alpha_part_461_35
    · exact alpha_part_461_36
    · exact alpha_part_461_37
    · exact alpha_part_461_38
    · exact alpha_part_461_39
    · exact alpha_part_461_40
    · exact alpha_part_461_41
    · exact alpha_part_461_42
    · exact alpha_part_461_43
    · exact alpha_part_461_44
    · exact alpha_part_461_45
    · exact alpha_part_461_46
    · exact alpha_part_461_47
    · exact alpha_part_461_48
    · exact alpha_part_461_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
