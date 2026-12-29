module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized763 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r7 col / rDen col % 65536) + 1239899181565738647299092 * (r496 col / rDen col % 65536) + 1360726754381906953851256 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r17 col / rDen col % 65536) + 1214352717945203452677370 * (r506 col / rDen col % 65536) + 1203488951545054131730838 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r27 col / rDen col % 65536) + 1416205622642598410591632 * (r516 col / rDen col % 65536) + 1290707852146275792390732 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r37 col / rDen col % 65536) + 1246310179031966950110092 * (r526 col / rDen col % 65536) + 1269529093654744879699668 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r47 col / rDen col % 65536) + 1192545577544885737846751 * (r536 col / rDen col % 65536) + 1120289475232525200861897 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r57 col / rDen col % 65536) + 1067592177028015939613611 * (r546 col / rDen col % 65536) + 1313943636608182621948336 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r67 col / rDen col % 65536) + 1094226466733624140007137 * (r556 col / rDen col % 65536) + 1310121024123921792970129 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r77 col / rDen col % 65536) + 1156837929829364239159686 * (r566 col / rDen col % 65536) + 1201320102529241488764356 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r87 col / rDen col % 65536) + 1222915608354069260824224 * (r576 col / rDen col % 65536) + 1043383985194509733859936 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r97 col / rDen col % 65536) + 1210767615301680078536740 * (r586 col / rDen col % 65536) + 1207826559504728925304702 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r107 col / rDen col % 65536) + 1216757054860460569765921 * (r596 col / rDen col % 65536) + 1220777697187205373207397 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r117 col / rDen col % 65536) + 1194248238987871960812954 * (r606 col / rDen col % 65536) + 1200619471407033968696044 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r127 col / rDen col % 65536) + 1207031280167614959628556 * (r616 col / rDen col % 65536) + 1207592025920917239933250 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r137 col / rDen col % 65536) + 1451627031711811714201362 * (r626 col / rDen col % 65536) + 1076517788396493062692614 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r147 col / rDen col % 65536) + 1344323648775142778436211 * (r636 col / rDen col % 65536) + 1272665925586642137378356 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r157 col / rDen col % 65536) + 1243627009582733250305060 * (r646 col / rDen col % 65536) + 1249596600144630440334160 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r167 col / rDen col % 65536) + 1200520305921638662315480 * (r656 col / rDen col % 65536) + 1151009759040597829815079 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r177 col / rDen col % 65536) + 1221508380515382146418344 * (r666 col / rDen col % 65536) + 1223779888236032378148184 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r187 col / rDen col % 65536) + 1226140226935392307563733 * (r676 col / rDen col % 65536) + 1281673908950362164777784 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r197 col / rDen col % 65536) + 1182668601671365725209164 * (r686 col / rDen col % 65536) + 1397232598019745207903928 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r207 col / rDen col % 65536) + 1199125606216603023035633 * (r696 col / rDen col % 65536) + 1208881190358845245375915 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r217 col / rDen col % 65536) + 1239568880212384936063752 * (r706 col / rDen col % 65536) + 1272268098184943447755256 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r227 col / rDen col % 65536) + 1169959581439649649136016 * (r716 col / rDen col % 65536) + 1280705899698793089352216 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r237 col / rDen col % 65536) + 1074207996103471705275454 * (r726 col / rDen col % 65536) + 990305825724379801048360 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r247 col / rDen col % 65536) + 1265503909633104578361789 * (r736 col / rDen col % 65536) + 1237358478707376847437333 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r257 col / rDen col % 65536) + 1112570122091681627338840 * (r746 col / rDen col % 65536) + 1216731800016565356661432 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r267 col / rDen col % 65536) + 1196947204413965356807631 * (r756 col / rDen col % 65536) + 1208562664402196787222128 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r277 col / rDen col % 65536) + 1180745469403604832226969 * (r766 col / rDen col % 65536) + 1204764737464959785507566 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r287 col / rDen col % 65536) + 1197728591815726155064642 * (r776 col / rDen col % 65536) + 1191399024331645937753461 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r297 col / rDen col % 65536) + 1140125432792782870285312 * (r786 col / rDen col % 65536) + 1217844069173209168660480 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r307 col / rDen col % 65536) + 1176606224130394635120896 * (r796 col / rDen col % 65536) + 1378212709928473161597856 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r317 col / rDen col % 65536) + 1018897721626660666959004 * (r806 col / rDen col % 65536) + 1353818006189456448314818 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r327 col / rDen col % 65536) + 1245526135238195670185395 * (r816 col / rDen col % 65536) + 1270019736671070140858922 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r337 col / rDen col % 65536) + 1236384610199012053366357 * (r826 col / rDen col % 65536) + 1272060766250366498910679 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r347 col / rDen col % 65536) + 1226017260987430623734080 * (r836 col / rDen col % 65536) + 1289251023920715021699360 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r357 col / rDen col % 65536) + 1168003747450277883459496 * (r846 col / rDen col % 65536) + 1214050929276993828089800 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r367 col / rDen col % 65536) + 1219031129517556799019546 * (r856 col / rDen col % 65536) + 1218953674097957877871606 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r377 col / rDen col % 65536) + 1231171709143703363611132 * (r866 col / rDen col % 65536) + 1172268824801073866590792 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r387 col / rDen col % 65536) + 1237403030682321223421504 * (r876 col / rDen col % 65536) + 1083756565672687463129288 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r397 col / rDen col % 65536) + 1194983309562961772777046 * (r886 col / rDen col % 65536) + 1149665768318363665168076 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r407 col / rDen col % 65536) + 1418837446152052989459904 * (r896 col / rDen col % 65536) + 1101743007834026931305248 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r417 col / rDen col % 65536) + 1071984773966326755027964 * (r906 col / rDen col % 65536) + 956321762112025619195943 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r427 col / rDen col % 65536) + 1200937575711826335699508 * (r916 col / rDen col % 65536) + 1175898775310479375633984 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r437 col / rDen col % 65536) + 1088668767250467169925355 * (r926 col / rDen col % 65536) + 1323518836047220754942805 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r447 col / rDen col % 65536) + 1182499210162704957609094 * (r936 col / rDen col % 65536) + 1097035970972787539219485 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r457 col / rDen col % 65536) + 1211181535476704010274364 * (r946 col / rDen col % 65536) + 1208674908067624870879184 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r467 col / rDen col % 65536) + 1224542955388320755666094 * (r956 col / rDen col % 65536) + 1201307814119676998906984 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r477 col / rDen col % 65536) + 1317922338588086470822506 * (r966 col / rDen col % 65536) + 1253320701524207663749283 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r487 col / rDen col % 65536) + 1028956342693540748202148 * (r976 col / rDen col % 65536) + 1400517006367896805267804 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177890893285923058793293057 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_763 (col : Nat) : specialized763 col = jrNat 763 col := by
  rfl

def alphaSpecial763 (b : Nat) : Nat :=
  sumNat (fun j => (specialized763 (20*b+j) - if 763 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_763 (b : Nat) : alphaPart 763 b = alphaSpecial763 b := by
  unfold alphaPart alphaSpecial763
  simp only [specialized_correct_763]

theorem alpha_part_763_0 : alphaPart 763 0 = 4796554402672926095615717 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_1 : alphaPart 763 1 = 5419754185806792709139217 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_2 : alphaPart 763 2 = 3434410566054158222271357 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_3 : alphaPart 763 3 = 6766436104627400399488878 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_4 : alphaPart 763 4 = 4582260854578877563377292 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_5 : alphaPart 763 5 = 5625283886403137193095308 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_6 : alphaPart 763 6 = 4375297482061990377318195 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_7 : alphaPart 763 7 = 5384799375709632680327294 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_8 : alphaPart 763 8 = 3897495302364255577779394 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_9 : alphaPart 763 9 = 3914793749502779610377857 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_10 : alphaPart 763 10 = 4997320356416043792228941 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_11 : alphaPart 763 11 = 5074718139517544369132870 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_12 : alphaPart 763 12 = 5777027798024941560007281 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_13 : alphaPart 763 13 = 4557679359612744801529730 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_14 : alphaPart 763 14 = 6266451441124283695891711 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_15 : alphaPart 763 15 = 4970911333236380503135619 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_16 : alphaPart 763 16 = 4653237496610887850230182 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_17 : alphaPart 763 17 = 5171854945823642598476444 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_18 : alphaPart 763 18 = 5641231480422145392035202 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_19 : alphaPart 763 19 = 5885070874180598873459676 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_20 : alphaPart 763 20 = 4933163409344536484892533 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_21 : alphaPart 763 21 = 6422505923736539635466849 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_22 : alphaPart 763 22 = 5077599405587986993173656 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_23 : alphaPart 763 23 = 5383900627614207958412968 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_24 : alphaPart 763 24 = 4732134525516035332822317 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_25 : alphaPart 763 25 = 6051214860232825974710554 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_26 : alphaPart 763 26 = 7239121185711695016221410 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_27 : alphaPart 763 27 = 5331260750824549135845524 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_28 : alphaPart 763 28 = 6115309716052671484455076 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_29 : alphaPart 763 29 = 5961214042835457358884427 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_30 : alphaPart 763 30 = 7146787740105910194222278 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_31 : alphaPart 763 31 = 4274768220287015766022930 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_32 : alphaPart 763 32 = 5900236557161371519078517 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_33 : alphaPart 763 33 = 5974052787675612692544662 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_34 : alphaPart 763 34 = 4950622016298681397315692 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_35 : alphaPart 763 35 = 5314752205893399412923622 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_36 : alphaPart 763 36 = 5409399073376595869120911 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_37 : alphaPart 763 37 = 6933544102040094431737015 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_38 : alphaPart 763 38 = 5040994953597005432258512 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_39 : alphaPart 763 39 = 5371210053609795088557520 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_40 : alphaPart 763 40 = 4700667876663684220105228 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_41 : alphaPart 763 41 = 7363525801756202312827686 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_42 : alphaPart 763 42 = 6677516759097057233734431 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_43 : alphaPart 763 43 = 4660012700130113890996604 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_44 : alphaPart 763 44 = 4034791501404983813978553 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_45 : alphaPart 763 45 = 5502333645272187895542637 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_46 : alphaPart 763 46 = 6286232908618000642913587 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_47 : alphaPart 763 47 = 4327144985917638168631387 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_48 : alphaPart 763 48 = 4337577761172529172119248 := by
  rw [alpha_special_eq_763]
  decide +kernel
theorem alpha_part_763_49 : alphaPart 763 49 = 5138990817238221560321842 := by
  rw [alpha_special_eq_763]
  decide +kernel

def alphaValues763 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4796554402672926095615717 else (if b < 2 then 5419754185806792709139217 else 3434410566054158222271357)) else (if b < 4 then 6766436104627400399488878 else (if b < 5 then 4582260854578877563377292 else 5625283886403137193095308))) else (if b < 9 then (if b < 7 then 4375297482061990377318195 else (if b < 8 then 5384799375709632680327294 else 3897495302364255577779394)) else (if b < 10 then 3914793749502779610377857 else (if b < 11 then 4997320356416043792228941 else 5074718139517544369132870)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5777027798024941560007281 else (if b < 14 then 4557679359612744801529730 else 6266451441124283695891711)) else (if b < 16 then 4970911333236380503135619 else (if b < 17 then 4653237496610887850230182 else 5171854945823642598476444))) else (if b < 21 then (if b < 19 then 5641231480422145392035202 else (if b < 20 then 5885070874180598873459676 else 4933163409344536484892533)) else (if b < 23 then (if b < 22 then 6422505923736539635466849 else 5077599405587986993173656) else (if b < 24 then 5383900627614207958412968 else 4732134525516035332822317))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6051214860232825974710554 else (if b < 27 then 7239121185711695016221410 else 5331260750824549135845524)) else (if b < 29 then 6115309716052671484455076 else (if b < 30 then 5961214042835457358884427 else 7146787740105910194222278))) else (if b < 34 then (if b < 32 then 4274768220287015766022930 else (if b < 33 then 5900236557161371519078517 else 5974052787675612692544662)) else (if b < 35 then 4950622016298681397315692 else (if b < 36 then 5314752205893399412923622 else 5409399073376595869120911)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6933544102040094431737015 else (if b < 39 then 5040994953597005432258512 else 5371210053609795088557520)) else (if b < 41 then 4700667876663684220105228 else (if b < 42 then 7363525801756202312827686 else 6677516759097057233734431))) else (if b < 46 then (if b < 44 then 4660012700130113890996604 else (if b < 45 then 4034791501404983813978553 else 5502333645272187895542637)) else (if b < 48 then (if b < 47 then 6286232908618000642913587 else 4327144985917638168631387) else (if b < 49 then 4337577761172529172119248 else 5138990817238221560321842))))))

theorem alpha_row_763 : alphaRow 763 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 763 380000000000000000000000000 alphaValues763
  · intro b
    fin_cases b
    · exact alpha_part_763_0
    · exact alpha_part_763_1
    · exact alpha_part_763_2
    · exact alpha_part_763_3
    · exact alpha_part_763_4
    · exact alpha_part_763_5
    · exact alpha_part_763_6
    · exact alpha_part_763_7
    · exact alpha_part_763_8
    · exact alpha_part_763_9
    · exact alpha_part_763_10
    · exact alpha_part_763_11
    · exact alpha_part_763_12
    · exact alpha_part_763_13
    · exact alpha_part_763_14
    · exact alpha_part_763_15
    · exact alpha_part_763_16
    · exact alpha_part_763_17
    · exact alpha_part_763_18
    · exact alpha_part_763_19
    · exact alpha_part_763_20
    · exact alpha_part_763_21
    · exact alpha_part_763_22
    · exact alpha_part_763_23
    · exact alpha_part_763_24
    · exact alpha_part_763_25
    · exact alpha_part_763_26
    · exact alpha_part_763_27
    · exact alpha_part_763_28
    · exact alpha_part_763_29
    · exact alpha_part_763_30
    · exact alpha_part_763_31
    · exact alpha_part_763_32
    · exact alpha_part_763_33
    · exact alpha_part_763_34
    · exact alpha_part_763_35
    · exact alpha_part_763_36
    · exact alpha_part_763_37
    · exact alpha_part_763_38
    · exact alpha_part_763_39
    · exact alpha_part_763_40
    · exact alpha_part_763_41
    · exact alpha_part_763_42
    · exact alpha_part_763_43
    · exact alpha_part_763_44
    · exact alpha_part_763_45
    · exact alpha_part_763_46
    · exact alpha_part_763_47
    · exact alpha_part_763_48
    · exact alpha_part_763_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
