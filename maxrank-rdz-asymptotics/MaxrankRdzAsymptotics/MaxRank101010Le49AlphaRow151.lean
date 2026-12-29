module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized151 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177801617040192455385309740 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_151 (col : Nat) : specialized151 col = jrNat 151 col := by
  rfl

def alphaSpecial151 (b : Nat) : Nat :=
  sumNat (fun j => (specialized151 (20*b+j) - if 151 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_151 (b : Nat) : alphaPart 151 b = alphaSpecial151 b := by
  unfold alphaPart alphaSpecial151
  simp only [specialized_correct_151]

theorem alpha_part_151_0 : alphaPart 151 0 = 6361332724324769690543976 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_1 : alphaPart 151 1 = 5390715031851971404683642 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_2 : alphaPart 151 2 = 4149424078149050714748764 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_3 : alphaPart 151 3 = 5646733509971579341186318 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_4 : alphaPart 151 4 = 8049756663649654801347114 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_5 : alphaPart 151 5 = 5260436598365640480025513 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_6 : alphaPart 151 6 = 5653810742248763935660386 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_7 : alphaPart 151 7 = 4644467456595088481114574 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_8 : alphaPart 151 8 = 5502668231441562683540841 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_9 : alphaPart 151 9 = 6652865913948211947662509 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_10 : alphaPart 151 10 = 5243401021281450686584422 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_11 : alphaPart 151 11 = 6119088341055954769820076 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_12 : alphaPart 151 12 = 6447805708765724543402137 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_13 : alphaPart 151 13 = 6573928418843822850660302 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_14 : alphaPart 151 14 = 5503497586079449087956467 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_15 : alphaPart 151 15 = 8253248416468643290759978 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_16 : alphaPart 151 16 = 6812482601144490236377853 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_17 : alphaPart 151 17 = 6152332246020058531245283 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_18 : alphaPart 151 18 = 4394308401456810847687805 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_19 : alphaPart 151 19 = 6112581412080575390452146 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_20 : alphaPart 151 20 = 6142239771726341728351077 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_21 : alphaPart 151 21 = 6295497327560062389094651 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_22 : alphaPart 151 22 = 6742786334263951745268091 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_23 : alphaPart 151 23 = 6657635748029843447762523 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_24 : alphaPart 151 24 = 6766186095836636986637119 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_25 : alphaPart 151 25 = 6256091405401179091709953 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_26 : alphaPart 151 26 = 5881323047082901117298468 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_27 : alphaPart 151 27 = 5148857067580194925746137 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_28 : alphaPart 151 28 = 4648387821561596138034943 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_29 : alphaPart 151 29 = 4601855550600441790726705 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_30 : alphaPart 151 30 = 5814593738043735099493914 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_31 : alphaPart 151 31 = 7220616247511546581448666 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_32 : alphaPart 151 32 = 6062871455747611490935185 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_33 : alphaPart 151 33 = 5359239946440326782813383 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_34 : alphaPart 151 34 = 6151099130269942348142399 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_35 : alphaPart 151 35 = 5962707166824964089635042 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_36 : alphaPart 151 36 = 6825416006568470374536501 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_37 : alphaPart 151 37 = 6212470494076865779840336 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_38 : alphaPart 151 38 = 5758556226469086110680287 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_39 : alphaPart 151 39 = 4671002545474644542474765 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_40 : alphaPart 151 40 = 6018394500349063227755789 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_41 : alphaPart 151 41 = 4103101385077288283966811 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_42 : alphaPart 151 42 = 3547262424646750527101215 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_43 : alphaPart 151 43 = 5889255006397051921498367 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_44 : alphaPart 151 44 = 4780547594775375580524093 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_45 : alphaPart 151 45 = 5430331271366758571691655 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_46 : alphaPart 151 46 = 6145552143874531748696266 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_47 : alphaPart 151 47 = 4925189002082734607974570 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_48 : alphaPart 151 48 = 5393365706067086241699597 := by
  rw [alpha_special_eq_151]
  decide +kernel
theorem alpha_part_151_49 : alphaPart 151 49 = 5561769402067180287788059 := by
  rw [alpha_special_eq_151]
  decide +kernel

def alphaValues151 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6361332724324769690543976 else (if b < 2 then 5390715031851971404683642 else 4149424078149050714748764)) else (if b < 4 then 5646733509971579341186318 else (if b < 5 then 8049756663649654801347114 else 5260436598365640480025513))) else (if b < 9 then (if b < 7 then 5653810742248763935660386 else (if b < 8 then 4644467456595088481114574 else 5502668231441562683540841)) else (if b < 10 then 6652865913948211947662509 else (if b < 11 then 5243401021281450686584422 else 6119088341055954769820076)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6447805708765724543402137 else (if b < 14 then 6573928418843822850660302 else 5503497586079449087956467)) else (if b < 16 then 8253248416468643290759978 else (if b < 17 then 6812482601144490236377853 else 6152332246020058531245283))) else (if b < 21 then (if b < 19 then 4394308401456810847687805 else (if b < 20 then 6112581412080575390452146 else 6142239771726341728351077)) else (if b < 23 then (if b < 22 then 6295497327560062389094651 else 6742786334263951745268091) else (if b < 24 then 6657635748029843447762523 else 6766186095836636986637119))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6256091405401179091709953 else (if b < 27 then 5881323047082901117298468 else 5148857067580194925746137)) else (if b < 29 then 4648387821561596138034943 else (if b < 30 then 4601855550600441790726705 else 5814593738043735099493914))) else (if b < 34 then (if b < 32 then 7220616247511546581448666 else (if b < 33 then 6062871455747611490935185 else 5359239946440326782813383)) else (if b < 35 then 6151099130269942348142399 else (if b < 36 then 5962707166824964089635042 else 6825416006568470374536501)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6212470494076865779840336 else (if b < 39 then 5758556226469086110680287 else 4671002545474644542474765)) else (if b < 41 then 6018394500349063227755789 else (if b < 42 then 4103101385077288283966811 else 3547262424646750527101215))) else (if b < 46 then (if b < 44 then 5889255006397051921498367 else (if b < 45 then 4780547594775375580524093 else 5430331271366758571691655)) else (if b < 48 then (if b < 47 then 6145552143874531748696266 else 4925189002082734607974570) else (if b < 49 then 5393365706067086241699597 else 5561769402067180287788059))))))

theorem alpha_row_151 : alphaRow 151 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 151 380000000000000000000000000 alphaValues151
  · intro b
    fin_cases b
    · exact alpha_part_151_0
    · exact alpha_part_151_1
    · exact alpha_part_151_2
    · exact alpha_part_151_3
    · exact alpha_part_151_4
    · exact alpha_part_151_5
    · exact alpha_part_151_6
    · exact alpha_part_151_7
    · exact alpha_part_151_8
    · exact alpha_part_151_9
    · exact alpha_part_151_10
    · exact alpha_part_151_11
    · exact alpha_part_151_12
    · exact alpha_part_151_13
    · exact alpha_part_151_14
    · exact alpha_part_151_15
    · exact alpha_part_151_16
    · exact alpha_part_151_17
    · exact alpha_part_151_18
    · exact alpha_part_151_19
    · exact alpha_part_151_20
    · exact alpha_part_151_21
    · exact alpha_part_151_22
    · exact alpha_part_151_23
    · exact alpha_part_151_24
    · exact alpha_part_151_25
    · exact alpha_part_151_26
    · exact alpha_part_151_27
    · exact alpha_part_151_28
    · exact alpha_part_151_29
    · exact alpha_part_151_30
    · exact alpha_part_151_31
    · exact alpha_part_151_32
    · exact alpha_part_151_33
    · exact alpha_part_151_34
    · exact alpha_part_151_35
    · exact alpha_part_151_36
    · exact alpha_part_151_37
    · exact alpha_part_151_38
    · exact alpha_part_151_39
    · exact alpha_part_151_40
    · exact alpha_part_151_41
    · exact alpha_part_151_42
    · exact alpha_part_151_43
    · exact alpha_part_151_44
    · exact alpha_part_151_45
    · exact alpha_part_151_46
    · exact alpha_part_151_47
    · exact alpha_part_151_48
    · exact alpha_part_151_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
