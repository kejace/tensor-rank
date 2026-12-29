module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized760 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r496 col / rDen col % 65536) + 1360726754381906953851256 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r506 col / rDen col % 65536) + 1203488951545054131730838 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r516 col / rDen col % 65536) + 1290707852146275792390732 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r526 col / rDen col % 65536) + 1269529093654744879699668 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r536 col / rDen col % 65536) + 1120289475232525200861897 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r546 col / rDen col % 65536) + 1313943636608182621948336 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r556 col / rDen col % 65536) + 1310121024123921792970129 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r566 col / rDen col % 65536) + 1201320102529241488764356 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r576 col / rDen col % 65536) + 1043383985194509733859936 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r586 col / rDen col % 65536) + 1207826559504728925304702 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r596 col / rDen col % 65536) + 1220777697187205373207397 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r606 col / rDen col % 65536) + 1200619471407033968696044 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r616 col / rDen col % 65536) + 1207592025920917239933250 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r626 col / rDen col % 65536) + 1076517788396493062692614 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r636 col / rDen col % 65536) + 1272665925586642137378356 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r646 col / rDen col % 65536) + 1249596600144630440334160 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r656 col / rDen col % 65536) + 1151009759040597829815079 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r666 col / rDen col % 65536) + 1223779888236032378148184 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r676 col / rDen col % 65536) + 1281673908950362164777784 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r686 col / rDen col % 65536) + 1397232598019745207903928 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r696 col / rDen col % 65536) + 1208881190358845245375915 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r706 col / rDen col % 65536) + 1272268098184943447755256 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r716 col / rDen col % 65536) + 1280705899698793089352216 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r726 col / rDen col % 65536) + 990305825724379801048360 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r736 col / rDen col % 65536) + 1237358478707376847437333 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r746 col / rDen col % 65536) + 1216731800016565356661432 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r756 col / rDen col % 65536) + 1208562664402196787222128 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r766 col / rDen col % 65536) + 1204764737464959785507566 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r776 col / rDen col % 65536) + 1191399024331645937753461 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r786 col / rDen col % 65536) + 1217844069173209168660480 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r796 col / rDen col % 65536) + 1378212709928473161597856 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r806 col / rDen col % 65536) + 1353818006189456448314818 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r816 col / rDen col % 65536) + 1270019736671070140858922 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r826 col / rDen col % 65536) + 1272060766250366498910679 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r836 col / rDen col % 65536) + 1289251023920715021699360 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r846 col / rDen col % 65536) + 1214050929276993828089800 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r856 col / rDen col % 65536) + 1218953674097957877871606 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r866 col / rDen col % 65536) + 1172268824801073866590792 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r876 col / rDen col % 65536) + 1083756565672687463129288 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r886 col / rDen col % 65536) + 1149665768318363665168076 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r896 col / rDen col % 65536) + 1101743007834026931305248 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r906 col / rDen col % 65536) + 956321762112025619195943 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r916 col / rDen col % 65536) + 1175898775310479375633984 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r926 col / rDen col % 65536) + 1323518836047220754942805 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r936 col / rDen col % 65536) + 1097035970972787539219485 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r946 col / rDen col % 65536) + 1208674908067624870879184 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r956 col / rDen col % 65536) + 1201307814119676998906984 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r966 col / rDen col % 65536) + 1253320701524207663749283 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r976 col / rDen col % 65536) + 1400517006367896805267804 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178632903279882733521505109 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_760 (col : Nat) : specialized760 col = jrNat 760 col := by
  rfl

def alphaSpecial760 (b : Nat) : Nat :=
  sumNat (fun j => (specialized760 (20*b+j) - if 760 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_760 (b : Nat) : alphaPart 760 b = alphaSpecial760 b := by
  unfold alphaPart alphaSpecial760
  simp only [specialized_correct_760]

theorem alpha_part_760_0 : alphaPart 760 0 = 5348749337730312289489736 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_1 : alphaPart 760 1 = 6085086116287377828043052 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_2 : alphaPart 760 2 = 4158556658163961622349485 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_3 : alphaPart 760 3 = 5452489061890947161729399 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_4 : alphaPart 760 4 = 7687337552049402862752508 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_5 : alphaPart 760 5 = 6943562054910157213122403 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_6 : alphaPart 760 6 = 6832962480397080393079279 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_7 : alphaPart 760 7 = 8253297733387368927087305 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_8 : alphaPart 760 8 = 5430994117051324227375865 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_9 : alphaPart 760 9 = 6522274762903771112277955 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_10 : alphaPart 760 10 = 6282374763834609838352973 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_11 : alphaPart 760 11 = 5077366037764978262190115 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_12 : alphaPart 760 12 = 7047151425844196954166451 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_13 : alphaPart 760 13 = 6656970066032242270858054 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_14 : alphaPart 760 14 = 5780369979578832545154112 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_15 : alphaPart 760 15 = 4480300567444659852167137 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_16 : alphaPart 760 16 = 6401895971180900795505964 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_17 : alphaPart 760 17 = 6059740678874905479755645 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_18 : alphaPart 760 18 = 6751061551965737076244627 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_19 : alphaPart 760 19 = 6745903769139648799894675 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_20 : alphaPart 760 20 = 7771778483886069230434061 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_21 : alphaPart 760 21 = 6801275536159561040898541 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_22 : alphaPart 760 22 = 6225367988676239004141498 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_23 : alphaPart 760 23 = 6540216501933841026799108 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_24 : alphaPart 760 24 = 3924902834205852198331348 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_25 : alphaPart 760 25 = 5370600866102073879945888 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_26 : alphaPart 760 26 = 5781777354158851229834541 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_27 : alphaPart 760 27 = 4366481013690274421672926 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_28 : alphaPart 760 28 = 5235841536701994268963918 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_29 : alphaPart 760 29 = 4410519664568838295746051 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_30 : alphaPart 760 30 = 7042468349901907024528457 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_31 : alphaPart 760 31 = 7037685026983043437895061 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_32 : alphaPart 760 32 = 6859647061059189381865354 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_33 : alphaPart 760 33 = 6131461012530667880116768 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_34 : alphaPart 760 34 = 7800644149774587965101092 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_35 : alphaPart 760 35 = 6950987508091628875230804 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_36 : alphaPart 760 36 = 5567669694932105297999192 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_37 : alphaPart 760 37 = 6313688130043300112697472 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_38 : alphaPart 760 38 = 7087879073523786767651482 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_39 : alphaPart 760 39 = 5278596431512461789894838 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_40 : alphaPart 760 40 = 5365532967990012314255568 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_41 : alphaPart 760 41 = 6330242871281514375215956 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_42 : alphaPart 760 42 = 7127225633623274011626589 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_43 : alphaPart 760 43 = 6966172776647344289956266 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_44 : alphaPart 760 44 = 7461134689042146674937616 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_45 : alphaPart 760 45 = 6498679292958925959966557 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_46 : alphaPart 760 46 = 5754099996223634799917855 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_47 : alphaPart 760 47 = 5363039550430410408901418 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_48 : alphaPart 760 48 = 4824849457346587836387279 := by
  rw [alpha_special_eq_760]
  decide +kernel
theorem alpha_part_760_49 : alphaPart 760 49 = 4378378468481286499078516 := by
  rw [alpha_special_eq_760]
  decide +kernel

def alphaValues760 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5348749337730312289489736 else (if b < 2 then 6085086116287377828043052 else 4158556658163961622349485)) else (if b < 4 then 5452489061890947161729399 else (if b < 5 then 7687337552049402862752508 else 6943562054910157213122403))) else (if b < 9 then (if b < 7 then 6832962480397080393079279 else (if b < 8 then 8253297733387368927087305 else 5430994117051324227375865)) else (if b < 10 then 6522274762903771112277955 else (if b < 11 then 6282374763834609838352973 else 5077366037764978262190115)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7047151425844196954166451 else (if b < 14 then 6656970066032242270858054 else 5780369979578832545154112)) else (if b < 16 then 4480300567444659852167137 else (if b < 17 then 6401895971180900795505964 else 6059740678874905479755645))) else (if b < 21 then (if b < 19 then 6751061551965737076244627 else (if b < 20 then 6745903769139648799894675 else 7771778483886069230434061)) else (if b < 23 then (if b < 22 then 6801275536159561040898541 else 6225367988676239004141498) else (if b < 24 then 6540216501933841026799108 else 3924902834205852198331348))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5370600866102073879945888 else (if b < 27 then 5781777354158851229834541 else 4366481013690274421672926)) else (if b < 29 then 5235841536701994268963918 else (if b < 30 then 4410519664568838295746051 else 7042468349901907024528457))) else (if b < 34 then (if b < 32 then 7037685026983043437895061 else (if b < 33 then 6859647061059189381865354 else 6131461012530667880116768)) else (if b < 35 then 7800644149774587965101092 else (if b < 36 then 6950987508091628875230804 else 5567669694932105297999192)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6313688130043300112697472 else (if b < 39 then 7087879073523786767651482 else 5278596431512461789894838)) else (if b < 41 then 5365532967990012314255568 else (if b < 42 then 6330242871281514375215956 else 7127225633623274011626589))) else (if b < 46 then (if b < 44 then 6966172776647344289956266 else (if b < 45 then 7461134689042146674937616 else 6498679292958925959966557)) else (if b < 48 then (if b < 47 then 5754099996223634799917855 else 5363039550430410408901418) else (if b < 49 then 4824849457346587836387279 else 4378378468481286499078516))))))

theorem alpha_row_760 : alphaRow 760 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 760 380000000000000000000000000 alphaValues760
  · intro b
    fin_cases b
    · exact alpha_part_760_0
    · exact alpha_part_760_1
    · exact alpha_part_760_2
    · exact alpha_part_760_3
    · exact alpha_part_760_4
    · exact alpha_part_760_5
    · exact alpha_part_760_6
    · exact alpha_part_760_7
    · exact alpha_part_760_8
    · exact alpha_part_760_9
    · exact alpha_part_760_10
    · exact alpha_part_760_11
    · exact alpha_part_760_12
    · exact alpha_part_760_13
    · exact alpha_part_760_14
    · exact alpha_part_760_15
    · exact alpha_part_760_16
    · exact alpha_part_760_17
    · exact alpha_part_760_18
    · exact alpha_part_760_19
    · exact alpha_part_760_20
    · exact alpha_part_760_21
    · exact alpha_part_760_22
    · exact alpha_part_760_23
    · exact alpha_part_760_24
    · exact alpha_part_760_25
    · exact alpha_part_760_26
    · exact alpha_part_760_27
    · exact alpha_part_760_28
    · exact alpha_part_760_29
    · exact alpha_part_760_30
    · exact alpha_part_760_31
    · exact alpha_part_760_32
    · exact alpha_part_760_33
    · exact alpha_part_760_34
    · exact alpha_part_760_35
    · exact alpha_part_760_36
    · exact alpha_part_760_37
    · exact alpha_part_760_38
    · exact alpha_part_760_39
    · exact alpha_part_760_40
    · exact alpha_part_760_41
    · exact alpha_part_760_42
    · exact alpha_part_760_43
    · exact alpha_part_760_44
    · exact alpha_part_760_45
    · exact alpha_part_760_46
    · exact alpha_part_760_47
    · exact alpha_part_760_48
    · exact alpha_part_760_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
