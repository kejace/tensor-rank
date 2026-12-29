module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized798 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r7 col / rDen col % 65536) + 1113441038593346002054096 * (r499 col / rDen col % 65536) + 1394415984251328654407098 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r17 col / rDen col % 65536) + 1279525803649766941974164 * (r509 col / rDen col % 65536) + 1240913058795785336758664 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r27 col / rDen col % 65536) + 1051382803087971910462688 * (r519 col / rDen col % 65536) + 1251067311398340571249720 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r37 col / rDen col % 65536) + 1181373246916899836189384 * (r529 col / rDen col % 65536) + 1245331213215921033403072 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r47 col / rDen col % 65536) + 1122112713175801380648693 * (r539 col / rDen col % 65536) + 1182010205007590142572499 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r57 col / rDen col % 65536) + 1071092929403127654037356 * (r549 col / rDen col % 65536) + 1189814952058361512552571 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r67 col / rDen col % 65536) + 1172036374752090484254193 * (r559 col / rDen col % 65536) + 1476834090447441872209687 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r77 col / rDen col % 65536) + 1231985427600038835449410 * (r569 col / rDen col % 65536) + 1259084927122529398622818 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r87 col / rDen col % 65536) + 1105237348671612499272112 * (r579 col / rDen col % 65536) + 1039147231127742124908784 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r97 col / rDen col % 65536) + 1203405074960464544704774 * (r589 col / rDen col % 65536) + 1212116825143621034971150 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r107 col / rDen col % 65536) + 1199278039929879891002746 * (r599 col / rDen col % 65536) + 1196920859664108340342588 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r117 col / rDen col % 65536) + 1217506995390711217104456 * (r609 col / rDen col % 65536) + 1206668556441766732310798 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r127 col / rDen col % 65536) + 1210131823246960880558370 * (r619 col / rDen col % 65536) + 1209784452074551422049194 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r137 col / rDen col % 65536) + 1297362512766931123686426 * (r629 col / rDen col % 65536) + 1031007360223368142242932 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r147 col / rDen col % 65536) + 1241042346353398855992771 * (r639 col / rDen col % 65536) + 980988419831610583917591 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r157 col / rDen col % 65536) + 1251456732005195182397446 * (r649 col / rDen col % 65536) + 1185921627997821707346350 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r167 col / rDen col % 65536) + 1269871967338966707618389 * (r659 col / rDen col % 65536) + 1202860959654519514718168 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r177 col / rDen col % 65536) + 1206139878733064375303100 * (r669 col / rDen col % 65536) + 1204158724530180514604664 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r187 col / rDen col % 65536) + 1188045266877688023882409 * (r679 col / rDen col % 65536) + 1202114701169863281394060 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r197 col / rDen col % 65536) + 1181942141900850250483504 * (r689 col / rDen col % 65536) + 994962225523031622932296 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r207 col / rDen col % 65536) + 1227643972649337135886359 * (r699 col / rDen col % 65536) + 1218225766186459490591155 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r217 col / rDen col % 65536) + 1210062136418825106661828 * (r709 col / rDen col % 65536) + 1205886906403642588819244 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r227 col / rDen col % 65536) + 1295393615110182492186096 * (r719 col / rDen col % 65536) + 1141952407917133707862496 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r237 col / rDen col % 65536) + 1219294844509606336569745 * (r729 col / rDen col % 65536) + 1417303528750812197866165 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r247 col / rDen col % 65536) + 1040470945632021191185279 * (r739 col / rDen col % 65536) + 1221551489146944857686670 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r257 col / rDen col % 65536) + 1252132433970387856405120 * (r749 col / rDen col % 65536) + 1121643898027920764078056 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r267 col / rDen col % 65536) + 1227641562541326267460663 * (r759 col / rDen col % 65536) + 1243347702677376134118225 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r277 col / rDen col % 65536) + 1169473578520348138596038 * (r769 col / rDen col % 65536) + 1186870176272731980476614 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r287 col / rDen col % 65536) + 1221071933281508650018777 * (r779 col / rDen col % 65536) + 1220495716652443481486713 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r297 col / rDen col % 65536) + 1290025277391618059607040 * (r789 col / rDen col % 65536) + 1199525104038845579238400 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r307 col / rDen col % 65536) + 1181191795106178384395736 * (r799 col / rDen col % 65536) + 1062232568044064308140536 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r317 col / rDen col % 65536) + 1037495215930064943855409 * (r809 col / rDen col % 65536) + 1175291336782756142438017 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r327 col / rDen col % 65536) + 1211060709405526561143629 * (r819 col / rDen col % 65536) + 1143524797323398197531204 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r337 col / rDen col % 65536) + 1142489309345682711794230 * (r829 col / rDen col % 65536) + 1263073728553817806856011 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r347 col / rDen col % 65536) + 1200523949643325030436880 * (r839 col / rDen col % 65536) + 1233636110865458720160816 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r357 col / rDen col % 65536) + 1128372126799840188992160 * (r849 col / rDen col % 65536) + 1282380142474290871588376 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r367 col / rDen col % 65536) + 1171816070594864844401821 * (r859 col / rDen col % 65536) + 1183567095864274984789856 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r377 col / rDen col % 65536) + 1209700306650646713001324 * (r869 col / rDen col % 65536) + 1176777374053590322272580 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r387 col / rDen col % 65536) + 1237672540494708293134072 * (r879 col / rDen col % 65536) + 1189031067598225043407744 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r397 col / rDen col % 65536) + 1197535823361313590117142 * (r889 col / rDen col % 65536) + 1193712985095415457258590 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r407 col / rDen col % 65536) + 1274097723029244188432896 * (r899 col / rDen col % 65536) + 899901505078780424089984 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r417 col / rDen col % 65536) + 1158704468774517525045453 * (r909 col / rDen col % 65536) + 1222552225000607916049645 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r427 col / rDen col % 65536) + 1213515648446085239307826 * (r919 col / rDen col % 65536) + 1209699925620829005236053 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r437 col / rDen col % 65536) + 1386822620792784099481463 * (r929 col / rDen col % 65536) + 1159306872144577917084034 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r447 col / rDen col % 65536) + 1047479759066542022340337 * (r939 col / rDen col % 65536) + 1271952861050074411804339 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r457 col / rDen col % 65536) + 1205884311647065111676494 * (r949 col / rDen col % 65536) + 1213780546565177193833654 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r467 col / rDen col % 65536) + 1171675824379068187430162 * (r959 col / rDen col % 65536) + 1202449856912255107316820 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r477 col / rDen col % 65536) + 1265240309686979631304794 * (r969 col / rDen col % 65536) + 1318743843775861563713039 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r487 col / rDen col % 65536) + 1075751120720137736520760 * (r979 col / rDen col % 65536) + 1167008998831240545696064 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176106966177064431592767998 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_798 (col : Nat) : specialized798 col = jrNat 798 col := by
  rfl

def alphaSpecial798 (b : Nat) : Nat :=
  sumNat (fun j => (specialized798 (20*b+j) - if 798 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_798 (b : Nat) : alphaPart 798 b = alphaSpecial798 b := by
  unfold alphaPart alphaSpecial798
  simp only [specialized_correct_798]

theorem alpha_part_798_0 : alphaPart 798 0 = 5245842166664498907870885 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_1 : alphaPart 798 1 = 3345041963020631174883895 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_2 : alphaPart 798 2 = 4339539906197050890614206 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_3 : alphaPart 798 3 = 3894422735538138308161583 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_4 : alphaPart 798 4 = 4255484324071748476974567 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_5 : alphaPart 798 5 = 5087135595598963847603631 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_6 : alphaPart 798 6 = 4934083592624331393645833 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_7 : alphaPart 798 7 = 4338108290424655413694386 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_8 : alphaPart 798 8 = 5468032618936516393698989 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_9 : alphaPart 798 9 = 5498326714135277476032520 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_10 : alphaPart 798 10 = 4559679821404578042195593 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_11 : alphaPart 798 11 = 6192671828492249047699003 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_12 : alphaPart 798 12 = 5379980932135640240944872 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_13 : alphaPart 798 13 = 5592503188936814805570525 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_14 : alphaPart 798 14 = 5272934778419362499363873 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_15 : alphaPart 798 15 = 5098581136724097134494087 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_16 : alphaPart 798 16 = 4971455255320949069588960 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_17 : alphaPart 798 17 = 4605934176953491946441479 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_18 : alphaPart 798 18 = 5455025745810671156521669 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_19 : alphaPart 798 19 = 4818032944036336734536447 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_20 : alphaPart 798 20 = 6007535753887674152532388 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_21 : alphaPart 798 21 = 5214269817188929360046984 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_22 : alphaPart 798 22 = 5511394163344467831896982 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_23 : alphaPart 798 23 = 5787094457740219636060678 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_24 : alphaPart 798 24 = 4821463468435306476251204 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_25 : alphaPart 798 25 = 5362124853407893297569778 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_26 : alphaPart 798 26 = 5694060598711398300708199 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_27 : alphaPart 798 27 = 4670877812828767044799919 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_28 : alphaPart 798 28 = 3967258179534490823697018 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_29 : alphaPart 798 29 = 6245013792475111543819955 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_30 : alphaPart 798 30 = 4727719993252750378836716 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_31 : alphaPart 798 31 = 4236937852787753724433126 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_32 : alphaPart 798 32 = 4942048749349050965065914 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_33 : alphaPart 798 33 = 4713983741878528373053986 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_34 : alphaPart 798 34 = 4328397089840713941721531 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_35 : alphaPart 798 35 = 3715523900569942295652636 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_36 : alphaPart 798 36 = 5122747615243616639346009 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_37 : alphaPart 798 37 = 4936194389945056319562093 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_38 : alphaPart 798 38 = 3059411929366369267390501 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_39 : alphaPart 798 39 = 3822991062714887901832403 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_40 : alphaPart 798 40 = 4311623526259175318150398 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_41 : alphaPart 798 41 = 5825503165032128206657103 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_42 : alphaPart 798 42 = 4117985103022566666513398 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_43 : alphaPart 798 43 = 4414221365034174005243656 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_44 : alphaPart 798 44 = 4955720530064331112374680 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_45 : alphaPart 798 45 = 5852139459882322021813935 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_46 : alphaPart 798 46 = 5789786559866513338334278 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_47 : alphaPart 798 47 = 4589988140807323893920533 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_48 : alphaPart 798 48 = 4262242273026388959145776 := by
  rw [alpha_special_eq_798]
  decide +kernel
theorem alpha_part_798_49 : alphaPart 798 49 = 4940338336996497010027932 := by
  rw [alpha_special_eq_798]
  decide +kernel

def alphaValues798 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5245842166664498907870885 else (if b < 2 then 3345041963020631174883895 else 4339539906197050890614206)) else (if b < 4 then 3894422735538138308161583 else (if b < 5 then 4255484324071748476974567 else 5087135595598963847603631))) else (if b < 9 then (if b < 7 then 4934083592624331393645833 else (if b < 8 then 4338108290424655413694386 else 5468032618936516393698989)) else (if b < 10 then 5498326714135277476032520 else (if b < 11 then 4559679821404578042195593 else 6192671828492249047699003)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5379980932135640240944872 else (if b < 14 then 5592503188936814805570525 else 5272934778419362499363873)) else (if b < 16 then 5098581136724097134494087 else (if b < 17 then 4971455255320949069588960 else 4605934176953491946441479))) else (if b < 21 then (if b < 19 then 5455025745810671156521669 else (if b < 20 then 4818032944036336734536447 else 6007535753887674152532388)) else (if b < 23 then (if b < 22 then 5214269817188929360046984 else 5511394163344467831896982) else (if b < 24 then 5787094457740219636060678 else 4821463468435306476251204))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5362124853407893297569778 else (if b < 27 then 5694060598711398300708199 else 4670877812828767044799919)) else (if b < 29 then 3967258179534490823697018 else (if b < 30 then 6245013792475111543819955 else 4727719993252750378836716))) else (if b < 34 then (if b < 32 then 4236937852787753724433126 else (if b < 33 then 4942048749349050965065914 else 4713983741878528373053986)) else (if b < 35 then 4328397089840713941721531 else (if b < 36 then 3715523900569942295652636 else 5122747615243616639346009)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4936194389945056319562093 else (if b < 39 then 3059411929366369267390501 else 3822991062714887901832403)) else (if b < 41 then 4311623526259175318150398 else (if b < 42 then 5825503165032128206657103 else 4117985103022566666513398))) else (if b < 46 then (if b < 44 then 4414221365034174005243656 else (if b < 45 then 4955720530064331112374680 else 5852139459882322021813935)) else (if b < 48 then (if b < 47 then 5789786559866513338334278 else 4589988140807323893920533) else (if b < 49 then 4262242273026388959145776 else 4940338336996497010027932))))))

theorem alpha_row_798 : alphaRow 798 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 798 380000000000000000000000000 alphaValues798
  · intro b
    fin_cases b
    · exact alpha_part_798_0
    · exact alpha_part_798_1
    · exact alpha_part_798_2
    · exact alpha_part_798_3
    · exact alpha_part_798_4
    · exact alpha_part_798_5
    · exact alpha_part_798_6
    · exact alpha_part_798_7
    · exact alpha_part_798_8
    · exact alpha_part_798_9
    · exact alpha_part_798_10
    · exact alpha_part_798_11
    · exact alpha_part_798_12
    · exact alpha_part_798_13
    · exact alpha_part_798_14
    · exact alpha_part_798_15
    · exact alpha_part_798_16
    · exact alpha_part_798_17
    · exact alpha_part_798_18
    · exact alpha_part_798_19
    · exact alpha_part_798_20
    · exact alpha_part_798_21
    · exact alpha_part_798_22
    · exact alpha_part_798_23
    · exact alpha_part_798_24
    · exact alpha_part_798_25
    · exact alpha_part_798_26
    · exact alpha_part_798_27
    · exact alpha_part_798_28
    · exact alpha_part_798_29
    · exact alpha_part_798_30
    · exact alpha_part_798_31
    · exact alpha_part_798_32
    · exact alpha_part_798_33
    · exact alpha_part_798_34
    · exact alpha_part_798_35
    · exact alpha_part_798_36
    · exact alpha_part_798_37
    · exact alpha_part_798_38
    · exact alpha_part_798_39
    · exact alpha_part_798_40
    · exact alpha_part_798_41
    · exact alpha_part_798_42
    · exact alpha_part_798_43
    · exact alpha_part_798_44
    · exact alpha_part_798_45
    · exact alpha_part_798_46
    · exact alpha_part_798_47
    · exact alpha_part_798_48
    · exact alpha_part_798_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
