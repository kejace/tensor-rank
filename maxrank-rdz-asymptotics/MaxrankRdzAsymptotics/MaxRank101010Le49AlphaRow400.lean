module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized400 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r490 col / rDen col % 65536) + 1106518138238743437688251 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r500 col / rDen col % 65536) + 1358508683028714464889940 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r510 col / rDen col % 65536) + 1175493545940500314073464 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r520 col / rDen col % 65536) + 1171262872672648193968801 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r530 col / rDen col % 65536) + 1162847547125512981537807 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r540 col / rDen col % 65536) + 1159937547522291931651264 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r550 col / rDen col % 65536) + 1149707896048071633439660 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r560 col / rDen col % 65536) + 1206117884261158840993630 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r570 col / rDen col % 65536) + 1262602538058076566984844 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r580 col / rDen col % 65536) + 1175161513920879326702650 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r590 col / rDen col % 65536) + 1294303648181583209474936 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r600 col / rDen col % 65536) + 1190508053028738525250544 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r610 col / rDen col % 65536) + 1254410541913983545443475 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r620 col / rDen col % 65536) + 927399922872182418008227 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r630 col / rDen col % 65536) + 1141904025569551755131176 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r640 col / rDen col % 65536) + 1306582083504960731366384 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r650 col / rDen col % 65536) + 1217946687763711336520060 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r660 col / rDen col % 65536) + 1157199252889290868464736 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r670 col / rDen col % 65536) + 1222067923055241538277056 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r680 col / rDen col % 65536) + 1240504764863813039775376 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r690 col / rDen col % 65536) + 1206244444740205635693472 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r700 col / rDen col % 65536) + 1531095154799374828387824 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r710 col / rDen col % 65536) + 1202764944104916504645498 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r720 col / rDen col % 65536) + 1234812662413158026334725 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r730 col / rDen col % 65536) + 1192835247737675463453191 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r740 col / rDen col % 65536) + 1227962183050259423643538 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r750 col / rDen col % 65536) + 1163864327011083106123936 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r760 col / rDen col % 65536) + 1230494055066849698712339 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r770 col / rDen col % 65536) + 1315951825469592009026016 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r780 col / rDen col % 65536) + 1208631610591497209168624 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r790 col / rDen col % 65536) + 1255494485125275102746494 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r800 col / rDen col % 65536) + 1150799134814630199441960 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r810 col / rDen col % 65536) + 1197564318962309135610456 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r820 col / rDen col % 65536) + 1173890881641990646356736 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r830 col / rDen col % 65536) + 1220559610250454225175552 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r840 col / rDen col % 65536) + 1269951533160775117683684 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r850 col / rDen col % 65536) + 1143218000174329336851912 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r860 col / rDen col % 65536) + 1189960785445905843214285 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r870 col / rDen col % 65536) + 1529148213647508969662839 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r880 col / rDen col % 65536) + 1664787216979702294445440 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r890 col / rDen col % 65536) + 1263192664332817866363316 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r900 col / rDen col % 65536) + 1163203785137971015360204 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r910 col / rDen col % 65536) + 1334671199610736649313330 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r920 col / rDen col % 65536) + 1161609165166418532887081 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r930 col / rDen col % 65536) + 1158659371151564817167298 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r940 col / rDen col % 65536) + 1087829488282102166056658 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r950 col / rDen col % 65536) + 1192534240816561386638598 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r960 col / rDen col % 65536) + 1417938952353896134053472 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r970 col / rDen col % 65536) + 1343943978728588310145216 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176313976140368682353658154 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_400 (col : Nat) : specialized400 col = jrNat 400 col := by
  rfl

def alphaSpecial400 (b : Nat) : Nat :=
  sumNat (fun j => (specialized400 (20*b+j) - if 400 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_400 (b : Nat) : alphaPart 400 b = alphaSpecial400 b := by
  unfold alphaPart alphaSpecial400
  simp only [specialized_correct_400]

theorem alpha_part_400_0 : alphaPart 400 0 = 7533021972706339801065407 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_1 : alphaPart 400 1 = 5705150296891751889142891 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_2 : alphaPart 400 2 = 8239927241931248668928299 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_3 : alphaPart 400 3 = 6057246382414180861729604 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_4 : alphaPart 400 4 = 6437375891043623002405379 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_5 : alphaPart 400 5 = 10104386963093785218507163 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_6 : alphaPart 400 6 = 6482534918956395509306284 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_7 : alphaPart 400 7 = 6343053541120611516491535 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_8 : alphaPart 400 8 = 7070399060854616806174098 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_9 : alphaPart 400 9 = 6601640959557106763594456 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_10 : alphaPart 400 10 = 7348672633837576808955782 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_11 : alphaPart 400 11 = 9160947674440564759398175 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_12 : alphaPart 400 12 = 6241716525031486988578393 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_13 : alphaPart 400 13 = 6814603989307906745918846 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_14 : alphaPart 400 14 = 5606864818679195511170956 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_15 : alphaPart 400 15 = 7104429220647566548747903 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_16 : alphaPart 400 16 = 7568425457719598557407482 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_17 : alphaPart 400 17 = 5231119521673026536893940 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_18 : alphaPart 400 18 = 6751719082156215499892176 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_19 : alphaPart 400 19 = 8471801465472531433149148 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_20 : alphaPart 400 20 = 6692849996152869589784850 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_21 : alphaPart 400 21 = 7490125062884578401121888 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_22 : alphaPart 400 22 = 6445306273678121870596005 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_23 : alphaPart 400 23 = 10855699856186687724737717 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_24 : alphaPart 400 24 = 6771433414778954794683663 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_25 : alphaPart 400 25 = 5196854872412385138126372 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_26 : alphaPart 400 26 = 8679208023250119061859277 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_27 : alphaPart 400 27 = 6093760801640741097709727 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_28 : alphaPart 400 28 = 8190915147747801907789103 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_29 : alphaPart 400 29 = 7292575128066540368235253 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_30 : alphaPart 400 30 = 7556669999011486241328850 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_31 : alphaPart 400 31 = 5354713206852378298805372 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_32 : alphaPart 400 32 = 7143308750420046510630846 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_33 : alphaPart 400 33 = 6338813517183313568772224 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_34 : alphaPart 400 34 = 5691810147452726376154708 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_35 : alphaPart 400 35 = 6957321329952753060146730 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_36 : alphaPart 400 36 = 6816578637230663067049361 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_37 : alphaPart 400 37 = 7436351193878095882045514 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_38 : alphaPart 400 38 = 7003778443950289877070226 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_39 : alphaPart 400 39 = 7333410499151874236597964 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_40 : alphaPart 400 40 = 7680461692227531556041489 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_41 : alphaPart 400 41 = 9799129405153661720726908 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_42 : alphaPart 400 42 = 7904457508672278115608721 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_43 : alphaPart 400 43 = 6000633278522777145879665 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_44 : alphaPart 400 44 = 6154839779316246973921875 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_45 : alphaPart 400 45 = 9567172207701819007347738 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_46 : alphaPart 400 46 = 6700981366439250235531352 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_47 : alphaPart 400 47 = 7667056157399115725435428 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_48 : alphaPart 400 48 = 7266165362879209274812822 := by
  rw [alpha_special_eq_400]
  decide +kernel
theorem alpha_part_400_49 : alphaPart 400 49 = 8146686597863594791636131 := by
  rw [alpha_special_eq_400]
  decide +kernel

def alphaValues400 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7533021972706339801065407 else (if b < 2 then 5705150296891751889142891 else 8239927241931248668928299)) else (if b < 4 then 6057246382414180861729604 else (if b < 5 then 6437375891043623002405379 else 10104386963093785218507163))) else (if b < 9 then (if b < 7 then 6482534918956395509306284 else (if b < 8 then 6343053541120611516491535 else 7070399060854616806174098)) else (if b < 10 then 6601640959557106763594456 else (if b < 11 then 7348672633837576808955782 else 9160947674440564759398175)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6241716525031486988578393 else (if b < 14 then 6814603989307906745918846 else 5606864818679195511170956)) else (if b < 16 then 7104429220647566548747903 else (if b < 17 then 7568425457719598557407482 else 5231119521673026536893940))) else (if b < 21 then (if b < 19 then 6751719082156215499892176 else (if b < 20 then 8471801465472531433149148 else 6692849996152869589784850)) else (if b < 23 then (if b < 22 then 7490125062884578401121888 else 6445306273678121870596005) else (if b < 24 then 10855699856186687724737717 else 6771433414778954794683663))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5196854872412385138126372 else (if b < 27 then 8679208023250119061859277 else 6093760801640741097709727)) else (if b < 29 then 8190915147747801907789103 else (if b < 30 then 7292575128066540368235253 else 7556669999011486241328850))) else (if b < 34 then (if b < 32 then 5354713206852378298805372 else (if b < 33 then 7143308750420046510630846 else 6338813517183313568772224)) else (if b < 35 then 5691810147452726376154708 else (if b < 36 then 6957321329952753060146730 else 6816578637230663067049361)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7436351193878095882045514 else (if b < 39 then 7003778443950289877070226 else 7333410499151874236597964)) else (if b < 41 then 7680461692227531556041489 else (if b < 42 then 9799129405153661720726908 else 7904457508672278115608721))) else (if b < 46 then (if b < 44 then 6000633278522777145879665 else (if b < 45 then 6154839779316246973921875 else 9567172207701819007347738)) else (if b < 48 then (if b < 47 then 6700981366439250235531352 else 7667056157399115725435428) else (if b < 49 then 7266165362879209274812822 else 8146686597863594791636131))))))

theorem alpha_row_400 : alphaRow 400 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 400 380000000000000000000000000 alphaValues400
  · intro b
    fin_cases b
    · exact alpha_part_400_0
    · exact alpha_part_400_1
    · exact alpha_part_400_2
    · exact alpha_part_400_3
    · exact alpha_part_400_4
    · exact alpha_part_400_5
    · exact alpha_part_400_6
    · exact alpha_part_400_7
    · exact alpha_part_400_8
    · exact alpha_part_400_9
    · exact alpha_part_400_10
    · exact alpha_part_400_11
    · exact alpha_part_400_12
    · exact alpha_part_400_13
    · exact alpha_part_400_14
    · exact alpha_part_400_15
    · exact alpha_part_400_16
    · exact alpha_part_400_17
    · exact alpha_part_400_18
    · exact alpha_part_400_19
    · exact alpha_part_400_20
    · exact alpha_part_400_21
    · exact alpha_part_400_22
    · exact alpha_part_400_23
    · exact alpha_part_400_24
    · exact alpha_part_400_25
    · exact alpha_part_400_26
    · exact alpha_part_400_27
    · exact alpha_part_400_28
    · exact alpha_part_400_29
    · exact alpha_part_400_30
    · exact alpha_part_400_31
    · exact alpha_part_400_32
    · exact alpha_part_400_33
    · exact alpha_part_400_34
    · exact alpha_part_400_35
    · exact alpha_part_400_36
    · exact alpha_part_400_37
    · exact alpha_part_400_38
    · exact alpha_part_400_39
    · exact alpha_part_400_40
    · exact alpha_part_400_41
    · exact alpha_part_400_42
    · exact alpha_part_400_43
    · exact alpha_part_400_44
    · exact alpha_part_400_45
    · exact alpha_part_400_46
    · exact alpha_part_400_47
    · exact alpha_part_400_48
    · exact alpha_part_400_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
