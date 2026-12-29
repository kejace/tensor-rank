module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized863 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176570760912311866240134449 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_863 (col : Nat) : specialized863 col = jrNat 863 col := by
  rfl

def alphaSpecial863 (b : Nat) : Nat :=
  sumNat (fun j => (specialized863 (20*b+j) - if 863 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_863 (b : Nat) : alphaPart 863 b = alphaSpecial863 b := by
  unfold alphaPart alphaSpecial863
  simp only [specialized_correct_863]

theorem alpha_part_863_0 : alphaPart 863 0 = 5231757716694266484553459 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_1 : alphaPart 863 1 = 5182017244514911007497539 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_2 : alphaPart 863 2 = 7088617822243151792009293 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_3 : alphaPart 863 3 = 6712660959596596227022821 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_4 : alphaPart 863 4 = 4873594526937340138062826 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_5 : alphaPart 863 5 = 6641842067539863129797349 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_6 : alphaPart 863 6 = 5854016378341617092636656 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_7 : alphaPart 863 7 = 4567169295673526847188782 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_8 : alphaPart 863 8 = 7002833984123012590329744 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_9 : alphaPart 863 9 = 5399102838632874663189601 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_10 : alphaPart 863 10 = 5406668858660521372706926 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_11 : alphaPart 863 11 = 6490471698588627423953997 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_12 : alphaPart 863 12 = 6055151697491229908733155 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_13 : alphaPart 863 13 = 7237203453733494985162855 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_14 : alphaPart 863 14 = 7572748499060821452399596 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_15 : alphaPart 863 15 = 6953274348697237167190116 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_16 : alphaPart 863 16 = 6709559019710295739838224 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_17 : alphaPart 863 17 = 6210173267457430496694961 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_18 : alphaPart 863 18 = 5676323090866193661051676 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_19 : alphaPart 863 19 = 6679011643347106194700907 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_20 : alphaPart 863 20 = 6404313940747132679851786 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_21 : alphaPart 863 21 = 5964619840973869356924685 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_22 : alphaPart 863 22 = 5049653414032104775415922 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_23 : alphaPart 863 23 = 4901211857704969043073377 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_24 : alphaPart 863 24 = 5144948232061729765027526 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_25 : alphaPart 863 25 = 3798973668794582515295750 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_26 : alphaPart 863 26 = 4537518224043807075404469 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_27 : alphaPart 863 27 = 5344681214050806244035374 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_28 : alphaPart 863 28 = 5212226634618477132420578 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_29 : alphaPart 863 29 = 7068843315713158437089562 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_30 : alphaPart 863 30 = 5773248763305529781842984 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_31 : alphaPart 863 31 = 5483194442520853265200267 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_32 : alphaPart 863 32 = 6810692522610906508820750 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_33 : alphaPart 863 33 = 4878850795280274136571219 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_34 : alphaPart 863 34 = 4620937605662801780122171 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_35 : alphaPart 863 35 = 5247648176233356348998503 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_36 : alphaPart 863 36 = 5528320532617978266755195 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_37 : alphaPart 863 37 = 6608901047714296221846491 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_38 : alphaPart 863 38 = 4972736337535524565856006 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_39 : alphaPart 863 39 = 4584705467304876820980464 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_40 : alphaPart 863 40 = 4522561832763683805546691 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_41 : alphaPart 863 41 = 6082972876825291383960322 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_42 : alphaPart 863 42 = 5553791788115746971735431 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_43 : alphaPart 863 43 = 5294408328779447943345199 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_44 : alphaPart 863 44 = 6139365143014909495305195 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_45 : alphaPart 863 45 = 5698852705375596367424561 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_46 : alphaPart 863 46 = 6970432325039535082474885 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_47 : alphaPart 863 47 = 5549587217616726072710897 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_48 : alphaPart 863 48 = 5616870689888094528200834 := by
  rw [alpha_special_eq_863]
  decide +kernel
theorem alpha_part_863_49 : alphaPart 863 49 = 4908641330002080822950529 := by
  rw [alpha_special_eq_863]
  decide +kernel

def alphaValues863 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5231757716694266484553459 else (if b < 2 then 5182017244514911007497539 else 7088617822243151792009293)) else (if b < 4 then 6712660959596596227022821 else (if b < 5 then 4873594526937340138062826 else 6641842067539863129797349))) else (if b < 9 then (if b < 7 then 5854016378341617092636656 else (if b < 8 then 4567169295673526847188782 else 7002833984123012590329744)) else (if b < 10 then 5399102838632874663189601 else (if b < 11 then 5406668858660521372706926 else 6490471698588627423953997)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6055151697491229908733155 else (if b < 14 then 7237203453733494985162855 else 7572748499060821452399596)) else (if b < 16 then 6953274348697237167190116 else (if b < 17 then 6709559019710295739838224 else 6210173267457430496694961))) else (if b < 21 then (if b < 19 then 5676323090866193661051676 else (if b < 20 then 6679011643347106194700907 else 6404313940747132679851786)) else (if b < 23 then (if b < 22 then 5964619840973869356924685 else 5049653414032104775415922) else (if b < 24 then 4901211857704969043073377 else 5144948232061729765027526))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3798973668794582515295750 else (if b < 27 then 4537518224043807075404469 else 5344681214050806244035374)) else (if b < 29 then 5212226634618477132420578 else (if b < 30 then 7068843315713158437089562 else 5773248763305529781842984))) else (if b < 34 then (if b < 32 then 5483194442520853265200267 else (if b < 33 then 6810692522610906508820750 else 4878850795280274136571219)) else (if b < 35 then 4620937605662801780122171 else (if b < 36 then 5247648176233356348998503 else 5528320532617978266755195)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6608901047714296221846491 else (if b < 39 then 4972736337535524565856006 else 4584705467304876820980464)) else (if b < 41 then 4522561832763683805546691 else (if b < 42 then 6082972876825291383960322 else 5553791788115746971735431))) else (if b < 46 then (if b < 44 then 5294408328779447943345199 else (if b < 45 then 6139365143014909495305195 else 5698852705375596367424561)) else (if b < 48 then (if b < 47 then 6970432325039535082474885 else 5549587217616726072710897) else (if b < 49 then 5616870689888094528200834 else 4908641330002080822950529))))))

theorem alpha_row_863 : alphaRow 863 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 863 380000000000000000000000000 alphaValues863
  · intro b
    fin_cases b
    · exact alpha_part_863_0
    · exact alpha_part_863_1
    · exact alpha_part_863_2
    · exact alpha_part_863_3
    · exact alpha_part_863_4
    · exact alpha_part_863_5
    · exact alpha_part_863_6
    · exact alpha_part_863_7
    · exact alpha_part_863_8
    · exact alpha_part_863_9
    · exact alpha_part_863_10
    · exact alpha_part_863_11
    · exact alpha_part_863_12
    · exact alpha_part_863_13
    · exact alpha_part_863_14
    · exact alpha_part_863_15
    · exact alpha_part_863_16
    · exact alpha_part_863_17
    · exact alpha_part_863_18
    · exact alpha_part_863_19
    · exact alpha_part_863_20
    · exact alpha_part_863_21
    · exact alpha_part_863_22
    · exact alpha_part_863_23
    · exact alpha_part_863_24
    · exact alpha_part_863_25
    · exact alpha_part_863_26
    · exact alpha_part_863_27
    · exact alpha_part_863_28
    · exact alpha_part_863_29
    · exact alpha_part_863_30
    · exact alpha_part_863_31
    · exact alpha_part_863_32
    · exact alpha_part_863_33
    · exact alpha_part_863_34
    · exact alpha_part_863_35
    · exact alpha_part_863_36
    · exact alpha_part_863_37
    · exact alpha_part_863_38
    · exact alpha_part_863_39
    · exact alpha_part_863_40
    · exact alpha_part_863_41
    · exact alpha_part_863_42
    · exact alpha_part_863_43
    · exact alpha_part_863_44
    · exact alpha_part_863_45
    · exact alpha_part_863_46
    · exact alpha_part_863_47
    · exact alpha_part_863_48
    · exact alpha_part_863_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
