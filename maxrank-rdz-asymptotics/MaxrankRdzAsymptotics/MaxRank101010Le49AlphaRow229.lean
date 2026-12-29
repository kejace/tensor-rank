module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized229 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224367835940353553285697 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r989 col / rDen col % 65536))) + (1004914284894131061445976 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r999 col / rDen col % 65536))) + (1244423801053391872555276 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1009 col / rDen col % 65536))) + (1260542382975682592738871 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1019 col / rDen col % 65536))) + (1179848425744157426474476 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1029 col / rDen col % 65536))) + (1020027113059483567923817 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1039 col / rDen col % 65536))) + (1189611246099432821175750 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1049 col / rDen col % 65536))) + (1191135174620924179794181 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1059 col / rDen col % 65536))) + (1173689792546780923759744 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1069 col / rDen col % 65536))) + (1216552113962521642688206 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1079 col / rDen col % 65536))) + (1192445864179853130911236 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1089 col / rDen col % 65536))) + (1219611714346715054833936 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1099 col / rDen col % 65536))) + (1105362717071411459187578 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1109 col / rDen col % 65536))) + (1205786365414460748339976 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1119 col / rDen col % 65536))) + (1055231895096720288806776 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1129 col / rDen col % 65536))) + (1190153694645242733128272 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1139 col / rDen col % 65536))) + (1326976086260296311289670 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1149 col / rDen col % 65536))) + (1173046967664861255630192 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1159 col / rDen col % 65536))) + (1220514913914508630596511 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1169 col / rDen col % 65536))) + (996235660540687218973024 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1179 col / rDen col % 65536))) + (1214152349743230924010879 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1189 col / rDen col % 65536))) + (1279291251818455040311366 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1199 col / rDen col % 65536))) + (1384823896298294404572358 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1209 col / rDen col % 65536))) + (963212183785819196377340 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1219 col / rDen col % 65536))) + (1433223115429345048698415 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1229 col / rDen col % 65536))) + (1226651990032290460954850 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1239 col / rDen col % 65536))) + (1213112863892443921179604 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1249 col / rDen col % 65536))) + (1467217213406447722866445 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1259 col / rDen col % 65536))) + (1136658112003644900950074 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1269 col / rDen col % 65536))) + (1206816563483074846128166 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1279 col / rDen col % 65536))) + (1035252486949600383857465 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1289 col / rDen col % 65536))) + (1050024378080393521067252 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1299 col / rDen col % 65536))) + (1140233398356911198991994 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1309 col / rDen col % 65536))) + (1130801485051899546073128 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1319 col / rDen col % 65536))) + (1209651208859045633264377 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1329 col / rDen col % 65536))) + (1089686546943578807062972 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1339 col / rDen col % 65536))) + (1133595780553583684726528 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1349 col / rDen col % 65536))) + (1203634850527380557965792 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1359 col / rDen col % 65536))) + (1218044775855069116970214 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1369 col / rDen col % 65536))) + (1269420299239463983004408 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1379 col / rDen col % 65536))) + (1203469895305433152854490 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1389 col / rDen col % 65536))) + (1127658414806924408163038 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1399 col / rDen col % 65536))) + (1223868359278191117194176 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1409 col / rDen col % 65536))) + (1153534689149364441738001 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1419 col / rDen col % 65536))) + (1190899733485322265909760 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1429 col / rDen col % 65536))) + (1213508771305652624937472 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1439 col / rDen col % 65536))) + (1210672720567932950160248 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1449 col / rDen col % 65536))) + (1205633533650979121961351 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1459 col / rDen col % 65536))) + (1212256382868892930720636 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178208321513811675265250215 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_229 (col : Nat) : specialized229 col = jrNat 229 col := by
  rfl

def alphaSpecial229 (b : Nat) : Nat :=
  sumNat (fun j => (specialized229 (20*b+j) - if 229 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_229 (b : Nat) : alphaPart 229 b = alphaSpecial229 b := by
  unfold alphaPart alphaSpecial229
  simp only [specialized_correct_229]

theorem alpha_part_229_0 : alphaPart 229 0 = 6653005987689386969929084 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_1 : alphaPart 229 1 = 6413942360684553146970822 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_2 : alphaPart 229 2 = 5743942446916053178128810 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_3 : alphaPart 229 3 = 6757425348296218474101121 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_4 : alphaPart 229 4 = 6101973785404569148653216 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_5 : alphaPart 229 5 = 6130532467997926427506870 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_6 : alphaPart 229 6 = 6998901805685471290427639 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_7 : alphaPart 229 7 = 4762452644142056508211849 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_8 : alphaPart 229 8 = 5352613170516180947402694 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_9 : alphaPart 229 9 = 6174383699353277358724266 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_10 : alphaPart 229 10 = 4560576234297538708745661 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_11 : alphaPart 229 11 = 6286012419057072530121710 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_12 : alphaPart 229 12 = 5739819540647082026827050 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_13 : alphaPart 229 13 = 6437202022532064686519137 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_14 : alphaPart 229 14 = 5966729099301586114677169 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_15 : alphaPart 229 15 = 5911601482361970957229302 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_16 : alphaPart 229 16 = 5347433330303462852204175 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_17 : alphaPart 229 17 = 5034677299440451606395338 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_18 : alphaPart 229 18 = 4511641659093372389198083 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_19 : alphaPart 229 19 = 5102450230915636242334538 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_20 : alphaPart 229 20 = 5330024578028676125649194 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_21 : alphaPart 229 21 = 5757745996826264273057618 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_22 : alphaPart 229 22 = 4609847881984134531184080 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_23 : alphaPart 229 23 = 5122236432498541772109336 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_24 : alphaPart 229 24 = 4462712480844368771712253 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_25 : alphaPart 229 25 = 4800853767135286285132661 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_26 : alphaPart 229 26 = 5565363538891164521527500 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_27 : alphaPart 229 27 = 3733780196625768316104147 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_28 : alphaPart 229 28 = 5688116633129787451961904 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_29 : alphaPart 229 29 = 4683132086207247910484425 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_30 : alphaPart 229 30 = 4620760124895924947954200 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_31 : alphaPart 229 31 = 5097866785787889299003926 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_32 : alphaPart 229 32 = 4663111468575047842907652 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_33 : alphaPart 229 33 = 6269356906952364727785644 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_34 : alphaPart 229 34 = 4685257067378712987519739 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_35 : alphaPart 229 35 = 4123653156168683721935489 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_36 : alphaPart 229 36 = 4597997817082968991407701 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_37 : alphaPart 229 37 = 6048455188475559996499591 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_38 : alphaPart 229 38 = 5553658782125123996211270 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_39 : alphaPart 229 39 = 4687988089670736222314478 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_40 : alphaPart 229 40 = 5547829674266999672877501 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_41 : alphaPart 229 41 = 6023634469762111654702439 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_42 : alphaPart 229 42 = 5153173530573495422236814 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_43 : alphaPart 229 43 = 5185198164794050457203328 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_44 : alphaPart 229 44 = 5678642683374261200039770 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_45 : alphaPart 229 45 = 5720376622151960708922479 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_46 : alphaPart 229 46 = 4338704870578080886889493 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_47 : alphaPart 229 47 = 4979505620559338891170192 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_48 : alphaPart 229 48 = 5354424446766536866728352 := by
  rw [alpha_special_eq_229]
  decide +kernel
theorem alpha_part_229_49 : alphaPart 229 49 = 4946223717193720178876035 := by
  rw [alpha_special_eq_229]
  decide +kernel

def alphaValues229 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6653005987689386969929084 else (if b < 2 then 6413942360684553146970822 else 5743942446916053178128810)) else (if b < 4 then 6757425348296218474101121 else (if b < 5 then 6101973785404569148653216 else 6130532467997926427506870))) else (if b < 9 then (if b < 7 then 6998901805685471290427639 else (if b < 8 then 4762452644142056508211849 else 5352613170516180947402694)) else (if b < 10 then 6174383699353277358724266 else (if b < 11 then 4560576234297538708745661 else 6286012419057072530121710)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5739819540647082026827050 else (if b < 14 then 6437202022532064686519137 else 5966729099301586114677169)) else (if b < 16 then 5911601482361970957229302 else (if b < 17 then 5347433330303462852204175 else 5034677299440451606395338))) else (if b < 21 then (if b < 19 then 4511641659093372389198083 else (if b < 20 then 5102450230915636242334538 else 5330024578028676125649194)) else (if b < 23 then (if b < 22 then 5757745996826264273057618 else 4609847881984134531184080) else (if b < 24 then 5122236432498541772109336 else 4462712480844368771712253))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4800853767135286285132661 else (if b < 27 then 5565363538891164521527500 else 3733780196625768316104147)) else (if b < 29 then 5688116633129787451961904 else (if b < 30 then 4683132086207247910484425 else 4620760124895924947954200))) else (if b < 34 then (if b < 32 then 5097866785787889299003926 else (if b < 33 then 4663111468575047842907652 else 6269356906952364727785644)) else (if b < 35 then 4685257067378712987519739 else (if b < 36 then 4123653156168683721935489 else 4597997817082968991407701)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6048455188475559996499591 else (if b < 39 then 5553658782125123996211270 else 4687988089670736222314478)) else (if b < 41 then 5547829674266999672877501 else (if b < 42 then 6023634469762111654702439 else 5153173530573495422236814))) else (if b < 46 then (if b < 44 then 5185198164794050457203328 else (if b < 45 then 5678642683374261200039770 else 5720376622151960708922479)) else (if b < 48 then (if b < 47 then 4338704870578080886889493 else 4979505620559338891170192) else (if b < 49 then 5354424446766536866728352 else 4946223717193720178876035))))))

theorem alpha_row_229 : alphaRow 229 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 229 380000000000000000000000000 alphaValues229
  · intro b
    fin_cases b
    · exact alpha_part_229_0
    · exact alpha_part_229_1
    · exact alpha_part_229_2
    · exact alpha_part_229_3
    · exact alpha_part_229_4
    · exact alpha_part_229_5
    · exact alpha_part_229_6
    · exact alpha_part_229_7
    · exact alpha_part_229_8
    · exact alpha_part_229_9
    · exact alpha_part_229_10
    · exact alpha_part_229_11
    · exact alpha_part_229_12
    · exact alpha_part_229_13
    · exact alpha_part_229_14
    · exact alpha_part_229_15
    · exact alpha_part_229_16
    · exact alpha_part_229_17
    · exact alpha_part_229_18
    · exact alpha_part_229_19
    · exact alpha_part_229_20
    · exact alpha_part_229_21
    · exact alpha_part_229_22
    · exact alpha_part_229_23
    · exact alpha_part_229_24
    · exact alpha_part_229_25
    · exact alpha_part_229_26
    · exact alpha_part_229_27
    · exact alpha_part_229_28
    · exact alpha_part_229_29
    · exact alpha_part_229_30
    · exact alpha_part_229_31
    · exact alpha_part_229_32
    · exact alpha_part_229_33
    · exact alpha_part_229_34
    · exact alpha_part_229_35
    · exact alpha_part_229_36
    · exact alpha_part_229_37
    · exact alpha_part_229_38
    · exact alpha_part_229_39
    · exact alpha_part_229_40
    · exact alpha_part_229_41
    · exact alpha_part_229_42
    · exact alpha_part_229_43
    · exact alpha_part_229_44
    · exact alpha_part_229_45
    · exact alpha_part_229_46
    · exact alpha_part_229_47
    · exact alpha_part_229_48
    · exact alpha_part_229_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
