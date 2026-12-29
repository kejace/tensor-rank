module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized175 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1238386661940209534669686 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r985 col / rDen col % 65536))) + (1215057751387928907034872 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r995 col / rDen col % 65536))) + (1396229110800625552261174 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1005 col / rDen col % 65536))) + (1078458899033761284248038 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1015 col / rDen col % 65536))) + (1397503755003788717589260 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1025 col / rDen col % 65536))) + (1152865586703273056407980 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1035 col / rDen col % 65536))) + (1175302171310703591418284 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1045 col / rDen col % 65536))) + (1206823194160821702591808 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1055 col / rDen col % 65536))) + (1212185922112162692641202 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1065 col / rDen col % 65536))) + (1324488109170798512476990 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1075 col / rDen col % 65536))) + (1217177942084364021475921 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1085 col / rDen col % 65536))) + (1198227630150110589586176 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1095 col / rDen col % 65536))) + (895529716417869405070821 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1105 col / rDen col % 65536))) + (1281371011079853454967232 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1115 col / rDen col % 65536))) + (1175298237824903567337688 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1125 col / rDen col % 65536))) + (1122322937162474998747832 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1135 col / rDen col % 65536))) + (1455511459875153812248906 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1145 col / rDen col % 65536))) + (864509269691359941336688 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1155 col / rDen col % 65536))) + (1302638738247380538378802 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1165 col / rDen col % 65536))) + (1247184435138962433203121 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1175 col / rDen col % 65536))) + (1149777874233655502954482 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1185 col / rDen col % 65536))) + (1222115604721011435410520 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1195 col / rDen col % 65536))) + (1158920677664160509869822 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1205 col / rDen col % 65536))) + (1127889794961025116534856 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1215 col / rDen col % 65536))) + (1307963114132601217163611 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1225 col / rDen col % 65536))) + (1210803080760896549528317 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1235 col / rDen col % 65536))) + (1070346719068972809751465 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1245 col / rDen col % 65536))) + (1256593055652872816943276 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1255 col / rDen col % 65536))) + (1221049989984102997101241 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1265 col / rDen col % 65536))) + (1278509442371216029408534 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1275 col / rDen col % 65536))) + (1242352121994946566707056 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1285 col / rDen col % 65536))) + (1136879765600331890594848 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1295 col / rDen col % 65536))) + (1225482042846878433553760 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1305 col / rDen col % 65536))) + (1120161800960173392003568 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1315 col / rDen col % 65536))) + (1379532517261024535690726 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1325 col / rDen col % 65536))) + (1184954324026399828686032 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1335 col / rDen col % 65536))) + (1221504449423699758854172 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1345 col / rDen col % 65536))) + (1084237050126496798635018 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1355 col / rDen col % 65536))) + (1169535929785425716310206 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1365 col / rDen col % 65536))) + (1211236238260688075444704 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1375 col / rDen col % 65536))) + (1142368670888489407448608 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1385 col / rDen col % 65536))) + (1235309065330383608759248 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1395 col / rDen col % 65536))) + (1252773283560677230091645 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1405 col / rDen col % 65536))) + (1031495008825267083837931 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1415 col / rDen col % 65536))) + (1378678577316641473901836 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1425 col / rDen col % 65536))) + (1372863421572187111810513 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1435 col / rDen col % 65536))) + (1212169015238643782456791 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1445 col / rDen col % 65536))) + (1153682983475547200417968 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1455 col / rDen col % 65536))) + (1283298759341228650092986 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177731057456082074530736145 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_175 (col : Nat) : specialized175 col = jrNat 175 col := by
  rfl

def alphaSpecial175 (b : Nat) : Nat :=
  sumNat (fun j => (specialized175 (20*b+j) - if 175 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_175 (b : Nat) : alphaPart 175 b = alphaSpecial175 b := by
  unfold alphaPart alphaSpecial175
  simp only [specialized_correct_175]

theorem alpha_part_175_0 : alphaPart 175 0 = 4812344738789446307684441 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_1 : alphaPart 175 1 = 4135679871269666780180915 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_2 : alphaPart 175 2 = 5397024058777800246478912 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_3 : alphaPart 175 3 = 5172972585161482824441955 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_4 : alphaPart 175 4 = 5735654920291122612934465 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_5 : alphaPart 175 5 = 6347107228538242142661240 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_6 : alphaPart 175 6 = 7044347637378328489926304 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_7 : alphaPart 175 7 = 6736362274073937394411461 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_8 : alphaPart 175 8 = 5662631194963979058019403 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_9 : alphaPart 175 9 = 7145681729864762900895231 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_10 : alphaPart 175 10 = 6811458883831528642685698 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_11 : alphaPart 175 11 = 7271857198428807168204663 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_12 : alphaPart 175 12 = 4945996312207716487388848 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_13 : alphaPart 175 13 = 4363730528610971385661195 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_14 : alphaPart 175 14 = 5990061038333791425887776 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_15 : alphaPart 175 15 = 5824641735457629759487196 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_16 : alphaPart 175 16 = 7486909515463045281696294 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_17 : alphaPart 175 17 = 7659461511664341411778420 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_18 : alphaPart 175 18 = 7200441159902843327038231 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_19 : alphaPart 175 19 = 4406177767695587961598031 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_20 : alphaPart 175 20 = 7026986928121198567068552 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_21 : alphaPart 175 21 = 7458803380991874675637881 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_22 : alphaPart 175 22 = 5288618553833050129187135 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_23 : alphaPart 175 23 = 5148691265697435893317605 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_24 : alphaPart 175 24 = 6516892678780452137425728 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_25 : alphaPart 175 25 = 7381933119616077737986085 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_26 : alphaPart 175 26 = 6582140933235341528116278 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_27 : alphaPart 175 27 = 5214242012756375874578839 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_28 : alphaPart 175 28 = 4944243497464564836286615 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_29 : alphaPart 175 29 = 5941486738904270781420302 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_30 : alphaPart 175 30 = 5584706136020720810745463 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_31 : alphaPart 175 31 = 8203640679438326239882843 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_32 : alphaPart 175 32 = 7839501321388886548340072 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_33 : alphaPart 175 33 = 8139992860185544898165019 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_34 : alphaPart 175 34 = 6829672974992343400083236 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_35 : alphaPart 175 35 = 5330999985407402253608440 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_36 : alphaPart 175 36 = 6885872663576352373445505 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_37 : alphaPart 175 37 = 6077179191800872127376058 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_38 : alphaPart 175 38 = 9311104247289744845562584 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_39 : alphaPart 175 39 = 7169632546485695289076982 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_40 : alphaPart 175 40 = 6027852496015804105634166 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_41 : alphaPart 175 41 = 4239408872156841961264465 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_42 : alphaPart 175 42 = 5665909020165768792749310 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_43 : alphaPart 175 43 = 7683249155289200331347497 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_44 : alphaPart 175 44 = 7896999964987968679299953 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_45 : alphaPart 175 45 = 7072136413212753882067414 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_46 : alphaPart 175 46 = 6782512851831570668364253 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_47 : alphaPart 175 47 = 8091974032822376826664232 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_48 : alphaPart 175 48 = 6787286934036177621676710 := by
  rw [alpha_special_eq_175]
  decide +kernel
theorem alpha_part_175_49 : alphaPart 175 49 = 6400393003290078259727302 := by
  rw [alpha_special_eq_175]
  decide +kernel

def alphaValues175 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4812344738789446307684441 else (if b < 2 then 4135679871269666780180915 else 5397024058777800246478912)) else (if b < 4 then 5172972585161482824441955 else (if b < 5 then 5735654920291122612934465 else 6347107228538242142661240))) else (if b < 9 then (if b < 7 then 7044347637378328489926304 else (if b < 8 then 6736362274073937394411461 else 5662631194963979058019403)) else (if b < 10 then 7145681729864762900895231 else (if b < 11 then 6811458883831528642685698 else 7271857198428807168204663)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4945996312207716487388848 else (if b < 14 then 4363730528610971385661195 else 5990061038333791425887776)) else (if b < 16 then 5824641735457629759487196 else (if b < 17 then 7486909515463045281696294 else 7659461511664341411778420))) else (if b < 21 then (if b < 19 then 7200441159902843327038231 else (if b < 20 then 4406177767695587961598031 else 7026986928121198567068552)) else (if b < 23 then (if b < 22 then 7458803380991874675637881 else 5288618553833050129187135) else (if b < 24 then 5148691265697435893317605 else 6516892678780452137425728))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7381933119616077737986085 else (if b < 27 then 6582140933235341528116278 else 5214242012756375874578839)) else (if b < 29 then 4944243497464564836286615 else (if b < 30 then 5941486738904270781420302 else 5584706136020720810745463))) else (if b < 34 then (if b < 32 then 8203640679438326239882843 else (if b < 33 then 7839501321388886548340072 else 8139992860185544898165019)) else (if b < 35 then 6829672974992343400083236 else (if b < 36 then 5330999985407402253608440 else 6885872663576352373445505)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6077179191800872127376058 else (if b < 39 then 9311104247289744845562584 else 7169632546485695289076982)) else (if b < 41 then 6027852496015804105634166 else (if b < 42 then 4239408872156841961264465 else 5665909020165768792749310))) else (if b < 46 then (if b < 44 then 7683249155289200331347497 else (if b < 45 then 7896999964987968679299953 else 7072136413212753882067414)) else (if b < 48 then (if b < 47 then 6782512851831570668364253 else 8091974032822376826664232) else (if b < 49 then 6787286934036177621676710 else 6400393003290078259727302))))))

theorem alpha_row_175 : alphaRow 175 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 175 380000000000000000000000000 alphaValues175
  · intro b
    fin_cases b
    · exact alpha_part_175_0
    · exact alpha_part_175_1
    · exact alpha_part_175_2
    · exact alpha_part_175_3
    · exact alpha_part_175_4
    · exact alpha_part_175_5
    · exact alpha_part_175_6
    · exact alpha_part_175_7
    · exact alpha_part_175_8
    · exact alpha_part_175_9
    · exact alpha_part_175_10
    · exact alpha_part_175_11
    · exact alpha_part_175_12
    · exact alpha_part_175_13
    · exact alpha_part_175_14
    · exact alpha_part_175_15
    · exact alpha_part_175_16
    · exact alpha_part_175_17
    · exact alpha_part_175_18
    · exact alpha_part_175_19
    · exact alpha_part_175_20
    · exact alpha_part_175_21
    · exact alpha_part_175_22
    · exact alpha_part_175_23
    · exact alpha_part_175_24
    · exact alpha_part_175_25
    · exact alpha_part_175_26
    · exact alpha_part_175_27
    · exact alpha_part_175_28
    · exact alpha_part_175_29
    · exact alpha_part_175_30
    · exact alpha_part_175_31
    · exact alpha_part_175_32
    · exact alpha_part_175_33
    · exact alpha_part_175_34
    · exact alpha_part_175_35
    · exact alpha_part_175_36
    · exact alpha_part_175_37
    · exact alpha_part_175_38
    · exact alpha_part_175_39
    · exact alpha_part_175_40
    · exact alpha_part_175_41
    · exact alpha_part_175_42
    · exact alpha_part_175_43
    · exact alpha_part_175_44
    · exact alpha_part_175_45
    · exact alpha_part_175_46
    · exact alpha_part_175_47
    · exact alpha_part_175_48
    · exact alpha_part_175_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
