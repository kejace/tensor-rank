module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized575 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1238386661940209534669686 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r985 col / rDen col % 65536))) + (1215057751387928907034872 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r995 col / rDen col % 65536))) + (1396229110800625552261174 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1005 col / rDen col % 65536))) + (1078458899033761284248038 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1015 col / rDen col % 65536))) + (1397503755003788717589260 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1025 col / rDen col % 65536))) + (1152865586703273056407980 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1035 col / rDen col % 65536))) + (1175302171310703591418284 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1045 col / rDen col % 65536))) + (1206823194160821702591808 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1055 col / rDen col % 65536))) + (1212185922112162692641202 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1065 col / rDen col % 65536))) + (1324488109170798512476990 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1075 col / rDen col % 65536))) + (1217177942084364021475921 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1085 col / rDen col % 65536))) + (1198227630150110589586176 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1095 col / rDen col % 65536))) + (895529716417869405070821 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1105 col / rDen col % 65536))) + (1281371011079853454967232 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1115 col / rDen col % 65536))) + (1175298237824903567337688 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1125 col / rDen col % 65536))) + (1122322937162474998747832 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1135 col / rDen col % 65536))) + (1455511459875153812248906 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1145 col / rDen col % 65536))) + (864509269691359941336688 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1155 col / rDen col % 65536))) + (1302638738247380538378802 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1165 col / rDen col % 65536))) + (1247184435138962433203121 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1175 col / rDen col % 65536))) + (1149777874233655502954482 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1185 col / rDen col % 65536))) + (1222115604721011435410520 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1195 col / rDen col % 65536))) + (1158920677664160509869822 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1205 col / rDen col % 65536))) + (1127889794961025116534856 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1215 col / rDen col % 65536))) + (1307963114132601217163611 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1225 col / rDen col % 65536))) + (1210803080760896549528317 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1235 col / rDen col % 65536))) + (1070346719068972809751465 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1245 col / rDen col % 65536))) + (1256593055652872816943276 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1255 col / rDen col % 65536))) + (1221049989984102997101241 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1265 col / rDen col % 65536))) + (1278509442371216029408534 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1275 col / rDen col % 65536))) + (1242352121994946566707056 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1285 col / rDen col % 65536))) + (1136879765600331890594848 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1295 col / rDen col % 65536))) + (1225482042846878433553760 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1305 col / rDen col % 65536))) + (1120161800960173392003568 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1315 col / rDen col % 65536))) + (1379532517261024535690726 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1325 col / rDen col % 65536))) + (1184954324026399828686032 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1335 col / rDen col % 65536))) + (1221504449423699758854172 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1345 col / rDen col % 65536))) + (1084237050126496798635018 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1355 col / rDen col % 65536))) + (1169535929785425716310206 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1365 col / rDen col % 65536))) + (1211236238260688075444704 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1375 col / rDen col % 65536))) + (1142368670888489407448608 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1385 col / rDen col % 65536))) + (1235309065330383608759248 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1395 col / rDen col % 65536))) + (1252773283560677230091645 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1405 col / rDen col % 65536))) + (1031495008825267083837931 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1415 col / rDen col % 65536))) + (1378678577316641473901836 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1425 col / rDen col % 65536))) + (1372863421572187111810513 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1435 col / rDen col % 65536))) + (1212169015238643782456791 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1445 col / rDen col % 65536))) + (1153682983475547200417968 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1455 col / rDen col % 65536))) + (1283298759341228650092986 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177104028950831269006269125 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_575 (col : Nat) : specialized575 col = jrNat 575 col := by
  rfl

def alphaSpecial575 (b : Nat) : Nat :=
  sumNat (fun j => (specialized575 (20*b+j) - if 575 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_575 (b : Nat) : alphaPart 575 b = alphaSpecial575 b := by
  unfold alphaPart alphaSpecial575
  simp only [specialized_correct_575]

theorem alpha_part_575_0 : alphaPart 575 0 = 4656963161178452504888304 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_1 : alphaPart 575 1 = 5869145888962987175068710 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_2 : alphaPart 575 2 = 5752567492889073600826065 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_3 : alphaPart 575 3 = 4388566346354154578940688 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_4 : alphaPart 575 4 = 6278562564432159630177386 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_5 : alphaPart 575 5 = 5994629211947830484828017 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_6 : alphaPart 575 6 = 5121876578744341496745192 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_7 : alphaPart 575 7 = 6585405953863350926241105 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_8 : alphaPart 575 8 = 4398594437967328022345242 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_9 : alphaPart 575 9 = 4714199675216842297274777 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_10 : alphaPart 575 10 = 6462225644830877450584393 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_11 : alphaPart 575 11 = 7341626464961561699694362 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_12 : alphaPart 575 12 = 4898597527380477044514729 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_13 : alphaPart 575 13 = 4631930743843732086904318 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_14 : alphaPart 575 14 = 5029447517857376267465619 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_15 : alphaPart 575 15 = 6216051107534220301120871 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_16 : alphaPart 575 16 = 4315834393772625060199829 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_17 : alphaPart 575 17 = 6365696068790875693124031 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_18 : alphaPart 575 18 = 5927260122495702941556648 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_19 : alphaPart 575 19 = 5228244177091583491205672 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_20 : alphaPart 575 20 = 5227466800243033728167351 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_21 : alphaPart 575 21 = 4375041225233677853125434 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_22 : alphaPart 575 22 = 4905177652256813485315813 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_23 : alphaPart 575 23 = 6175129703116790331394352 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_24 : alphaPart 575 24 = 5376373767562403379378622 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_25 : alphaPart 575 25 = 5579870625793725949820749 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_26 : alphaPart 575 26 = 5202435286001647925610392 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_27 : alphaPart 575 27 = 5681855530118835977664179 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_28 : alphaPart 575 28 = 6727019212461688903413940 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_29 : alphaPart 575 29 = 6838646580718646976677308 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_30 : alphaPart 575 30 = 5657942370519782394940639 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_31 : alphaPart 575 31 = 6718958014077042460122169 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_32 : alphaPart 575 32 = 5855119651390498198467776 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_33 : alphaPart 575 33 = 5450845905743459620537888 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_34 : alphaPart 575 34 = 6992671673149827370731846 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_35 : alphaPart 575 35 = 5782729491837356435282895 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_36 : alphaPart 575 36 = 5847608291609914140496829 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_37 : alphaPart 575 37 = 4693370004734551021760720 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_38 : alphaPart 575 38 = 6033560469279434470082901 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_39 : alphaPart 575 39 = 4260050183281556256130878 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_40 : alphaPart 575 40 = 4140419845414133784827989 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_41 : alphaPart 575 41 = 4484868486530250315064521 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_42 : alphaPart 575 42 = 6077800278634684028896484 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_43 : alphaPart 575 43 = 4840473366692034484798266 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_44 : alphaPart 575 44 = 7254413100158828138205508 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_45 : alphaPart 575 45 = 5819706971985550317118780 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_46 : alphaPart 575 46 = 6341189734929967559231973 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_47 : alphaPart 575 47 = 4628964795758253448789317 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_48 : alphaPart 575 48 = 7508305235344258594728390 := by
  rw [alpha_special_eq_575]
  decide +kernel
theorem alpha_part_575_49 : alphaPart 575 49 = 4537146044954568351708898 := by
  rw [alpha_special_eq_575]
  decide +kernel

def alphaValues575 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4656963161178452504888304 else (if b < 2 then 5869145888962987175068710 else 5752567492889073600826065)) else (if b < 4 then 4388566346354154578940688 else (if b < 5 then 6278562564432159630177386 else 5994629211947830484828017))) else (if b < 9 then (if b < 7 then 5121876578744341496745192 else (if b < 8 then 6585405953863350926241105 else 4398594437967328022345242)) else (if b < 10 then 4714199675216842297274777 else (if b < 11 then 6462225644830877450584393 else 7341626464961561699694362)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4898597527380477044514729 else (if b < 14 then 4631930743843732086904318 else 5029447517857376267465619)) else (if b < 16 then 6216051107534220301120871 else (if b < 17 then 4315834393772625060199829 else 6365696068790875693124031))) else (if b < 21 then (if b < 19 then 5927260122495702941556648 else (if b < 20 then 5228244177091583491205672 else 5227466800243033728167351)) else (if b < 23 then (if b < 22 then 4375041225233677853125434 else 4905177652256813485315813) else (if b < 24 then 6175129703116790331394352 else 5376373767562403379378622))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5579870625793725949820749 else (if b < 27 then 5202435286001647925610392 else 5681855530118835977664179)) else (if b < 29 then 6727019212461688903413940 else (if b < 30 then 6838646580718646976677308 else 5657942370519782394940639))) else (if b < 34 then (if b < 32 then 6718958014077042460122169 else (if b < 33 then 5855119651390498198467776 else 5450845905743459620537888)) else (if b < 35 then 6992671673149827370731846 else (if b < 36 then 5782729491837356435282895 else 5847608291609914140496829)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4693370004734551021760720 else (if b < 39 then 6033560469279434470082901 else 4260050183281556256130878)) else (if b < 41 then 4140419845414133784827989 else (if b < 42 then 4484868486530250315064521 else 6077800278634684028896484))) else (if b < 46 then (if b < 44 then 4840473366692034484798266 else (if b < 45 then 7254413100158828138205508 else 5819706971985550317118780)) else (if b < 48 then (if b < 47 then 6341189734929967559231973 else 4628964795758253448789317) else (if b < 49 then 7508305235344258594728390 else 4537146044954568351708898))))))

theorem alpha_row_575 : alphaRow 575 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 575 380000000000000000000000000 alphaValues575
  · intro b
    fin_cases b
    · exact alpha_part_575_0
    · exact alpha_part_575_1
    · exact alpha_part_575_2
    · exact alpha_part_575_3
    · exact alpha_part_575_4
    · exact alpha_part_575_5
    · exact alpha_part_575_6
    · exact alpha_part_575_7
    · exact alpha_part_575_8
    · exact alpha_part_575_9
    · exact alpha_part_575_10
    · exact alpha_part_575_11
    · exact alpha_part_575_12
    · exact alpha_part_575_13
    · exact alpha_part_575_14
    · exact alpha_part_575_15
    · exact alpha_part_575_16
    · exact alpha_part_575_17
    · exact alpha_part_575_18
    · exact alpha_part_575_19
    · exact alpha_part_575_20
    · exact alpha_part_575_21
    · exact alpha_part_575_22
    · exact alpha_part_575_23
    · exact alpha_part_575_24
    · exact alpha_part_575_25
    · exact alpha_part_575_26
    · exact alpha_part_575_27
    · exact alpha_part_575_28
    · exact alpha_part_575_29
    · exact alpha_part_575_30
    · exact alpha_part_575_31
    · exact alpha_part_575_32
    · exact alpha_part_575_33
    · exact alpha_part_575_34
    · exact alpha_part_575_35
    · exact alpha_part_575_36
    · exact alpha_part_575_37
    · exact alpha_part_575_38
    · exact alpha_part_575_39
    · exact alpha_part_575_40
    · exact alpha_part_575_41
    · exact alpha_part_575_42
    · exact alpha_part_575_43
    · exact alpha_part_575_44
    · exact alpha_part_575_45
    · exact alpha_part_575_46
    · exact alpha_part_575_47
    · exact alpha_part_575_48
    · exact alpha_part_575_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
