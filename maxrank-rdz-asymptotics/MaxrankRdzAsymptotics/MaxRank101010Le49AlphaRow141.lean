module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized141 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352945948816748262392284 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r981 col / rDen col % 65536))) + (1241667899012047345978876 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r991 col / rDen col % 65536))) + (1044505112841003046978445 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1001 col / rDen col % 65536))) + (1360438888275514333445562 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1011 col / rDen col % 65536))) + (1038619295685474429538165 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1021 col / rDen col % 65536))) + (1159575901307472533199250 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1031 col / rDen col % 65536))) + (1072714903314046359428006 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1041 col / rDen col % 65536))) + (1269067285712460555447732 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1051 col / rDen col % 65536))) + (1034305079035085225296696 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1061 col / rDen col % 65536))) + (1205074023982839425907352 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1071 col / rDen col % 65536))) + (1170288735517490422136149 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1081 col / rDen col % 65536))) + (1139846946274921893810010 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1091 col / rDen col % 65536))) + (1343158894954137286780871 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1101 col / rDen col % 65536))) + (1220693452618269106566562 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1111 col / rDen col % 65536))) + (1211100065885397686671876 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1121 col / rDen col % 65536))) + (1211441478284997140948971 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1131 col / rDen col % 65536))) + (1262704324117723888837976 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1141 col / rDen col % 65536))) + (1403884244588410864688085 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1151 col / rDen col % 65536))) + (1263334249932768480651480 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1161 col / rDen col % 65536))) + (1359029250547733014106176 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1171 col / rDen col % 65536))) + (1300852491422291431817236 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1181 col / rDen col % 65536))) + (1156056086559004483185568 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1191 col / rDen col % 65536))) + (1150724711769490970514962 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1201 col / rDen col % 65536))) + (1211917172449615890747028 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1211 col / rDen col % 65536))) + (1260558359240276578656496 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1221 col / rDen col % 65536))) + (1146353792416693563640946 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1231 col / rDen col % 65536))) + (1207583552623098062431072 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1241 col / rDen col % 65536))) + (1204850446722666612903255 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1251 col / rDen col % 65536))) + (1209802619061918792071145 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1261 col / rDen col % 65536))) + (1143708175168717439032616 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1271 col / rDen col % 65536))) + (1278130489981734888020952 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1281 col / rDen col % 65536))) + (1242636255416679997611422 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1291 col / rDen col % 65536))) + (1344609266014568590007500 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1301 col / rDen col % 65536))) + (1281848139089561880005250 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1311 col / rDen col % 65536))) + (1185307085165502007046410 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1321 col / rDen col % 65536))) + (1211170749782742387397330 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1331 col / rDen col % 65536))) + (1288790776460570343647612 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1341 col / rDen col % 65536))) + (1176101241042727386294700 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1351 col / rDen col % 65536))) + (1209914813616672244222696 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1361 col / rDen col % 65536))) + (1207977166484101543732324 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1371 col / rDen col % 65536))) + (1165319203389133229291191 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1381 col / rDen col % 65536))) + (1166115689997362622053909 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1391 col / rDen col % 65536))) + (1153591458199161773597850 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1401 col / rDen col % 65536))) + (1286186888082279059018638 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1411 col / rDen col % 65536))) + (1068620978521260409180100 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1421 col / rDen col % 65536))) + (1208480855481449329080544 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1431 col / rDen col % 65536))) + (1207865785886840485016058 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1441 col / rDen col % 65536))) + (1222801088582583498731524 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1451 col / rDen col % 65536))) + (1207445122198986715585692 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178174022473730319405806992 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_141 (col : Nat) : specialized141 col = jrNat 141 col := by
  rfl

def alphaSpecial141 (b : Nat) : Nat :=
  sumNat (fun j => (specialized141 (20*b+j) - if 141 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_141 (b : Nat) : alphaPart 141 b = alphaSpecial141 b := by
  unfold alphaPart alphaSpecial141
  simp only [specialized_correct_141]

theorem alpha_part_141_0 : alphaPart 141 0 = 5324166875688871104881790 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_1 : alphaPart 141 1 = 6331546909752334630973547 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_2 : alphaPart 141 2 = 6300778666140818381782384 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_3 : alphaPart 141 3 = 6977252839926453466719241 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_4 : alphaPart 141 4 = 5387281608897273109620892 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_5 : alphaPart 141 5 = 6327505771194094286112196 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_6 : alphaPart 141 6 = 4839392452869825846489242 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_7 : alphaPart 141 7 = 4579209242708664921465019 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_8 : alphaPart 141 8 = 5520760953178126204407061 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_9 : alphaPart 141 9 = 6337037726536185831836791 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_10 : alphaPart 141 10 = 5448884714562158081040720 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_11 : alphaPart 141 11 = 4785246354863877472494519 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_12 : alphaPart 141 12 = 5075990803855078680832519 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_13 : alphaPart 141 13 = 6311738955371352461396860 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_14 : alphaPart 141 14 = 6775644723030554062226719 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_15 : alphaPart 141 15 = 4506027040740011216709934 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_16 : alphaPart 141 16 = 6396905847614404059131102 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_17 : alphaPart 141 17 = 5783993407373192508164528 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_18 : alphaPart 141 18 = 5564452267050271044864881 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_19 : alphaPart 141 19 = 5134466507571794944062642 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_20 : alphaPart 141 20 = 5854170400831006432362748 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_21 : alphaPart 141 21 = 7561450393574584447992211 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_22 : alphaPart 141 22 = 5139264557278843501997610 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_23 : alphaPart 141 23 = 5993483737686340302644319 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_24 : alphaPart 141 24 = 5511513729533910039954675 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_25 : alphaPart 141 25 = 7388361976610260832004282 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_26 : alphaPart 141 26 = 7540124460041447174559075 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_27 : alphaPart 141 27 = 8642330330483937641584653 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_28 : alphaPart 141 28 = 4878861189161991349589656 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_29 : alphaPart 141 29 = 4748710886738068193666915 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_30 : alphaPart 141 30 = 4000184438882573323340191 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_31 : alphaPart 141 31 = 6264324565497312890546199 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_32 : alphaPart 141 32 = 5031265644168293221364445 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_33 : alphaPart 141 33 = 5888237158297510636863507 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_34 : alphaPart 141 34 = 6324423353884810514344366 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_35 : alphaPart 141 35 = 5378846618963807590018362 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_36 : alphaPart 141 36 = 3852722153926856225645825 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_37 : alphaPart 141 37 = 5638325391765949011509876 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_38 : alphaPart 141 38 = 4696007699790715256164959 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_39 : alphaPart 141 39 = 6461742319102056162500388 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_40 : alphaPart 141 40 = 5694380023738453393556450 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_41 : alphaPart 141 41 = 4896060370694875401055603 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_42 : alphaPart 141 42 = 6759037152762964581632112 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_43 : alphaPart 141 43 = 4930341169722026877519909 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_44 : alphaPart 141 44 = 5229041302863693331666725 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_45 : alphaPart 141 45 = 7248687909119811325786364 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_46 : alphaPart 141 46 = 4873330391179900251559851 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_47 : alphaPart 141 47 = 8157637343231376886389075 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_48 : alphaPart 141 48 = 4981856133469511948165827 := by
  rw [alpha_special_eq_141]
  decide +kernel
theorem alpha_part_141_49 : alphaPart 141 49 = 5212002174046877474747528 := by
  rw [alpha_special_eq_141]
  decide +kernel

def alphaValues141 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5324166875688871104881790 else (if b < 2 then 6331546909752334630973547 else 6300778666140818381782384)) else (if b < 4 then 6977252839926453466719241 else (if b < 5 then 5387281608897273109620892 else 6327505771194094286112196))) else (if b < 9 then (if b < 7 then 4839392452869825846489242 else (if b < 8 then 4579209242708664921465019 else 5520760953178126204407061)) else (if b < 10 then 6337037726536185831836791 else (if b < 11 then 5448884714562158081040720 else 4785246354863877472494519)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5075990803855078680832519 else (if b < 14 then 6311738955371352461396860 else 6775644723030554062226719)) else (if b < 16 then 4506027040740011216709934 else (if b < 17 then 6396905847614404059131102 else 5783993407373192508164528))) else (if b < 21 then (if b < 19 then 5564452267050271044864881 else (if b < 20 then 5134466507571794944062642 else 5854170400831006432362748)) else (if b < 23 then (if b < 22 then 7561450393574584447992211 else 5139264557278843501997610) else (if b < 24 then 5993483737686340302644319 else 5511513729533910039954675))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7388361976610260832004282 else (if b < 27 then 7540124460041447174559075 else 8642330330483937641584653)) else (if b < 29 then 4878861189161991349589656 else (if b < 30 then 4748710886738068193666915 else 4000184438882573323340191))) else (if b < 34 then (if b < 32 then 6264324565497312890546199 else (if b < 33 then 5031265644168293221364445 else 5888237158297510636863507)) else (if b < 35 then 6324423353884810514344366 else (if b < 36 then 5378846618963807590018362 else 3852722153926856225645825)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5638325391765949011509876 else (if b < 39 then 4696007699790715256164959 else 6461742319102056162500388)) else (if b < 41 then 5694380023738453393556450 else (if b < 42 then 4896060370694875401055603 else 6759037152762964581632112))) else (if b < 46 then (if b < 44 then 4930341169722026877519909 else (if b < 45 then 5229041302863693331666725 else 7248687909119811325786364)) else (if b < 48 then (if b < 47 then 4873330391179900251559851 else 8157637343231376886389075) else (if b < 49 then 4981856133469511948165827 else 5212002174046877474747528))))))

theorem alpha_row_141 : alphaRow 141 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 141 380000000000000000000000000 alphaValues141
  · intro b
    fin_cases b
    · exact alpha_part_141_0
    · exact alpha_part_141_1
    · exact alpha_part_141_2
    · exact alpha_part_141_3
    · exact alpha_part_141_4
    · exact alpha_part_141_5
    · exact alpha_part_141_6
    · exact alpha_part_141_7
    · exact alpha_part_141_8
    · exact alpha_part_141_9
    · exact alpha_part_141_10
    · exact alpha_part_141_11
    · exact alpha_part_141_12
    · exact alpha_part_141_13
    · exact alpha_part_141_14
    · exact alpha_part_141_15
    · exact alpha_part_141_16
    · exact alpha_part_141_17
    · exact alpha_part_141_18
    · exact alpha_part_141_19
    · exact alpha_part_141_20
    · exact alpha_part_141_21
    · exact alpha_part_141_22
    · exact alpha_part_141_23
    · exact alpha_part_141_24
    · exact alpha_part_141_25
    · exact alpha_part_141_26
    · exact alpha_part_141_27
    · exact alpha_part_141_28
    · exact alpha_part_141_29
    · exact alpha_part_141_30
    · exact alpha_part_141_31
    · exact alpha_part_141_32
    · exact alpha_part_141_33
    · exact alpha_part_141_34
    · exact alpha_part_141_35
    · exact alpha_part_141_36
    · exact alpha_part_141_37
    · exact alpha_part_141_38
    · exact alpha_part_141_39
    · exact alpha_part_141_40
    · exact alpha_part_141_41
    · exact alpha_part_141_42
    · exact alpha_part_141_43
    · exact alpha_part_141_44
    · exact alpha_part_141_45
    · exact alpha_part_141_46
    · exact alpha_part_141_47
    · exact alpha_part_141_48
    · exact alpha_part_141_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
