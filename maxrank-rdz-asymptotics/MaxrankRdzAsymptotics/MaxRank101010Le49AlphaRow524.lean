module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized524 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224538641379619907146950 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r492 col / rDen col % 65536) + 1223499991272553886140690 * (r984 col / rDen col % 65536))) + (1537582445330622257180496 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r502 col / rDen col % 65536) + 1262693524814298085140456 * (r994 col / rDen col % 65536))) + (1273340017525943372323396 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r512 col / rDen col % 65536) + 1367725133194385587215436 * (r1004 col / rDen col % 65536))) + (1196990462121188264932516 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r522 col / rDen col % 65536) + 1218334810127533161249721 * (r1014 col / rDen col % 65536))) + (1232390783133150401113276 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r532 col / rDen col % 65536) + 1188510888278991233125876 * (r1024 col / rDen col % 65536))) + (1274883418196443490754559 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r542 col / rDen col % 65536) + 982629167217938968824316 * (r1034 col / rDen col % 65536))) + (1098174760440878200487475 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r552 col / rDen col % 65536) + 1125612698749910397639923 * (r1044 col / rDen col % 65536))) + (1163798910715551755858536 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r562 col / rDen col % 65536) + 1138685765316175659914176 * (r1054 col / rDen col % 65536))) + (1179626914065454614425584 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r572 col / rDen col % 65536) + 1190136936599342442083200 * (r1064 col / rDen col % 65536))) + (1222947615861664661805340 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r582 col / rDen col % 65536) + 1210765298536673490423721 * (r1074 col / rDen col % 65536))) + (1001655309707041116037576 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r592 col / rDen col % 65536) + 1133318979177102856962976 * (r1084 col / rDen col % 65536))) + (1210343823888846798365152 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r602 col / rDen col % 65536) + 1169980090005554587074352 * (r1094 col / rDen col % 65536))) + (1316000921909281951229332 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r612 col / rDen col % 65536) + 1173693417976506555355797 * (r1104 col / rDen col % 65536))) + (1217304610705215850758576 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r622 col / rDen col % 65536) + 1192766266044895406668776 * (r1114 col / rDen col % 65536))) + (1158724550361548239908376 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r632 col / rDen col % 65536) + 1129752157329570652408008 * (r1124 col / rDen col % 65536))) + (1074110338088565457422250 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r642 col / rDen col % 65536) + 962020596575108330872504 * (r1134 col / rDen col % 65536))) + (1249377542129722715302456 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r652 col / rDen col % 65536) + 1325804380353873022227864 * (r1144 col / rDen col % 65536))) + (1269129793315003182838034 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r662 col / rDen col % 65536) + 1230899252151674943587740 * (r1154 col / rDen col % 65536))) + (1323094163103400556103911 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r672 col / rDen col % 65536) + 1382730394978713020020743 * (r1164 col / rDen col % 65536))) + (1102209979774492675172164 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r682 col / rDen col % 65536) + 1223339259989947098497608 * (r1174 col / rDen col % 65536))) + (1234325700940835041562437 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r692 col / rDen col % 65536) + 1208248954096052250936850 * (r1184 col / rDen col % 65536))) + (1181160505156002162531826 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r702 col / rDen col % 65536) + 1096699097667692323047766 * (r1194 col / rDen col % 65536))) + (1019655983416126591080900 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r712 col / rDen col % 65536) + 1158108702039207535567122 * (r1204 col / rDen col % 65536))) + (1147128202921877865671478 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r722 col / rDen col % 65536) + 1324079391603259188002012 * (r1214 col / rDen col % 65536))) + (1272212800662591463117110 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r732 col / rDen col % 65536) + 1004946067975972264066956 * (r1224 col / rDen col % 65536))) + (1304855212302921558815161 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r742 col / rDen col % 65536) + 1385828611658193534585583 * (r1234 col / rDen col % 65536))) + (1214203733442703427846884 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r752 col / rDen col % 65536) + 1208898309244936819104988 * (r1244 col / rDen col % 65536))) + (817589940425079720533986 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r762 col / rDen col % 65536) + 1391150269798221871030270 * (r1254 col / rDen col % 65536))) + (852873490847381522379214 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r772 col / rDen col % 65536) + 1054167206302004214963274 * (r1264 col / rDen col % 65536))) + (1215499670482309264344706 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r782 col / rDen col % 65536) + 1213023324272393938321406 * (r1274 col / rDen col % 65536))) + (1117338148173872112149286 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r792 col / rDen col % 65536) + 1204366708236110227125949 * (r1284 col / rDen col % 65536))) + (1269333431781908891843869 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r802 col / rDen col % 65536) + 1008047928612093657910339 * (r1294 col / rDen col % 65536))) + (1356575230906096999893300 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r812 col / rDen col % 65536) + 1161444870503111813963219 * (r1304 col / rDen col % 65536))) + (1238601165567487489769464 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r822 col / rDen col % 65536) + 1194223109255600543676704 * (r1314 col / rDen col % 65536))) + (1209000904178160361631119 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r832 col / rDen col % 65536) + 1209591579082668882527642 * (r1324 col / rDen col % 65536))) + (1323382176283709077031218 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r842 col / rDen col % 65536) + 1117733301731227627969186 * (r1334 col / rDen col % 65536))) + (1302542216060559364397776 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r852 col / rDen col % 65536) + 1221238277740954246718304 * (r1344 col / rDen col % 65536))) + (1114225910426783950292992 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r862 col / rDen col % 65536) + 1116613700763489901010704 * (r1354 col / rDen col % 65536))) + (1214086064614802783710225 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r872 col / rDen col % 65536) + 1211311836152152875771454 * (r1364 col / rDen col % 65536))) + (1238226104197905877060264 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r882 col / rDen col % 65536) + 1188873831401170617057454 * (r1374 col / rDen col % 65536))) + (1156096353726476228642721 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r892 col / rDen col % 65536) + 1246698283716879202360041 * (r1384 col / rDen col % 65536))) + (1210001334605512356757922 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r902 col / rDen col % 65536) + 1252976718308230228219422 * (r1394 col / rDen col % 65536))) + (1174794141879727225507456 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r912 col / rDen col % 65536) + 1113865872772654458353536 * (r1404 col / rDen col % 65536))) + (1034107926576262627075476 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r922 col / rDen col % 65536) + 1464543681034887072949601 * (r1414 col / rDen col % 65536))) + (1222397691446762831620624 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r932 col / rDen col % 65536) + 1209036798067188817871680 * (r1424 col / rDen col % 65536))) + (1215165827958887278088704 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r942 col / rDen col % 65536) + 1209161772196824334112512 * (r1434 col / rDen col % 65536))) + (1206951305021978127755785 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r952 col / rDen col % 65536) + 1207288366671070306406545 * (r1444 col / rDen col % 65536))) + (1215604032775030982193503 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r962 col / rDen col % 65536) + 1203059398944507762319571 * (r1454 col / rDen col % 65536))) + (1244477011399720743267536 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r972 col / rDen col % 65536) + 1113730163696807334816216 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 176875671638491207079676363 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_524 (col : Nat) : specialized524 col = jrNat 524 col := by
  rfl

def alphaSpecial524 (b : Nat) : Nat :=
  sumNat (fun j => (specialized524 (20*b+j) - if 524 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_524 (b : Nat) : alphaPart 524 b = alphaSpecial524 b := by
  unfold alphaPart alphaSpecial524
  simp only [specialized_correct_524]

theorem alpha_part_524_0 : alphaPart 524 0 = 5476084488574245531022652 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_1 : alphaPart 524 1 = 5139835995384939074087631 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_2 : alphaPart 524 2 = 4641565758159216590415890 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_3 : alphaPart 524 3 = 7177867385452219476541454 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_4 : alphaPart 524 4 = 6321717362002626545523914 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_5 : alphaPart 524 5 = 6596674300869544677091154 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_6 : alphaPart 524 6 = 6263471446087996459287934 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_7 : alphaPart 524 7 = 4478122565206129403067702 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_8 : alphaPart 524 8 = 6358560341172587639131899 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_9 : alphaPart 524 9 = 6362544731651140106638154 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_10 : alphaPart 524 10 = 6053324722406803813189225 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_11 : alphaPart 524 11 = 5206463064126032391789344 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_12 : alphaPart 524 12 = 4880433608774912781650035 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_13 : alphaPart 524 13 = 6507156448492472000301846 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_14 : alphaPart 524 14 = 5970832950092623269970389 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_15 : alphaPart 524 15 = 4051368895455310297100976 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_16 : alphaPart 524 16 = 6376869252600972609623780 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_17 : alphaPart 524 17 = 4827709246549135629936929 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_18 : alphaPart 524 18 = 4968976742579931209354810 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_19 : alphaPart 524 19 = 4721566024614176177088022 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_20 : alphaPart 524 20 = 6161224689374038042856639 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_21 : alphaPart 524 21 = 5565157783967965623686465 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_22 : alphaPart 524 22 = 6338694745946730507573413 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_23 : alphaPart 524 23 = 5745965027205439585157943 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_24 : alphaPart 524 24 = 6401623385791770521029389 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_25 : alphaPart 524 25 = 6306583992697674304896329 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_26 : alphaPart 524 26 = 5564746263682028932970436 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_27 : alphaPart 524 27 = 7106450691271266079730323 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_28 : alphaPart 524 28 = 6883225596415149554843788 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_29 : alphaPart 524 29 = 6278857855153201327329241 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_30 : alphaPart 524 30 = 5217433999140829326405801 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_31 : alphaPart 524 31 = 5975663855791178301276749 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_32 : alphaPart 524 32 = 5294200929709512200764534 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_33 : alphaPart 524 33 = 6192131438712950152285287 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_34 : alphaPart 524 34 = 5998675058675709789119219 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_35 : alphaPart 524 35 = 5579529001651903279514170 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_36 : alphaPart 524 36 = 6095638580718510102127342 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_37 : alphaPart 524 37 = 5595246555172313295768698 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_38 : alphaPart 524 38 = 6242406124987710179321110 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_39 : alphaPart 524 39 = 5068200362097091273259468 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_40 : alphaPart 524 40 = 5634870541551910914818820 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_41 : alphaPart 524 41 = 6008696441357434400825635 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_42 : alphaPart 524 42 = 5385204380821744672669436 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_43 : alphaPart 524 43 = 7675410748759852068437329 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_44 : alphaPart 524 44 = 4720062464851424075498760 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_45 : alphaPart 524 45 = 6424323646720398546867033 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_46 : alphaPart 524 46 = 6458186485893816983128520 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_47 : alphaPart 524 47 = 4688913137020156620102983 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_48 : alphaPart 524 48 = 6999750543645457023543557 := by
  rw [alpha_special_eq_524]
  decide +kernel
theorem alpha_part_524_49 : alphaPart 524 49 = 6734500391112696359695858 := by
  rw [alpha_special_eq_524]
  decide +kernel

def alphaValues524 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5476084488574245531022652 else (if b < 2 then 5139835995384939074087631 else 4641565758159216590415890)) else (if b < 4 then 7177867385452219476541454 else (if b < 5 then 6321717362002626545523914 else 6596674300869544677091154))) else (if b < 9 then (if b < 7 then 6263471446087996459287934 else (if b < 8 then 4478122565206129403067702 else 6358560341172587639131899)) else (if b < 10 then 6362544731651140106638154 else (if b < 11 then 6053324722406803813189225 else 5206463064126032391789344)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4880433608774912781650035 else (if b < 14 then 6507156448492472000301846 else 5970832950092623269970389)) else (if b < 16 then 4051368895455310297100976 else (if b < 17 then 6376869252600972609623780 else 4827709246549135629936929))) else (if b < 21 then (if b < 19 then 4968976742579931209354810 else (if b < 20 then 4721566024614176177088022 else 6161224689374038042856639)) else (if b < 23 then (if b < 22 then 5565157783967965623686465 else 6338694745946730507573413) else (if b < 24 then 5745965027205439585157943 else 6401623385791770521029389))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6306583992697674304896329 else (if b < 27 then 5564746263682028932970436 else 7106450691271266079730323)) else (if b < 29 then 6883225596415149554843788 else (if b < 30 then 6278857855153201327329241 else 5217433999140829326405801))) else (if b < 34 then (if b < 32 then 5975663855791178301276749 else (if b < 33 then 5294200929709512200764534 else 6192131438712950152285287)) else (if b < 35 then 5998675058675709789119219 else (if b < 36 then 5579529001651903279514170 else 6095638580718510102127342)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5595246555172313295768698 else (if b < 39 then 6242406124987710179321110 else 5068200362097091273259468)) else (if b < 41 then 5634870541551910914818820 else (if b < 42 then 6008696441357434400825635 else 5385204380821744672669436))) else (if b < 46 then (if b < 44 then 7675410748759852068437329 else (if b < 45 then 4720062464851424075498760 else 6424323646720398546867033)) else (if b < 48 then (if b < 47 then 6458186485893816983128520 else 4688913137020156620102983) else (if b < 49 then 6999750543645457023543557 else 6734500391112696359695858))))))

theorem alpha_row_524 : alphaRow 524 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 524 380000000000000000000000000 alphaValues524
  · intro b
    fin_cases b
    · exact alpha_part_524_0
    · exact alpha_part_524_1
    · exact alpha_part_524_2
    · exact alpha_part_524_3
    · exact alpha_part_524_4
    · exact alpha_part_524_5
    · exact alpha_part_524_6
    · exact alpha_part_524_7
    · exact alpha_part_524_8
    · exact alpha_part_524_9
    · exact alpha_part_524_10
    · exact alpha_part_524_11
    · exact alpha_part_524_12
    · exact alpha_part_524_13
    · exact alpha_part_524_14
    · exact alpha_part_524_15
    · exact alpha_part_524_16
    · exact alpha_part_524_17
    · exact alpha_part_524_18
    · exact alpha_part_524_19
    · exact alpha_part_524_20
    · exact alpha_part_524_21
    · exact alpha_part_524_22
    · exact alpha_part_524_23
    · exact alpha_part_524_24
    · exact alpha_part_524_25
    · exact alpha_part_524_26
    · exact alpha_part_524_27
    · exact alpha_part_524_28
    · exact alpha_part_524_29
    · exact alpha_part_524_30
    · exact alpha_part_524_31
    · exact alpha_part_524_32
    · exact alpha_part_524_33
    · exact alpha_part_524_34
    · exact alpha_part_524_35
    · exact alpha_part_524_36
    · exact alpha_part_524_37
    · exact alpha_part_524_38
    · exact alpha_part_524_39
    · exact alpha_part_524_40
    · exact alpha_part_524_41
    · exact alpha_part_524_42
    · exact alpha_part_524_43
    · exact alpha_part_524_44
    · exact alpha_part_524_45
    · exact alpha_part_524_46
    · exact alpha_part_524_47
    · exact alpha_part_524_48
    · exact alpha_part_524_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
