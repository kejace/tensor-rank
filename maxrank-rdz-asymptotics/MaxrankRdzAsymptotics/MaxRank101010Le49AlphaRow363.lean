module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized363 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178269134747295594682854979 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_363 (col : Nat) : specialized363 col = jrNat 363 col := by
  rfl

def alphaSpecial363 (b : Nat) : Nat :=
  sumNat (fun j => (specialized363 (20*b+j) - if 363 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_363 (b : Nat) : alphaPart 363 b = alphaSpecial363 b := by
  unfold alphaPart alphaSpecial363
  simp only [specialized_correct_363]

theorem alpha_part_363_0 : alphaPart 363 0 = 6364976614614102999760950 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_1 : alphaPart 363 1 = 5647942366259537608270036 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_2 : alphaPart 363 2 = 7384913575020050130386780 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_3 : alphaPart 363 3 = 4959715015597425988290067 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_4 : alphaPart 363 4 = 3912414192019376171831715 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_5 : alphaPart 363 5 = 5941583985042743151388354 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_6 : alphaPart 363 6 = 5452208174787059098755841 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_7 : alphaPart 363 7 = 4389086691177327877279849 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_8 : alphaPart 363 8 = 6701838839520188946188140 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_9 : alphaPart 363 9 = 5076775943796637159939092 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_10 : alphaPart 363 10 = 4496524062013668919788771 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_11 : alphaPart 363 11 = 4921337367556888783784456 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_12 : alphaPart 363 12 = 4695245932685199242586128 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_13 : alphaPart 363 13 = 5610445027915720885283903 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_14 : alphaPart 363 14 = 4746048904096387138951996 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_15 : alphaPart 363 15 = 6389730348760996073197712 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_16 : alphaPart 363 16 = 5480944435834643884580090 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_17 : alphaPart 363 17 = 4074157193353207147407088 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_18 : alphaPart 363 18 = 4639635837460979874840019 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_19 : alphaPart 363 19 = 5965627122934521713551352 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_20 : alphaPart 363 20 = 5695385312880692963168807 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_21 : alphaPart 363 21 = 6751904023352805389242107 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_22 : alphaPart 363 22 = 6207526950010886149027524 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_23 : alphaPart 363 23 = 5960402081245053353852838 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_24 : alphaPart 363 24 = 4933931858831479580558648 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_25 : alphaPart 363 25 = 5616556997875296515891786 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_26 : alphaPart 363 26 = 5101147284219318255988229 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_27 : alphaPart 363 27 = 6394564707663661637656345 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_28 : alphaPart 363 28 = 6813598646425475878656418 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_29 : alphaPart 363 29 = 6575295922620902216141532 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_30 : alphaPart 363 30 = 4916782085204501434399898 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_31 : alphaPart 363 31 = 6049438219017224289591132 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_32 : alphaPart 363 32 = 5329084460751203016495117 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_33 : alphaPart 363 33 = 6115414012179564084876300 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_34 : alphaPart 363 34 = 6853734491110263678274571 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_35 : alphaPart 363 35 = 5733809816785682280555825 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_36 : alphaPart 363 36 = 6605268387682563776292339 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_37 : alphaPart 363 37 = 5860184300136975835444187 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_38 : alphaPart 363 38 = 6398575759437780788397227 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_39 : alphaPart 363 39 = 5291353799154941401370839 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_40 : alphaPart 363 40 = 6880181707439634771312642 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_41 : alphaPart 363 41 = 8428035390083182588083349 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_42 : alphaPart 363 42 = 6227370290110452665572763 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_43 : alphaPart 363 43 = 4622375551584850659288274 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_44 : alphaPart 363 44 = 7065451190750491966263427 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_45 : alphaPart 363 45 = 7374495976933297572921081 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_46 : alphaPart 363 46 = 6385384926576154434801505 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_47 : alphaPart 363 47 = 5366314737055712464746589 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_48 : alphaPart 363 48 = 5692389659853331673009365 := by
  rw [alpha_special_eq_363]
  decide +kernel
theorem alpha_part_363_49 : alphaPart 363 49 = 6665396575834115872453888 := by
  rw [alpha_special_eq_363]
  decide +kernel

def alphaValues363 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6364976614614102999760950 else (if b < 2 then 5647942366259537608270036 else 7384913575020050130386780)) else (if b < 4 then 4959715015597425988290067 else (if b < 5 then 3912414192019376171831715 else 5941583985042743151388354))) else (if b < 9 then (if b < 7 then 5452208174787059098755841 else (if b < 8 then 4389086691177327877279849 else 6701838839520188946188140)) else (if b < 10 then 5076775943796637159939092 else (if b < 11 then 4496524062013668919788771 else 4921337367556888783784456)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4695245932685199242586128 else (if b < 14 then 5610445027915720885283903 else 4746048904096387138951996)) else (if b < 16 then 6389730348760996073197712 else (if b < 17 then 5480944435834643884580090 else 4074157193353207147407088))) else (if b < 21 then (if b < 19 then 4639635837460979874840019 else (if b < 20 then 5965627122934521713551352 else 5695385312880692963168807)) else (if b < 23 then (if b < 22 then 6751904023352805389242107 else 6207526950010886149027524) else (if b < 24 then 5960402081245053353852838 else 4933931858831479580558648))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5616556997875296515891786 else (if b < 27 then 5101147284219318255988229 else 6394564707663661637656345)) else (if b < 29 then 6813598646425475878656418 else (if b < 30 then 6575295922620902216141532 else 4916782085204501434399898))) else (if b < 34 then (if b < 32 then 6049438219017224289591132 else (if b < 33 then 5329084460751203016495117 else 6115414012179564084876300)) else (if b < 35 then 6853734491110263678274571 else (if b < 36 then 5733809816785682280555825 else 6605268387682563776292339)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5860184300136975835444187 else (if b < 39 then 6398575759437780788397227 else 5291353799154941401370839)) else (if b < 41 then 6880181707439634771312642 else (if b < 42 then 8428035390083182588083349 else 6227370290110452665572763))) else (if b < 46 then (if b < 44 then 4622375551584850659288274 else (if b < 45 then 7065451190750491966263427 else 7374495976933297572921081)) else (if b < 48 then (if b < 47 then 6385384926576154434801505 else 5366314737055712464746589) else (if b < 49 then 5692389659853331673009365 else 6665396575834115872453888))))))

theorem alpha_row_363 : alphaRow 363 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 363 380000000000000000000000000 alphaValues363
  · intro b
    fin_cases b
    · exact alpha_part_363_0
    · exact alpha_part_363_1
    · exact alpha_part_363_2
    · exact alpha_part_363_3
    · exact alpha_part_363_4
    · exact alpha_part_363_5
    · exact alpha_part_363_6
    · exact alpha_part_363_7
    · exact alpha_part_363_8
    · exact alpha_part_363_9
    · exact alpha_part_363_10
    · exact alpha_part_363_11
    · exact alpha_part_363_12
    · exact alpha_part_363_13
    · exact alpha_part_363_14
    · exact alpha_part_363_15
    · exact alpha_part_363_16
    · exact alpha_part_363_17
    · exact alpha_part_363_18
    · exact alpha_part_363_19
    · exact alpha_part_363_20
    · exact alpha_part_363_21
    · exact alpha_part_363_22
    · exact alpha_part_363_23
    · exact alpha_part_363_24
    · exact alpha_part_363_25
    · exact alpha_part_363_26
    · exact alpha_part_363_27
    · exact alpha_part_363_28
    · exact alpha_part_363_29
    · exact alpha_part_363_30
    · exact alpha_part_363_31
    · exact alpha_part_363_32
    · exact alpha_part_363_33
    · exact alpha_part_363_34
    · exact alpha_part_363_35
    · exact alpha_part_363_36
    · exact alpha_part_363_37
    · exact alpha_part_363_38
    · exact alpha_part_363_39
    · exact alpha_part_363_40
    · exact alpha_part_363_41
    · exact alpha_part_363_42
    · exact alpha_part_363_43
    · exact alpha_part_363_44
    · exact alpha_part_363_45
    · exact alpha_part_363_46
    · exact alpha_part_363_47
    · exact alpha_part_363_48
    · exact alpha_part_363_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
