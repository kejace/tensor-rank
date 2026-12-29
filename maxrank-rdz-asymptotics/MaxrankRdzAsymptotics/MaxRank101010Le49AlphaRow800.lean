module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized800 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176993800428332374101505099 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_800 (col : Nat) : specialized800 col = jrNat 800 col := by
  rfl

def alphaSpecial800 (b : Nat) : Nat :=
  sumNat (fun j => (specialized800 (20*b+j) - if 800 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_800 (b : Nat) : alphaPart 800 b = alphaSpecial800 b := by
  unfold alphaPart alphaSpecial800
  simp only [specialized_correct_800]

theorem alpha_part_800_0 : alphaPart 800 0 = 3802513061470802967601511 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_1 : alphaPart 800 1 = 7226250443977760334264318 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_2 : alphaPart 800 2 = 6757999782580056450682881 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_3 : alphaPart 800 3 = 5348158042805641266305677 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_4 : alphaPart 800 4 = 4823189059550017993466422 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_5 : alphaPart 800 5 = 4443504053679584446590814 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_6 : alphaPart 800 6 = 4853028571889769806458700 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_7 : alphaPart 800 7 = 6172151970920242974563488 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_8 : alphaPart 800 8 = 5128409086709743233854164 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_9 : alphaPart 800 9 = 5083079944102759685046250 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_10 : alphaPart 800 10 = 4893189351724670703554236 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_11 : alphaPart 800 11 = 4415944202324253642910290 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_12 : alphaPart 800 12 = 5084819051767933265274256 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_13 : alphaPart 800 13 = 4247942493726106490708104 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_14 : alphaPart 800 14 = 6624384270278738184938975 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_15 : alphaPart 800 15 = 5384258215416095644858969 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_16 : alphaPart 800 16 = 4624013929303227885240084 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_17 : alphaPart 800 17 = 5542138249936741296107591 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_18 : alphaPart 800 18 = 7002007292373276336403231 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_19 : alphaPart 800 19 = 4740251552477096091700353 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_20 : alphaPart 800 20 = 5153212091272998934365185 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_21 : alphaPart 800 21 = 5778485471938533298735018 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_22 : alphaPart 800 22 = 5096931759260543279030091 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_23 : alphaPart 800 23 = 5365152799122217744070507 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_24 : alphaPart 800 24 = 5861183367643217490485892 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_25 : alphaPart 800 25 = 6608018678255541453644914 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_26 : alphaPart 800 26 = 4545115026507439081950025 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_27 : alphaPart 800 27 = 6142079771903713245404892 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_28 : alphaPart 800 28 = 5185055379818261058795052 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_29 : alphaPart 800 29 = 4438442117140615077878595 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_30 : alphaPart 800 30 = 5300348493734014271696542 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_31 : alphaPart 800 31 = 5543542843271677271271381 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_32 : alphaPart 800 32 = 5615646650456151063726289 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_33 : alphaPart 800 33 = 6006987750101479920239041 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_34 : alphaPart 800 34 = 5061869287004691538479118 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_35 : alphaPart 800 35 = 4552118024406625710045879 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_36 : alphaPart 800 36 = 5541774824221976271113993 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_37 : alphaPart 800 37 = 4350350205952974713057344 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_38 : alphaPart 800 38 = 6562511207415419004696875 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_39 : alphaPart 800 39 = 5965182019292562453397576 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_40 : alphaPart 800 40 = 5375071640086371375541247 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_41 : alphaPart 800 41 = 5276615942498421734687472 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_42 : alphaPart 800 42 = 6339841059731570472794769 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_43 : alphaPart 800 43 = 4620665339611758389862478 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_44 : alphaPart 800 44 = 6222340313090256613825898 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_45 : alphaPart 800 45 = 4290575355212413989020957 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_46 : alphaPart 800 46 = 3668270404107643731590653 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_47 : alphaPart 800 47 = 4449838566755719022147197 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_48 : alphaPart 800 48 = 6397357299289055722532285 := by
  rw [alpha_special_eq_800]
  decide +kernel
theorem alpha_part_800_49 : alphaPart 800 49 = 3788559327657513364586893 := by
  rw [alpha_special_eq_800]
  decide +kernel

def alphaValues800 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3802513061470802967601511 else (if b < 2 then 7226250443977760334264318 else 6757999782580056450682881)) else (if b < 4 then 5348158042805641266305677 else (if b < 5 then 4823189059550017993466422 else 4443504053679584446590814))) else (if b < 9 then (if b < 7 then 4853028571889769806458700 else (if b < 8 then 6172151970920242974563488 else 5128409086709743233854164)) else (if b < 10 then 5083079944102759685046250 else (if b < 11 then 4893189351724670703554236 else 4415944202324253642910290)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5084819051767933265274256 else (if b < 14 then 4247942493726106490708104 else 6624384270278738184938975)) else (if b < 16 then 5384258215416095644858969 else (if b < 17 then 4624013929303227885240084 else 5542138249936741296107591))) else (if b < 21 then (if b < 19 then 7002007292373276336403231 else (if b < 20 then 4740251552477096091700353 else 5153212091272998934365185)) else (if b < 23 then (if b < 22 then 5778485471938533298735018 else 5096931759260543279030091) else (if b < 24 then 5365152799122217744070507 else 5861183367643217490485892))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6608018678255541453644914 else (if b < 27 then 4545115026507439081950025 else 6142079771903713245404892)) else (if b < 29 then 5185055379818261058795052 else (if b < 30 then 4438442117140615077878595 else 5300348493734014271696542))) else (if b < 34 then (if b < 32 then 5543542843271677271271381 else (if b < 33 then 5615646650456151063726289 else 6006987750101479920239041)) else (if b < 35 then 5061869287004691538479118 else (if b < 36 then 4552118024406625710045879 else 5541774824221976271113993)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4350350205952974713057344 else (if b < 39 then 6562511207415419004696875 else 5965182019292562453397576)) else (if b < 41 then 5375071640086371375541247 else (if b < 42 then 5276615942498421734687472 else 6339841059731570472794769))) else (if b < 46 then (if b < 44 then 4620665339611758389862478 else (if b < 45 then 6222340313090256613825898 else 4290575355212413989020957)) else (if b < 48 then (if b < 47 then 3668270404107643731590653 else 4449838566755719022147197) else (if b < 49 then 6397357299289055722532285 else 3788559327657513364586893))))))

theorem alpha_row_800 : alphaRow 800 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 800 380000000000000000000000000 alphaValues800
  · intro b
    fin_cases b
    · exact alpha_part_800_0
    · exact alpha_part_800_1
    · exact alpha_part_800_2
    · exact alpha_part_800_3
    · exact alpha_part_800_4
    · exact alpha_part_800_5
    · exact alpha_part_800_6
    · exact alpha_part_800_7
    · exact alpha_part_800_8
    · exact alpha_part_800_9
    · exact alpha_part_800_10
    · exact alpha_part_800_11
    · exact alpha_part_800_12
    · exact alpha_part_800_13
    · exact alpha_part_800_14
    · exact alpha_part_800_15
    · exact alpha_part_800_16
    · exact alpha_part_800_17
    · exact alpha_part_800_18
    · exact alpha_part_800_19
    · exact alpha_part_800_20
    · exact alpha_part_800_21
    · exact alpha_part_800_22
    · exact alpha_part_800_23
    · exact alpha_part_800_24
    · exact alpha_part_800_25
    · exact alpha_part_800_26
    · exact alpha_part_800_27
    · exact alpha_part_800_28
    · exact alpha_part_800_29
    · exact alpha_part_800_30
    · exact alpha_part_800_31
    · exact alpha_part_800_32
    · exact alpha_part_800_33
    · exact alpha_part_800_34
    · exact alpha_part_800_35
    · exact alpha_part_800_36
    · exact alpha_part_800_37
    · exact alpha_part_800_38
    · exact alpha_part_800_39
    · exact alpha_part_800_40
    · exact alpha_part_800_41
    · exact alpha_part_800_42
    · exact alpha_part_800_43
    · exact alpha_part_800_44
    · exact alpha_part_800_45
    · exact alpha_part_800_46
    · exact alpha_part_800_47
    · exact alpha_part_800_48
    · exact alpha_part_800_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
