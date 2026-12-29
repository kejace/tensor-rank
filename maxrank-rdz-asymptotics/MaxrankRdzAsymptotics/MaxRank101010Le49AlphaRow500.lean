module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized500 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175800321981559940659137293 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_500 (col : Nat) : specialized500 col = jrNat 500 col := by
  rfl

def alphaSpecial500 (b : Nat) : Nat :=
  sumNat (fun j => (specialized500 (20*b+j) - if 500 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_500 (b : Nat) : alphaPart 500 b = alphaSpecial500 b := by
  unfold alphaPart alphaSpecial500
  simp only [specialized_correct_500]

theorem alpha_part_500_0 : alphaPart 500 0 = 5018070688486776588424594 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_1 : alphaPart 500 1 = 6505093170860517940263290 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_2 : alphaPart 500 2 = 5965370124767972550287237 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_3 : alphaPart 500 3 = 9718814887387826835047200 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_4 : alphaPart 500 4 = 5963882680157407925753941 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_5 : alphaPart 500 5 = 6619567209558949912678367 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_6 : alphaPart 500 6 = 7368055205869146388634017 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_7 : alphaPart 500 7 = 5456422396269900451165001 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_8 : alphaPart 500 8 = 6246806567950879335063790 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_9 : alphaPart 500 9 = 5959521759752363793521614 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_10 : alphaPart 500 10 = 6380429672566833140270613 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_11 : alphaPart 500 11 = 6930593526493939289712786 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_12 : alphaPart 500 12 = 6219152794566976071344363 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_13 : alphaPart 500 13 = 5282525929632824952878756 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_14 : alphaPart 500 14 = 5452766591070007145652227 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_15 : alphaPart 500 15 = 4112925618959893347628383 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_16 : alphaPart 500 16 = 5689343929149524395026580 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_17 : alphaPart 500 17 = 4940304941249834005036861 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_18 : alphaPart 500 18 = 6370936174229741065319544 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_19 : alphaPart 500 19 = 6054403654952945049562324 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_20 : alphaPart 500 20 = 6167011616181850899747707 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_21 : alphaPart 500 21 = 6778051952931477690960778 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_22 : alphaPart 500 22 = 7286426759684758750253976 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_23 : alphaPart 500 23 = 5531681426056687501632540 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_24 : alphaPart 500 24 = 7807345368430103069712335 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_25 : alphaPart 500 25 = 4296453023242588440812424 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_26 : alphaPart 500 26 = 5791230540034452421946902 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_27 : alphaPart 500 27 = 6049764285266311092657314 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_28 : alphaPart 500 28 = 6869071460312109079127976 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_29 : alphaPart 500 29 = 4949304148307263121806161 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_30 : alphaPart 500 30 = 6699749431604477165392285 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_31 : alphaPart 500 31 = 4660753514106821971259504 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_32 : alphaPart 500 32 = 6942910566507221130967713 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_33 : alphaPart 500 33 = 7026995804469522720211898 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_34 : alphaPart 500 34 = 7304521711362591189909633 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_35 : alphaPart 500 35 = 5806690586249244128930662 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_36 : alphaPart 500 36 = 6182310828432739129888608 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_37 : alphaPart 500 37 = 5305146317841539277252709 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_38 : alphaPart 500 38 = 5687131868136570844663069 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_39 : alphaPart 500 39 = 6674418658611639959698148 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_40 : alphaPart 500 40 = 7264676438284319229995679 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_41 : alphaPart 500 41 = 4969292634003510839342961 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_42 : alphaPart 500 42 = 5586871636102585840566787 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_43 : alphaPart 500 43 = 3705488244409668797270074 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_44 : alphaPart 500 44 = 7068885699459972091551803 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_45 : alphaPart 500 45 = 6234764147985319189332325 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_46 : alphaPart 500 46 = 6136466119312913458623890 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_47 : alphaPart 500 47 = 7190671318830525596596294 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_48 : alphaPart 500 48 = 6285959104614159152232373 := by
  rw [alpha_special_eq_500]
  decide +kernel
theorem alpha_part_500_49 : alphaPart 500 49 = 4349294868228396998208583 := by
  rw [alpha_special_eq_500]
  decide +kernel

def alphaValues500 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5018070688486776588424594 else (if b < 2 then 6505093170860517940263290 else 5965370124767972550287237)) else (if b < 4 then 9718814887387826835047200 else (if b < 5 then 5963882680157407925753941 else 6619567209558949912678367))) else (if b < 9 then (if b < 7 then 7368055205869146388634017 else (if b < 8 then 5456422396269900451165001 else 6246806567950879335063790)) else (if b < 10 then 5959521759752363793521614 else (if b < 11 then 6380429672566833140270613 else 6930593526493939289712786)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6219152794566976071344363 else (if b < 14 then 5282525929632824952878756 else 5452766591070007145652227)) else (if b < 16 then 4112925618959893347628383 else (if b < 17 then 5689343929149524395026580 else 4940304941249834005036861))) else (if b < 21 then (if b < 19 then 6370936174229741065319544 else (if b < 20 then 6054403654952945049562324 else 6167011616181850899747707)) else (if b < 23 then (if b < 22 then 6778051952931477690960778 else 7286426759684758750253976) else (if b < 24 then 5531681426056687501632540 else 7807345368430103069712335))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4296453023242588440812424 else (if b < 27 then 5791230540034452421946902 else 6049764285266311092657314)) else (if b < 29 then 6869071460312109079127976 else (if b < 30 then 4949304148307263121806161 else 6699749431604477165392285))) else (if b < 34 then (if b < 32 then 4660753514106821971259504 else (if b < 33 then 6942910566507221130967713 else 7026995804469522720211898)) else (if b < 35 then 7304521711362591189909633 else (if b < 36 then 5806690586249244128930662 else 6182310828432739129888608)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5305146317841539277252709 else (if b < 39 then 5687131868136570844663069 else 6674418658611639959698148)) else (if b < 41 then 7264676438284319229995679 else (if b < 42 then 4969292634003510839342961 else 5586871636102585840566787))) else (if b < 46 then (if b < 44 then 3705488244409668797270074 else (if b < 45 then 7068885699459972091551803 else 6234764147985319189332325)) else (if b < 48 then (if b < 47 then 6136466119312913458623890 else 7190671318830525596596294) else (if b < 49 then 6285959104614159152232373 else 4349294868228396998208583))))))

theorem alpha_row_500 : alphaRow 500 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 500 380000000000000000000000000 alphaValues500
  · intro b
    fin_cases b
    · exact alpha_part_500_0
    · exact alpha_part_500_1
    · exact alpha_part_500_2
    · exact alpha_part_500_3
    · exact alpha_part_500_4
    · exact alpha_part_500_5
    · exact alpha_part_500_6
    · exact alpha_part_500_7
    · exact alpha_part_500_8
    · exact alpha_part_500_9
    · exact alpha_part_500_10
    · exact alpha_part_500_11
    · exact alpha_part_500_12
    · exact alpha_part_500_13
    · exact alpha_part_500_14
    · exact alpha_part_500_15
    · exact alpha_part_500_16
    · exact alpha_part_500_17
    · exact alpha_part_500_18
    · exact alpha_part_500_19
    · exact alpha_part_500_20
    · exact alpha_part_500_21
    · exact alpha_part_500_22
    · exact alpha_part_500_23
    · exact alpha_part_500_24
    · exact alpha_part_500_25
    · exact alpha_part_500_26
    · exact alpha_part_500_27
    · exact alpha_part_500_28
    · exact alpha_part_500_29
    · exact alpha_part_500_30
    · exact alpha_part_500_31
    · exact alpha_part_500_32
    · exact alpha_part_500_33
    · exact alpha_part_500_34
    · exact alpha_part_500_35
    · exact alpha_part_500_36
    · exact alpha_part_500_37
    · exact alpha_part_500_38
    · exact alpha_part_500_39
    · exact alpha_part_500_40
    · exact alpha_part_500_41
    · exact alpha_part_500_42
    · exact alpha_part_500_43
    · exact alpha_part_500_44
    · exact alpha_part_500_45
    · exact alpha_part_500_46
    · exact alpha_part_500_47
    · exact alpha_part_500_48
    · exact alpha_part_500_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
