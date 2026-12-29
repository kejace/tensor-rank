module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized150 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1231273212570628142573272 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r980 col / rDen col % 65536))) + (1147281519188393142183292 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r990 col / rDen col % 65536))) + (1195309154374412762038171 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1000 col / rDen col % 65536))) + (1251673268872075887520594 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1010 col / rDen col % 65536))) + (1202012513726515218685916 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1020 col / rDen col % 65536))) + (1191904928889169091903301 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1030 col / rDen col % 65536))) + (1168110873473065262110353 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1040 col / rDen col % 65536))) + (1178742132755341167675338 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1050 col / rDen col % 65536))) + (1156289437990523526380381 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1060 col / rDen col % 65536))) + (1210093443765515655225600 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1070 col / rDen col % 65536))) + (1316310864127065014683976 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1080 col / rDen col % 65536))) + (1174719941869472061243016 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1090 col / rDen col % 65536))) + (1213803104688171827804886 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1100 col / rDen col % 65536))) + (1187213961556990600001549 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1110 col / rDen col % 65536))) + (1269442952162796819115120 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1120 col / rDen col % 65536))) + (1219601564354629762741880 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1130 col / rDen col % 65536))) + (1220059439108427015033502 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1140 col / rDen col % 65536))) + (1205614120849112789026692 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1150 col / rDen col % 65536))) + (1268194904118645862916176 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1160 col / rDen col % 65536))) + (1234629286784505818810080 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1170 col / rDen col % 65536))) + (1174961998609646846816201 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1180 col / rDen col % 65536))) + (1260273457027710320472758 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1190 col / rDen col % 65536))) + (1116905881192594445510109 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1200 col / rDen col % 65536))) + (1169102794801259744311712 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1210 col / rDen col % 65536))) + (1200961068443608143448567 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1220 col / rDen col % 65536))) + (1228427731729564031976484 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1230 col / rDen col % 65536))) + (1257680370442110658775256 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1240 col / rDen col % 65536))) + (1170261766106016814229458 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1250 col / rDen col % 65536))) + (1345876257443476042699861 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1260 col / rDen col % 65536))) + (1200125658534154271274338 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1270 col / rDen col % 65536))) + (1193969534748967082511770 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1280 col / rDen col % 65536))) + (1204901649370284282995048 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1290 col / rDen col % 65536))) + (1343345572221644941172290 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1300 col / rDen col % 65536))) + (1250788144691525917360874 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1310 col / rDen col % 65536))) + (1287672821543978344862756 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1320 col / rDen col % 65536))) + (1285107189691148395529376 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1330 col / rDen col % 65536))) + (1189654904465448519686144 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1340 col / rDen col % 65536))) + (1045919294373231867170277 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1350 col / rDen col % 65536))) + (1475206717123345599322399 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1360 col / rDen col % 65536))) + (1020650871194405561475520 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1370 col / rDen col % 65536))) + (1172299655010158293837068 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1380 col / rDen col % 65536))) + (1220074294003379060121984 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1390 col / rDen col % 65536))) + (1249173145733818653478898 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1400 col / rDen col % 65536))) + (1215768062250540572207836 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1410 col / rDen col % 65536))) + (1209152388330382345125103 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1420 col / rDen col % 65536))) + (1055787992848680149392885 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1430 col / rDen col % 65536))) + (1154934666336388994845555 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1440 col / rDen col % 65536))) + (1232808555613774322956077 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1450 col / rDen col % 65536))) + (1184849379304044275109698 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178287209734222705884329370 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_150 (col : Nat) : specialized150 col = jrNat 150 col := by
  rfl

def alphaSpecial150 (b : Nat) : Nat :=
  sumNat (fun j => (specialized150 (20*b+j) - if 150 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_150 (b : Nat) : alphaPart 150 b = alphaSpecial150 b := by
  unfold alphaPart alphaSpecial150
  simp only [specialized_correct_150]

theorem alpha_part_150_0 : alphaPart 150 0 = 4038215161118848883735674 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_1 : alphaPart 150 1 = 5850834901912442366087455 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_2 : alphaPart 150 2 = 4574245438387750414403510 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_3 : alphaPart 150 3 = 6722541733512038223218002 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_4 : alphaPart 150 4 = 5048329251816592661908895 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_5 : alphaPart 150 5 = 4590718633180080920606282 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_6 : alphaPart 150 6 = 4634728447471941546725082 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_7 : alphaPart 150 7 = 6322893664584884461356227 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_8 : alphaPart 150 8 = 5093197266034583613330165 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_9 : alphaPart 150 9 = 5545078446252316246316390 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_10 : alphaPart 150 10 = 4923792799131507689269906 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_11 : alphaPart 150 11 = 4483619857805426394364976 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_12 : alphaPart 150 12 = 4792317927764369594953097 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_13 : alphaPart 150 13 = 5813186014978655742260672 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_14 : alphaPart 150 14 = 5500088310460699350164099 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_15 : alphaPart 150 15 = 4564762254535873615797430 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_16 : alphaPart 150 16 = 5509420657727170809859971 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_17 : alphaPart 150 17 = 4941549044477135858784768 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_18 : alphaPart 150 18 = 4052411640058688315579280 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_19 : alphaPart 150 19 = 4812801613148114206310147 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_20 : alphaPart 150 20 = 4255211689414079269882232 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_21 : alphaPart 150 21 = 4053706691568874597992970 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_22 : alphaPart 150 22 = 6058773926260301523574651 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_23 : alphaPart 150 23 = 4449494672313426558944621 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_24 : alphaPart 150 24 = 5542435306731834514888361 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_25 : alphaPart 150 25 = 6385689282367282640529515 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_26 : alphaPart 150 26 = 3990040854113215403321066 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_27 : alphaPart 150 27 = 5068266694245288655271756 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_28 : alphaPart 150 28 = 5185834427243040049034047 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_29 : alphaPart 150 29 = 5056548510982789445253755 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_30 : alphaPart 150 30 = 5272862565580820504709001 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_31 : alphaPart 150 31 = 3299483459702766732348437 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_32 : alphaPart 150 32 = 5792441486453147791731387 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_33 : alphaPart 150 33 = 5204648383285730194515465 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_34 : alphaPart 150 34 = 5636808789501855916404567 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_35 : alphaPart 150 35 = 4684485044433325825312924 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_36 : alphaPart 150 36 = 6387620367587650947193950 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_37 : alphaPart 150 37 = 6133911625109515210000066 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_38 : alphaPart 150 38 = 4901209473437514522874816 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_39 : alphaPart 150 39 = 4629349876151903087987553 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_40 : alphaPart 150 40 = 4261600489457436428115923 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_41 : alphaPart 150 41 = 5060313335671128294228957 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_42 : alphaPart 150 42 = 5243763123223360455118023 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_43 : alphaPart 150 43 = 5235816096356895132632517 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_44 : alphaPart 150 44 = 5180623265874639165499430 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_45 : alphaPart 150 45 = 4910627424340025464360518 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_46 : alphaPart 150 46 = 5519450954018982967795743 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_47 : alphaPart 150 47 = 4720850782348966315169693 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_48 : alphaPart 150 48 = 6141983773227987919301653 := by
  rw [alpha_special_eq_150]
  decide +kernel
theorem alpha_part_150_49 : alphaPart 150 49 = 5359260267010299553181890 := by
  rw [alpha_special_eq_150]
  decide +kernel

def alphaValues150 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4038215161118848883735674 else (if b < 2 then 5850834901912442366087455 else 4574245438387750414403510)) else (if b < 4 then 6722541733512038223218002 else (if b < 5 then 5048329251816592661908895 else 4590718633180080920606282))) else (if b < 9 then (if b < 7 then 4634728447471941546725082 else (if b < 8 then 6322893664584884461356227 else 5093197266034583613330165)) else (if b < 10 then 5545078446252316246316390 else (if b < 11 then 4923792799131507689269906 else 4483619857805426394364976)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4792317927764369594953097 else (if b < 14 then 5813186014978655742260672 else 5500088310460699350164099)) else (if b < 16 then 4564762254535873615797430 else (if b < 17 then 5509420657727170809859971 else 4941549044477135858784768))) else (if b < 21 then (if b < 19 then 4052411640058688315579280 else (if b < 20 then 4812801613148114206310147 else 4255211689414079269882232)) else (if b < 23 then (if b < 22 then 4053706691568874597992970 else 6058773926260301523574651) else (if b < 24 then 4449494672313426558944621 else 5542435306731834514888361))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6385689282367282640529515 else (if b < 27 then 3990040854113215403321066 else 5068266694245288655271756)) else (if b < 29 then 5185834427243040049034047 else (if b < 30 then 5056548510982789445253755 else 5272862565580820504709001))) else (if b < 34 then (if b < 32 then 3299483459702766732348437 else (if b < 33 then 5792441486453147791731387 else 5204648383285730194515465)) else (if b < 35 then 5636808789501855916404567 else (if b < 36 then 4684485044433325825312924 else 6387620367587650947193950)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6133911625109515210000066 else (if b < 39 then 4901209473437514522874816 else 4629349876151903087987553)) else (if b < 41 then 4261600489457436428115923 else (if b < 42 then 5060313335671128294228957 else 5243763123223360455118023))) else (if b < 46 then (if b < 44 then 5235816096356895132632517 else (if b < 45 then 5180623265874639165499430 else 4910627424340025464360518)) else (if b < 48 then (if b < 47 then 5519450954018982967795743 else 4720850782348966315169693) else (if b < 49 then 6141983773227987919301653 else 5359260267010299553181890))))))

theorem alpha_row_150 : alphaRow 150 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 150 380000000000000000000000000 alphaValues150
  · intro b
    fin_cases b
    · exact alpha_part_150_0
    · exact alpha_part_150_1
    · exact alpha_part_150_2
    · exact alpha_part_150_3
    · exact alpha_part_150_4
    · exact alpha_part_150_5
    · exact alpha_part_150_6
    · exact alpha_part_150_7
    · exact alpha_part_150_8
    · exact alpha_part_150_9
    · exact alpha_part_150_10
    · exact alpha_part_150_11
    · exact alpha_part_150_12
    · exact alpha_part_150_13
    · exact alpha_part_150_14
    · exact alpha_part_150_15
    · exact alpha_part_150_16
    · exact alpha_part_150_17
    · exact alpha_part_150_18
    · exact alpha_part_150_19
    · exact alpha_part_150_20
    · exact alpha_part_150_21
    · exact alpha_part_150_22
    · exact alpha_part_150_23
    · exact alpha_part_150_24
    · exact alpha_part_150_25
    · exact alpha_part_150_26
    · exact alpha_part_150_27
    · exact alpha_part_150_28
    · exact alpha_part_150_29
    · exact alpha_part_150_30
    · exact alpha_part_150_31
    · exact alpha_part_150_32
    · exact alpha_part_150_33
    · exact alpha_part_150_34
    · exact alpha_part_150_35
    · exact alpha_part_150_36
    · exact alpha_part_150_37
    · exact alpha_part_150_38
    · exact alpha_part_150_39
    · exact alpha_part_150_40
    · exact alpha_part_150_41
    · exact alpha_part_150_42
    · exact alpha_part_150_43
    · exact alpha_part_150_44
    · exact alpha_part_150_45
    · exact alpha_part_150_46
    · exact alpha_part_150_47
    · exact alpha_part_150_48
    · exact alpha_part_150_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
