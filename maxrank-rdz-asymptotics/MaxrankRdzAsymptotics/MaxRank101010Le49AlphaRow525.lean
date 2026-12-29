module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized525 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219171764765886835564806 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r492 col / rDen col % 65536) + 1223499991272553886140690 * (r985 col / rDen col % 65536))) + (1190481242730995978120736 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r502 col / rDen col % 65536) + 1262693524814298085140456 * (r995 col / rDen col % 65536))) + (1028042134147644514756936 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r512 col / rDen col % 65536) + 1367725133194385587215436 * (r1005 col / rDen col % 65536))) + (1230536738846190547550566 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r522 col / rDen col % 65536) + 1218334810127533161249721 * (r1015 col / rDen col % 65536))) + (1268043037450352652902476 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r532 col / rDen col % 65536) + 1188510888278991233125876 * (r1025 col / rDen col % 65536))) + (1332038012355942119154140 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r542 col / rDen col % 65536) + 982629167217938968824316 * (r1035 col / rDen col % 65536))) + (1119074971779369433305374 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r552 col / rDen col % 65536) + 1125612698749910397639923 * (r1045 col / rDen col % 65536))) + (1202696646737048534852986 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r562 col / rDen col % 65536) + 1138685765316175659914176 * (r1055 col / rDen col % 65536))) + (1210443825385093582947088 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r572 col / rDen col % 65536) + 1190136936599342442083200 * (r1065 col / rDen col % 65536))) + (1176366491743788285262033 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r582 col / rDen col % 65536) + 1210765298536673490423721 * (r1075 col / rDen col % 65536))) + (1182623404983988398813346 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r592 col / rDen col % 65536) + 1133318979177102856962976 * (r1085 col / rDen col % 65536))) + (1213491804847551623627776 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r602 col / rDen col % 65536) + 1169980090005554587074352 * (r1095 col / rDen col % 65536))) + (1017564927551025845789321 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r612 col / rDen col % 65536) + 1173693417976506555355797 * (r1105 col / rDen col % 65536))) + (1234138835233935922443776 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r622 col / rDen col % 65536) + 1192766266044895406668776 * (r1115 col / rDen col % 65536))) + (1168218171928212429570112 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r632 col / rDen col % 65536) + 1129752157329570652408008 * (r1125 col / rDen col % 65536))) + (1305626864210784687045562 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r642 col / rDen col % 65536) + 962020596575108330872504 * (r1135 col / rDen col % 65536))) + (1338852041318577000357606 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r652 col / rDen col % 65536) + 1325804380353873022227864 * (r1145 col / rDen col % 65536))) + (1077498340197734951057860 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r662 col / rDen col % 65536) + 1230899252151674943587740 * (r1155 col / rDen col % 65536))) + (1037536231554212504263930 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r672 col / rDen col % 65536) + 1382730394978713020020743 * (r1165 col / rDen col % 65536))) + (1147516039684559835702316 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r682 col / rDen col % 65536) + 1223339259989947098497608 * (r1175 col / rDen col % 65536))) + (1187295878323479466746282 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r692 col / rDen col % 65536) + 1208248954096052250936850 * (r1185 col / rDen col % 65536))) + (1290282759807708781881616 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r702 col / rDen col % 65536) + 1096699097667692323047766 * (r1195 col / rDen col % 65536))) + (1115938735227405996122010 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r712 col / rDen col % 65536) + 1158108702039207535567122 * (r1205 col / rDen col % 65536))) + (1066658525036477650814032 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r722 col / rDen col % 65536) + 1324079391603259188002012 * (r1215 col / rDen col % 65536))) + (1322494596978323388575021 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r732 col / rDen col % 65536) + 1004946067975972264066956 * (r1225 col / rDen col % 65536))) + (1250008183762075504134419 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r742 col / rDen col % 65536) + 1385828611658193534585583 * (r1235 col / rDen col % 65536))) + (1198044825130218733892484 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r752 col / rDen col % 65536) + 1208898309244936819104988 * (r1245 col / rDen col % 65536))) + (1078034076656942662249726 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r762 col / rDen col % 65536) + 1391150269798221871030270 * (r1255 col / rDen col % 65536))) + (1130622311582860990720306 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r772 col / rDen col % 65536) + 1054167206302004214963274 * (r1265 col / rDen col % 65536))) + (1203012668317095913509266 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r782 col / rDen col % 65536) + 1213023324272393938321406 * (r1275 col / rDen col % 65536))) + (1180455550098794456459596 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r792 col / rDen col % 65536) + 1204366708236110227125949 * (r1285 col / rDen col % 65536))) + (1314855091758453919543867 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r802 col / rDen col % 65536) + 1008047928612093657910339 * (r1295 col / rDen col % 65536))) + (1263327842884295963068448 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r812 col / rDen col % 65536) + 1161444870503111813963219 * (r1305 col / rDen col % 65536))) + (1188954354187375121991984 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r822 col / rDen col % 65536) + 1194223109255600543676704 * (r1315 col / rDen col % 65536))) + (1209847330933993583640626 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r832 col / rDen col % 65536) + 1209591579082668882527642 * (r1325 col / rDen col % 65536))) + (1253223203748239253889912 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r842 col / rDen col % 65536) + 1117733301731227627969186 * (r1335 col / rDen col % 65536))) + (1184611551850084311226048 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r852 col / rDen col % 65536) + 1221238277740954246718304 * (r1345 col / rDen col % 65536))) + (1338410084719369361958832 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r862 col / rDen col % 65536) + 1116613700763489901010704 * (r1355 col / rDen col % 65536))) + (1205397057666388388834035 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r872 col / rDen col % 65536) + 1211311836152152875771454 * (r1365 col / rDen col % 65536))) + (1206588138442023064530528 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r882 col / rDen col % 65536) + 1188873831401170617057454 * (r1375 col / rDen col % 65536))) + (1158586944419890644711712 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r892 col / rDen col % 65536) + 1246698283716879202360041 * (r1385 col / rDen col % 65536))) + (1143309236321055967251688 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r902 col / rDen col % 65536) + 1252976718308230228219422 * (r1395 col / rDen col % 65536))) + (1316502377830695797879488 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r912 col / rDen col % 65536) + 1113865872772654458353536 * (r1405 col / rDen col % 65536))) + (1399843984171110356640251 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r922 col / rDen col % 65536) + 1464543681034887072949601 * (r1415 col / rDen col % 65536))) + (1241430808902026518594480 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r932 col / rDen col % 65536) + 1209036798067188817871680 * (r1425 col / rDen col % 65536))) + (1196828107170118818329344 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r942 col / rDen col % 65536) + 1209161772196824334112512 * (r1435 col / rDen col % 65536))) + (1209274230794699803565967 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r952 col / rDen col % 65536) + 1207288366671070306406545 * (r1445 col / rDen col % 65536))) + (1216435972774758869083510 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r962 col / rDen col % 65536) + 1203059398944507762319571 * (r1455 col / rDen col % 65536))) + (1175883922077190199657576 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r972 col / rDen col % 65536) + 1113730163696807334816216 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 175947474847739600496434438 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_525 (col : Nat) : specialized525 col = jrNat 525 col := by
  rfl

def alphaSpecial525 (b : Nat) : Nat :=
  sumNat (fun j => (specialized525 (20*b+j) - if 525 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_525 (b : Nat) : alphaPart 525 b = alphaSpecial525 b := by
  unfold alphaPart alphaSpecial525
  simp only [specialized_correct_525]

theorem alpha_part_525_0 : alphaPart 525 0 = 5755360621253428203995525 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_1 : alphaPart 525 1 = 3451766776033105967963782 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_2 : alphaPart 525 2 = 6033409682096896536867310 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_3 : alphaPart 525 3 = 5708366430295751307350795 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_4 : alphaPart 525 4 = 5479029938211229537424410 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_5 : alphaPart 525 5 = 6595779163692804571172203 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_6 : alphaPart 525 6 = 6159703335354613896347954 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_7 : alphaPart 525 7 = 4522305554004151558630363 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_8 : alphaPart 525 8 = 4705867247235725845535078 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_9 : alphaPart 525 9 = 6489841633829324576518807 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_10 : alphaPart 525 10 = 4155469725302797322165006 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_11 : alphaPart 525 11 = 5691031123930009228355300 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_12 : alphaPart 525 12 = 4027937390857853820697835 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_13 : alphaPart 525 13 = 4659401704688781745009669 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_14 : alphaPart 525 14 = 5975517023962059533242283 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_15 : alphaPart 525 15 = 3322988185538667146265802 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_16 : alphaPart 525 16 = 5395157253511875705793651 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_17 : alphaPart 525 17 = 6011142176654147638633417 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_18 : alphaPart 525 18 = 5884205535515969484400876 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_19 : alphaPart 525 19 = 5115311563425939328520538 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_20 : alphaPart 525 20 = 6726651268849911884920073 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_21 : alphaPart 525 21 = 4337234484023761502558500 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_22 : alphaPart 525 22 = 6634764365191732391627053 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_23 : alphaPart 525 23 = 5860470521330457415217579 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_24 : alphaPart 525 24 = 6523104115373071952659502 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_25 : alphaPart 525 25 = 3720121584523140233465289 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_26 : alphaPart 525 26 = 5304618315885557795218491 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_27 : alphaPart 525 27 = 4818257664398269100440000 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_28 : alphaPart 525 28 = 5589674094393097492773576 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_29 : alphaPart 525 29 = 3931722853713878749656204 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_30 : alphaPart 525 30 = 5387606202693020606165857 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_31 : alphaPart 525 31 = 5521862410556625211554294 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_32 : alphaPart 525 32 = 5586098940670306160825706 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_33 : alphaPart 525 33 = 5668181221990840764853131 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_34 : alphaPart 525 34 = 4963481230743493193327187 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_35 : alphaPart 525 35 = 5383393403083350365459704 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_36 : alphaPart 525 36 = 3980367044113044148408676 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_37 : alphaPart 525 37 = 4724047844327907633558798 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_38 : alphaPart 525 38 = 5464839794443955389803004 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_39 : alphaPart 525 39 = 5836108253818755974658684 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_40 : alphaPart 525 40 = 6430509726826427460542938 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_41 : alphaPart 525 41 = 5168668694276149522197518 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_42 : alphaPart 525 42 = 5125769986967931619818410 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_43 : alphaPart 525 43 = 4045450883259007519439170 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_44 : alphaPart 525 44 = 5050079910522247928472798 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_45 : alphaPart 525 45 = 5666517655545280140771501 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_46 : alphaPart 525 46 = 5468734585261482840033507 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_47 : alphaPart 525 47 = 3407204119651011079040314 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_48 : alphaPart 525 48 = 4574600914971330561709050 := by
  rw [alpha_special_eq_525]
  decide +kernel
theorem alpha_part_525_49 : alphaPart 525 49 = 4284665198821761580960407 := by
  rw [alpha_special_eq_525]
  decide +kernel

def alphaValues525 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5755360621253428203995525 else (if b < 2 then 3451766776033105967963782 else 6033409682096896536867310)) else (if b < 4 then 5708366430295751307350795 else (if b < 5 then 5479029938211229537424410 else 6595779163692804571172203))) else (if b < 9 then (if b < 7 then 6159703335354613896347954 else (if b < 8 then 4522305554004151558630363 else 4705867247235725845535078)) else (if b < 10 then 6489841633829324576518807 else (if b < 11 then 4155469725302797322165006 else 5691031123930009228355300)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4027937390857853820697835 else (if b < 14 then 4659401704688781745009669 else 5975517023962059533242283)) else (if b < 16 then 3322988185538667146265802 else (if b < 17 then 5395157253511875705793651 else 6011142176654147638633417))) else (if b < 21 then (if b < 19 then 5884205535515969484400876 else (if b < 20 then 5115311563425939328520538 else 6726651268849911884920073)) else (if b < 23 then (if b < 22 then 4337234484023761502558500 else 6634764365191732391627053) else (if b < 24 then 5860470521330457415217579 else 6523104115373071952659502))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3720121584523140233465289 else (if b < 27 then 5304618315885557795218491 else 4818257664398269100440000)) else (if b < 29 then 5589674094393097492773576 else (if b < 30 then 3931722853713878749656204 else 5387606202693020606165857))) else (if b < 34 then (if b < 32 then 5521862410556625211554294 else (if b < 33 then 5586098940670306160825706 else 5668181221990840764853131)) else (if b < 35 then 4963481230743493193327187 else (if b < 36 then 5383393403083350365459704 else 3980367044113044148408676)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4724047844327907633558798 else (if b < 39 then 5464839794443955389803004 else 5836108253818755974658684)) else (if b < 41 then 6430509726826427460542938 else (if b < 42 then 5168668694276149522197518 else 5125769986967931619818410))) else (if b < 46 then (if b < 44 then 4045450883259007519439170 else (if b < 45 then 5050079910522247928472798 else 5666517655545280140771501)) else (if b < 48 then (if b < 47 then 5468734585261482840033507 else 3407204119651011079040314) else (if b < 49 then 4574600914971330561709050 else 4284665198821761580960407))))))

theorem alpha_row_525 : alphaRow 525 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 525 380000000000000000000000000 alphaValues525
  · intro b
    fin_cases b
    · exact alpha_part_525_0
    · exact alpha_part_525_1
    · exact alpha_part_525_2
    · exact alpha_part_525_3
    · exact alpha_part_525_4
    · exact alpha_part_525_5
    · exact alpha_part_525_6
    · exact alpha_part_525_7
    · exact alpha_part_525_8
    · exact alpha_part_525_9
    · exact alpha_part_525_10
    · exact alpha_part_525_11
    · exact alpha_part_525_12
    · exact alpha_part_525_13
    · exact alpha_part_525_14
    · exact alpha_part_525_15
    · exact alpha_part_525_16
    · exact alpha_part_525_17
    · exact alpha_part_525_18
    · exact alpha_part_525_19
    · exact alpha_part_525_20
    · exact alpha_part_525_21
    · exact alpha_part_525_22
    · exact alpha_part_525_23
    · exact alpha_part_525_24
    · exact alpha_part_525_25
    · exact alpha_part_525_26
    · exact alpha_part_525_27
    · exact alpha_part_525_28
    · exact alpha_part_525_29
    · exact alpha_part_525_30
    · exact alpha_part_525_31
    · exact alpha_part_525_32
    · exact alpha_part_525_33
    · exact alpha_part_525_34
    · exact alpha_part_525_35
    · exact alpha_part_525_36
    · exact alpha_part_525_37
    · exact alpha_part_525_38
    · exact alpha_part_525_39
    · exact alpha_part_525_40
    · exact alpha_part_525_41
    · exact alpha_part_525_42
    · exact alpha_part_525_43
    · exact alpha_part_525_44
    · exact alpha_part_525_45
    · exact alpha_part_525_46
    · exact alpha_part_525_47
    · exact alpha_part_525_48
    · exact alpha_part_525_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
