module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized398 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177184829269930593138803798 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_398 (col : Nat) : specialized398 col = jrNat 398 col := by
  rfl

def alphaSpecial398 (b : Nat) : Nat :=
  sumNat (fun j => (specialized398 (20*b+j) - if 398 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_398 (b : Nat) : alphaPart 398 b = alphaSpecial398 b := by
  unfold alphaPart alphaSpecial398
  simp only [specialized_correct_398]

theorem alpha_part_398_0 : alphaPart 398 0 = 7113818681562057623353506 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_1 : alphaPart 398 1 = 5803162934460922372792585 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_2 : alphaPart 398 2 = 6879926600314335278227297 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_3 : alphaPart 398 3 = 6628918223438164079167771 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_4 : alphaPart 398 4 = 6795276847810754697598469 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_5 : alphaPart 398 5 = 7583623013289067808553118 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_6 : alphaPart 398 6 = 5063975540290572705686983 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_7 : alphaPart 398 7 = 4947022192527606867147565 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_8 : alphaPart 398 8 = 4188970032591308484126470 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_9 : alphaPart 398 9 = 5391469048944083363134692 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_10 : alphaPart 398 10 = 4557029811374154431381927 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_11 : alphaPart 398 11 = 8038596551422114018469953 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_12 : alphaPart 398 12 = 5104670816989153472869179 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_13 : alphaPart 398 13 = 4649301065513363777372444 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_14 : alphaPart 398 14 = 4884616397588068141341628 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_15 : alphaPart 398 15 = 6059775027164539707713157 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_16 : alphaPart 398 16 = 5243674261920473132828604 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_17 : alphaPart 398 17 = 5938696208249530983159301 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_18 : alphaPart 398 18 = 4187724673889101619312537 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_19 : alphaPart 398 19 = 5133778407224400611975231 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_20 : alphaPart 398 20 = 4842303679141446767880322 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_21 : alphaPart 398 21 = 7853346730965909885619713 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_22 : alphaPart 398 22 = 7436087108101955680986701 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_23 : alphaPart 398 23 = 5798060542573622626503152 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_24 : alphaPart 398 24 = 4624067607627047117522533 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_25 : alphaPart 398 25 = 4921851973055492433408317 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_26 : alphaPart 398 26 = 5079064056072513866802299 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_27 : alphaPart 398 27 = 7385935184613794170892213 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_28 : alphaPart 398 28 = 4700752637159702367282581 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_29 : alphaPart 398 29 = 8092390566161835739311190 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_30 : alphaPart 398 30 = 4388040626635744611536852 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_31 : alphaPart 398 31 = 4272231380792821394004155 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_32 : alphaPart 398 32 = 6797903629473821095270993 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_33 : alphaPart 398 33 = 9073503696031306835933711 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_34 : alphaPart 398 34 = 7749657073931947779192412 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_35 : alphaPart 398 35 = 5452745074362006514676589 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_36 : alphaPart 398 36 = 5762471119846800990097897 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_37 : alphaPart 398 37 = 5247799788223530009569162 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_38 : alphaPart 398 38 = 7067533820099630471317105 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_39 : alphaPart 398 39 = 6951327880214374726445921 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_40 : alphaPart 398 40 = 5952821929844400080955760 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_41 : alphaPart 398 41 = 6894166997111697961793993 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_42 : alphaPart 398 42 = 8237089022184183877329293 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_43 : alphaPart 398 43 = 7150190305223919885996037 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_44 : alphaPart 398 44 = 4494476768652545807529019 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_45 : alphaPart 398 45 = 6494833165373260818850424 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_46 : alphaPart 398 46 = 5182163271566596815296399 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_47 : alphaPart 398 47 = 6802078259654046425865296 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_48 : alphaPart 398 48 = 5628646195800815189931488 := by
  rw [alpha_special_eq_398]
  decide +kernel
theorem alpha_part_398_49 : alphaPart 398 49 = 7092043226635434032324656 := by
  rw [alpha_special_eq_398]
  decide +kernel

def alphaValues398 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7113818681562057623353506 else (if b < 2 then 5803162934460922372792585 else 6879926600314335278227297)) else (if b < 4 then 6628918223438164079167771 else (if b < 5 then 6795276847810754697598469 else 7583623013289067808553118))) else (if b < 9 then (if b < 7 then 5063975540290572705686983 else (if b < 8 then 4947022192527606867147565 else 4188970032591308484126470)) else (if b < 10 then 5391469048944083363134692 else (if b < 11 then 4557029811374154431381927 else 8038596551422114018469953)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5104670816989153472869179 else (if b < 14 then 4649301065513363777372444 else 4884616397588068141341628)) else (if b < 16 then 6059775027164539707713157 else (if b < 17 then 5243674261920473132828604 else 5938696208249530983159301))) else (if b < 21 then (if b < 19 then 4187724673889101619312537 else (if b < 20 then 5133778407224400611975231 else 4842303679141446767880322)) else (if b < 23 then (if b < 22 then 7853346730965909885619713 else 7436087108101955680986701) else (if b < 24 then 5798060542573622626503152 else 4624067607627047117522533))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4921851973055492433408317 else (if b < 27 then 5079064056072513866802299 else 7385935184613794170892213)) else (if b < 29 then 4700752637159702367282581 else (if b < 30 then 8092390566161835739311190 else 4388040626635744611536852))) else (if b < 34 then (if b < 32 then 4272231380792821394004155 else (if b < 33 then 6797903629473821095270993 else 9073503696031306835933711)) else (if b < 35 then 7749657073931947779192412 else (if b < 36 then 5452745074362006514676589 else 5762471119846800990097897)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5247799788223530009569162 else (if b < 39 then 7067533820099630471317105 else 6951327880214374726445921)) else (if b < 41 then 5952821929844400080955760 else (if b < 42 then 6894166997111697961793993 else 8237089022184183877329293))) else (if b < 46 then (if b < 44 then 7150190305223919885996037 else (if b < 45 then 4494476768652545807529019 else 6494833165373260818850424)) else (if b < 48 then (if b < 47 then 5182163271566596815296399 else 6802078259654046425865296) else (if b < 49 then 5628646195800815189931488 else 7092043226635434032324656))))))

theorem alpha_row_398 : alphaRow 398 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 398 380000000000000000000000000 alphaValues398
  · intro b
    fin_cases b
    · exact alpha_part_398_0
    · exact alpha_part_398_1
    · exact alpha_part_398_2
    · exact alpha_part_398_3
    · exact alpha_part_398_4
    · exact alpha_part_398_5
    · exact alpha_part_398_6
    · exact alpha_part_398_7
    · exact alpha_part_398_8
    · exact alpha_part_398_9
    · exact alpha_part_398_10
    · exact alpha_part_398_11
    · exact alpha_part_398_12
    · exact alpha_part_398_13
    · exact alpha_part_398_14
    · exact alpha_part_398_15
    · exact alpha_part_398_16
    · exact alpha_part_398_17
    · exact alpha_part_398_18
    · exact alpha_part_398_19
    · exact alpha_part_398_20
    · exact alpha_part_398_21
    · exact alpha_part_398_22
    · exact alpha_part_398_23
    · exact alpha_part_398_24
    · exact alpha_part_398_25
    · exact alpha_part_398_26
    · exact alpha_part_398_27
    · exact alpha_part_398_28
    · exact alpha_part_398_29
    · exact alpha_part_398_30
    · exact alpha_part_398_31
    · exact alpha_part_398_32
    · exact alpha_part_398_33
    · exact alpha_part_398_34
    · exact alpha_part_398_35
    · exact alpha_part_398_36
    · exact alpha_part_398_37
    · exact alpha_part_398_38
    · exact alpha_part_398_39
    · exact alpha_part_398_40
    · exact alpha_part_398_41
    · exact alpha_part_398_42
    · exact alpha_part_398_43
    · exact alpha_part_398_44
    · exact alpha_part_398_45
    · exact alpha_part_398_46
    · exact alpha_part_398_47
    · exact alpha_part_398_48
    · exact alpha_part_398_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
