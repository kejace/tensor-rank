module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized522 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196900440794005903244757 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r492 col / rDen col % 65536) + 1223499991272553886140690 * (r982 col / rDen col % 65536))) + (991324471942041775414076 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r502 col / rDen col % 65536) + 1262693524814298085140456 * (r992 col / rDen col % 65536))) + (1105347626074836773744956 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r512 col / rDen col % 65536) + 1367725133194385587215436 * (r1002 col / rDen col % 65536))) + (1204418766526897109791746 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r522 col / rDen col % 65536) + 1218334810127533161249721 * (r1012 col / rDen col % 65536))) + (1257569277926918732196376 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r532 col / rDen col % 65536) + 1188510888278991233125876 * (r1022 col / rDen col % 65536))) + (1052815122323845410228692 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r542 col / rDen col % 65536) + 982629167217938968824316 * (r1032 col / rDen col % 65536))) + (1150843945180003522406814 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r552 col / rDen col % 65536) + 1125612698749910397639923 * (r1042 col / rDen col % 65536))) + (1246068087133801828956736 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r562 col / rDen col % 65536) + 1138685765316175659914176 * (r1052 col / rDen col % 65536))) + (1227217322305843665996832 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r572 col / rDen col % 65536) + 1190136936599342442083200 * (r1062 col / rDen col % 65536))) + (1251106539034141706840905 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r582 col / rDen col % 65536) + 1210765298536673490423721 * (r1072 col / rDen col % 65536))) + (1096872381272420359926736 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r592 col / rDen col % 65536) + 1133318979177102856962976 * (r1082 col / rDen col % 65536))) + (1236137427739525606442320 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r602 col / rDen col % 65536) + 1169980090005554587074352 * (r1092 col / rDen col % 65536))) + (1347702983646046760126565 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r612 col / rDen col % 65536) + 1173693417976506555355797 * (r1102 col / rDen col % 65536))) + (1216474266913275652796576 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r622 col / rDen col % 65536) + 1192766266044895406668776 * (r1112 col / rDen col % 65536))) + (1428944207780192222653088 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r632 col / rDen col % 65536) + 1129752157329570652408008 * (r1122 col / rDen col % 65536))) + (1237185950417459153703169 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r642 col / rDen col % 65536) + 962020596575108330872504 * (r1132 col / rDen col % 65536))) + (1238219026088665330563849 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r652 col / rDen col % 65536) + 1325804380353873022227864 * (r1142 col / rDen col % 65536))) + (1281709273724470368890564 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r662 col / rDen col % 65536) + 1230899252151674943587740 * (r1152 col / rDen col % 65536))) + (1089600084716631842060781 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r672 col / rDen col % 65536) + 1382730394978713020020743 * (r1162 col / rDen col % 65536))) + (1132687445614076298407056 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r682 col / rDen col % 65536) + 1223339259989947098497608 * (r1172 col / rDen col % 65536))) + (1172731090361436855337030 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r692 col / rDen col % 65536) + 1208248954096052250936850 * (r1182 col / rDen col % 65536))) + (1229489579025386937578686 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r702 col / rDen col % 65536) + 1096699097667692323047766 * (r1192 col / rDen col % 65536))) + (1110412962125393538330086 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r712 col / rDen col % 65536) + 1158108702039207535567122 * (r1202 col / rDen col % 65536))) + (1462879631663803744587524 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r722 col / rDen col % 65536) + 1324079391603259188002012 * (r1212 col / rDen col % 65536))) + (1370940751137476451102277 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r732 col / rDen col % 65536) + 1004946067975972264066956 * (r1222 col / rDen col % 65536))) + (1087113716549390421046567 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r742 col / rDen col % 65536) + 1385828611658193534585583 * (r1232 col / rDen col % 65536))) + (1212215469143112959754036 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r752 col / rDen col % 65536) + 1208898309244936819104988 * (r1242 col / rDen col % 65536))) + (1326620308648236835080217 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r762 col / rDen col % 65536) + 1391150269798221871030270 * (r1252 col / rDen col % 65536))) + (1034152009821788528503858 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r772 col / rDen col % 65536) + 1054167206302004214963274 * (r1262 col / rDen col % 65536))) + (1194614427598864125302021 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r782 col / rDen col % 65536) + 1213023324272393938321406 * (r1272 col / rDen col % 65536))) + (1127277536899583085856936 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r792 col / rDen col % 65536) + 1204366708236110227125949 * (r1282 col / rDen col % 65536))) + (1064835756758274430913897 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r802 col / rDen col % 65536) + 1008047928612093657910339 * (r1292 col / rDen col % 65536))) + (1363063531399439156255623 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r812 col / rDen col % 65536) + 1161444870503111813963219 * (r1302 col / rDen col % 65536))) + (1232378984814885136530976 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r822 col / rDen col % 65536) + 1194223109255600543676704 * (r1312 col / rDen col % 65536))) + (1208461683705652477251872 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r832 col / rDen col % 65536) + 1209591579082668882527642 * (r1322 col / rDen col % 65536))) + (1115390818276547214167716 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r842 col / rDen col % 65536) + 1117733301731227627969186 * (r1332 col / rDen col % 65536))) + (1102590966891072018760032 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r852 col / rDen col % 65536) + 1221238277740954246718304 * (r1342 col / rDen col % 65536))) + (1299213833330842586105008 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r862 col / rDen col % 65536) + 1116613700763489901010704 * (r1352 col / rDen col % 65536))) + (1208204512491465576184951 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r872 col / rDen col % 65536) + 1211311836152152875771454 * (r1362 col / rDen col % 65536))) + (1199694407042452297624274 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r882 col / rDen col % 65536) + 1188873831401170617057454 * (r1372 col / rDen col % 65536))) + (1168388892694347204034525 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r892 col / rDen col % 65536) + 1246698283716879202360041 * (r1382 col / rDen col % 65536))) + (1302854792381109699719704 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r902 col / rDen col % 65536) + 1252976718308230228219422 * (r1392 col / rDen col % 65536))) + (1255796072535085932256192 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r912 col / rDen col % 65536) + 1113865872772654458353536 * (r1402 col / rDen col % 65536))) + (1230275685917665970172876 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r922 col / rDen col % 65536) + 1464543681034887072949601 * (r1412 col / rDen col % 65536))) + (1245494956607108422544032 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r932 col / rDen col % 65536) + 1209036798067188817871680 * (r1422 col / rDen col % 65536))) + (1215533348966198043824896 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r942 col / rDen col % 65536) + 1209161772196824334112512 * (r1432 col / rDen col % 65536))) + (1195222246463893312002176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r952 col / rDen col % 65536) + 1207288366671070306406545 * (r1442 col / rDen col % 65536))) + (1209649763611780073422068 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r962 col / rDen col % 65536) + 1203059398944507762319571 * (r1452 col / rDen col % 65536))) + (1190197179031074590711116 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r972 col / rDen col % 65536) + 1113730163696807334816216 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176377282869346406926727316 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_522 (col : Nat) : specialized522 col = jrNat 522 col := by
  rfl

def alphaSpecial522 (b : Nat) : Nat :=
  sumNat (fun j => (specialized522 (20*b+j) - if 522 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_522 (b : Nat) : alphaPart 522 b = alphaSpecial522 b := by
  unfold alphaPart alphaSpecial522
  simp only [specialized_correct_522]

theorem alpha_part_522_0 : alphaPart 522 0 = 7432510461647954370781646 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_1 : alphaPart 522 1 = 5815678545606474713733576 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_2 : alphaPart 522 2 = 4934204178409748319507872 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_3 : alphaPart 522 3 = 4723303620415405101380547 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_4 : alphaPart 522 4 = 5044648672186677343046099 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_5 : alphaPart 522 5 = 6239101901444461042535083 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_6 : alphaPart 522 6 = 6563583789716200877669418 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_7 : alphaPart 522 7 = 6689455605036556722148348 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_8 : alphaPart 522 8 = 4631118252745210261007117 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_9 : alphaPart 522 9 = 5947485447352718198515888 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_10 : alphaPart 522 10 = 6430905709326238962404537 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_11 : alphaPart 522 11 = 4127366182431605525849558 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_12 : alphaPart 522 12 = 6297144071839304921110930 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_13 : alphaPart 522 13 = 4433221273201332450946797 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_14 : alphaPart 522 14 = 4221549552958969774420225 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_15 : alphaPart 522 15 = 7443383134376135827937195 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_16 : alphaPart 522 16 = 5118684749973451564184310 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_17 : alphaPart 522 17 = 5042574704284794991331748 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_18 : alphaPart 522 18 = 5553430975765310697831851 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_19 : alphaPart 522 19 = 5102234856158524241876311 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_20 : alphaPart 522 20 = 5097161219458465100597401 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_21 : alphaPart 522 21 = 6410245905149020337843411 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_22 : alphaPart 522 22 = 6692425080918043851667373 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_23 : alphaPart 522 23 = 6680983832495256137039234 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_24 : alphaPart 522 24 = 4810387181980549659746995 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_25 : alphaPart 522 25 = 6255389346906987947604607 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_26 : alphaPart 522 26 = 4445796130288091342527728 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_27 : alphaPart 522 27 = 5683481328992749769253891 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_28 : alphaPart 522 28 = 3265516457652330422276203 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_29 : alphaPart 522 29 = 5359903449365740994008266 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_30 : alphaPart 522 30 = 6048622181549020035365164 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_31 : alphaPart 522 31 = 4970535019548100082559029 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_32 : alphaPart 522 32 = 4905131349347280009761659 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_33 : alphaPart 522 33 = 5050142056204046976273035 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_34 : alphaPart 522 34 = 6829126373541618500290904 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_35 : alphaPart 522 35 = 5099789437988897247988223 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_36 : alphaPart 522 36 = 5889732534524557448711910 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_37 : alphaPart 522 37 = 5325323250363263137987598 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_38 : alphaPart 522 38 = 5344435593155518551222170 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_39 : alphaPart 522 39 = 4810042263657547917826014 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_40 : alphaPart 522 40 = 5259626997308649295428927 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_41 : alphaPart 522 41 = 4455452758475633969660316 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_42 : alphaPart 522 42 = 5868574822092048139793572 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_43 : alphaPart 522 43 = 4516093398952991362877214 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_44 : alphaPart 522 44 = 6256998563553693984870816 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_45 : alphaPart 522 45 = 6590649880096637059633248 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_46 : alphaPart 522 46 = 5284908022646640808640727 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_47 : alphaPart 522 47 = 6104558667497251826919961 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_48 : alphaPart 522 48 = 3638417398940244597821058 := by
  rw [alpha_special_eq_522]
  decide +kernel
theorem alpha_part_522_49 : alphaPart 522 49 = 4115967084610858634086146 := by
  rw [alpha_special_eq_522]
  decide +kernel

def alphaValues522 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7432510461647954370781646 else (if b < 2 then 5815678545606474713733576 else 4934204178409748319507872)) else (if b < 4 then 4723303620415405101380547 else (if b < 5 then 5044648672186677343046099 else 6239101901444461042535083))) else (if b < 9 then (if b < 7 then 6563583789716200877669418 else (if b < 8 then 6689455605036556722148348 else 4631118252745210261007117)) else (if b < 10 then 5947485447352718198515888 else (if b < 11 then 6430905709326238962404537 else 4127366182431605525849558)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6297144071839304921110930 else (if b < 14 then 4433221273201332450946797 else 4221549552958969774420225)) else (if b < 16 then 7443383134376135827937195 else (if b < 17 then 5118684749973451564184310 else 5042574704284794991331748))) else (if b < 21 then (if b < 19 then 5553430975765310697831851 else (if b < 20 then 5102234856158524241876311 else 5097161219458465100597401)) else (if b < 23 then (if b < 22 then 6410245905149020337843411 else 6692425080918043851667373) else (if b < 24 then 6680983832495256137039234 else 4810387181980549659746995))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6255389346906987947604607 else (if b < 27 then 4445796130288091342527728 else 5683481328992749769253891)) else (if b < 29 then 3265516457652330422276203 else (if b < 30 then 5359903449365740994008266 else 6048622181549020035365164))) else (if b < 34 then (if b < 32 then 4970535019548100082559029 else (if b < 33 then 4905131349347280009761659 else 5050142056204046976273035)) else (if b < 35 then 6829126373541618500290904 else (if b < 36 then 5099789437988897247988223 else 5889732534524557448711910)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5325323250363263137987598 else (if b < 39 then 5344435593155518551222170 else 4810042263657547917826014)) else (if b < 41 then 5259626997308649295428927 else (if b < 42 then 4455452758475633969660316 else 5868574822092048139793572))) else (if b < 46 then (if b < 44 then 4516093398952991362877214 else (if b < 45 then 6256998563553693984870816 else 6590649880096637059633248)) else (if b < 48 then (if b < 47 then 5284908022646640808640727 else 6104558667497251826919961) else (if b < 49 then 3638417398940244597821058 else 4115967084610858634086146))))))

theorem alpha_row_522 : alphaRow 522 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 522 380000000000000000000000000 alphaValues522
  · intro b
    fin_cases b
    · exact alpha_part_522_0
    · exact alpha_part_522_1
    · exact alpha_part_522_2
    · exact alpha_part_522_3
    · exact alpha_part_522_4
    · exact alpha_part_522_5
    · exact alpha_part_522_6
    · exact alpha_part_522_7
    · exact alpha_part_522_8
    · exact alpha_part_522_9
    · exact alpha_part_522_10
    · exact alpha_part_522_11
    · exact alpha_part_522_12
    · exact alpha_part_522_13
    · exact alpha_part_522_14
    · exact alpha_part_522_15
    · exact alpha_part_522_16
    · exact alpha_part_522_17
    · exact alpha_part_522_18
    · exact alpha_part_522_19
    · exact alpha_part_522_20
    · exact alpha_part_522_21
    · exact alpha_part_522_22
    · exact alpha_part_522_23
    · exact alpha_part_522_24
    · exact alpha_part_522_25
    · exact alpha_part_522_26
    · exact alpha_part_522_27
    · exact alpha_part_522_28
    · exact alpha_part_522_29
    · exact alpha_part_522_30
    · exact alpha_part_522_31
    · exact alpha_part_522_32
    · exact alpha_part_522_33
    · exact alpha_part_522_34
    · exact alpha_part_522_35
    · exact alpha_part_522_36
    · exact alpha_part_522_37
    · exact alpha_part_522_38
    · exact alpha_part_522_39
    · exact alpha_part_522_40
    · exact alpha_part_522_41
    · exact alpha_part_522_42
    · exact alpha_part_522_43
    · exact alpha_part_522_44
    · exact alpha_part_522_45
    · exact alpha_part_522_46
    · exact alpha_part_522_47
    · exact alpha_part_522_48
    · exact alpha_part_522_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
