module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized180 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177560808697298232832760894 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_180 (col : Nat) : specialized180 col = jrNat 180 col := by
  rfl

def alphaSpecial180 (b : Nat) : Nat :=
  sumNat (fun j => (specialized180 (20*b+j) - if 180 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_180 (b : Nat) : alphaPart 180 b = alphaSpecial180 b := by
  unfold alphaPart alphaSpecial180
  simp only [specialized_correct_180]

theorem alpha_part_180_0 : alphaPart 180 0 = 7372614784579506074189634 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_1 : alphaPart 180 1 = 5644126627970030468797347 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_2 : alphaPart 180 2 = 7120828811299753752443915 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_3 : alphaPart 180 3 = 7446247460053720690367096 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_4 : alphaPart 180 4 = 4282699507974769329785600 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_5 : alphaPart 180 5 = 4285597360209059489069723 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_6 : alphaPart 180 6 = 4412344658325629876790397 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_7 : alphaPart 180 7 = 5816659457050129384951797 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_8 : alphaPart 180 8 = 5856014456623805293863517 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_9 : alphaPart 180 9 = 5468446909650910530500332 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_10 : alphaPart 180 10 = 5886379585906290346487173 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_11 : alphaPart 180 11 = 7063224750313416166110916 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_12 : alphaPart 180 12 = 4832272508742179514244950 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_13 : alphaPart 180 13 = 5470418632856963250450775 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_14 : alphaPart 180 14 = 5052450663893110218607647 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_15 : alphaPart 180 15 = 6699045954000728080383709 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_16 : alphaPart 180 16 = 8223985145506683961880741 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_17 : alphaPart 180 17 = 7623490195414906061605875 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_18 : alphaPart 180 18 = 6726259934983415459026779 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_19 : alphaPart 180 19 = 6732888818848715056846601 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_20 : alphaPart 180 20 = 7034520392510757958196002 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_21 : alphaPart 180 21 = 6129515798033065022610541 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_22 : alphaPart 180 22 = 7098166935176472423767013 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_23 : alphaPart 180 23 = 5731672527194905934198264 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_24 : alphaPart 180 24 = 5529155915932038810027889 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_25 : alphaPart 180 25 = 4580006621043464366898371 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_26 : alphaPart 180 26 = 5537543672595856599876849 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_27 : alphaPart 180 27 = 5206510973474898888321035 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_28 : alphaPart 180 28 = 5494827795307227050788364 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_29 : alphaPart 180 29 = 5276083736954878719266040 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_30 : alphaPart 180 30 = 4576381651439394952148561 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_31 : alphaPart 180 31 = 5019342142648148951916854 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_32 : alphaPart 180 32 = 3969032455457830664786887 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_33 : alphaPart 180 33 = 7358035120297198526838827 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_34 : alphaPart 180 34 = 5906632629514737068053219 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_35 : alphaPart 180 35 = 7545383113305242054378795 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_36 : alphaPart 180 36 = 6823811558872769390387066 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_37 : alphaPart 180 37 = 7173861512951399708909583 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_38 : alphaPart 180 38 = 6651265489911996279621261 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_39 : alphaPart 180 39 = 5627422590835686451540909 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_40 : alphaPart 180 40 = 6575952983450788252853512 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_41 : alphaPart 180 41 = 7232144845223942983885704 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_42 : alphaPart 180 42 = 5965328654333500530940005 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_43 : alphaPart 180 43 = 4706889179848484837764436 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_44 : alphaPart 180 44 = 6952321569913150937309477 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_45 : alphaPart 180 45 = 7842755735635883519742424 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_46 : alphaPart 180 46 = 5924973835922667472779616 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_47 : alphaPart 180 47 = 7182171333249136347891346 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_48 : alphaPart 180 48 = 7269492916644410810658217 := by
  rw [alpha_special_eq_180]
  decide +kernel
theorem alpha_part_180_49 : alphaPart 180 49 = 4946733166056197906546689 := by
  rw [alpha_special_eq_180]
  decide +kernel

def alphaValues180 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7372614784579506074189634 else (if b < 2 then 5644126627970030468797347 else 7120828811299753752443915)) else (if b < 4 then 7446247460053720690367096 else (if b < 5 then 4282699507974769329785600 else 4285597360209059489069723))) else (if b < 9 then (if b < 7 then 4412344658325629876790397 else (if b < 8 then 5816659457050129384951797 else 5856014456623805293863517)) else (if b < 10 then 5468446909650910530500332 else (if b < 11 then 5886379585906290346487173 else 7063224750313416166110916)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4832272508742179514244950 else (if b < 14 then 5470418632856963250450775 else 5052450663893110218607647)) else (if b < 16 then 6699045954000728080383709 else (if b < 17 then 8223985145506683961880741 else 7623490195414906061605875))) else (if b < 21 then (if b < 19 then 6726259934983415459026779 else (if b < 20 then 6732888818848715056846601 else 7034520392510757958196002)) else (if b < 23 then (if b < 22 then 6129515798033065022610541 else 7098166935176472423767013) else (if b < 24 then 5731672527194905934198264 else 5529155915932038810027889))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4580006621043464366898371 else (if b < 27 then 5537543672595856599876849 else 5206510973474898888321035)) else (if b < 29 then 5494827795307227050788364 else (if b < 30 then 5276083736954878719266040 else 4576381651439394952148561))) else (if b < 34 then (if b < 32 then 5019342142648148951916854 else (if b < 33 then 3969032455457830664786887 else 7358035120297198526838827)) else (if b < 35 then 5906632629514737068053219 else (if b < 36 then 7545383113305242054378795 else 6823811558872769390387066)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7173861512951399708909583 else (if b < 39 then 6651265489911996279621261 else 5627422590835686451540909)) else (if b < 41 then 6575952983450788252853512 else (if b < 42 then 7232144845223942983885704 else 5965328654333500530940005))) else (if b < 46 then (if b < 44 then 4706889179848484837764436 else (if b < 45 then 6952321569913150937309477 else 7842755735635883519742424)) else (if b < 48 then (if b < 47 then 5924973835922667472779616 else 7182171333249136347891346) else (if b < 49 then 7269492916644410810658217 else 4946733166056197906546689))))))

theorem alpha_row_180 : alphaRow 180 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 180 380000000000000000000000000 alphaValues180
  · intro b
    fin_cases b
    · exact alpha_part_180_0
    · exact alpha_part_180_1
    · exact alpha_part_180_2
    · exact alpha_part_180_3
    · exact alpha_part_180_4
    · exact alpha_part_180_5
    · exact alpha_part_180_6
    · exact alpha_part_180_7
    · exact alpha_part_180_8
    · exact alpha_part_180_9
    · exact alpha_part_180_10
    · exact alpha_part_180_11
    · exact alpha_part_180_12
    · exact alpha_part_180_13
    · exact alpha_part_180_14
    · exact alpha_part_180_15
    · exact alpha_part_180_16
    · exact alpha_part_180_17
    · exact alpha_part_180_18
    · exact alpha_part_180_19
    · exact alpha_part_180_20
    · exact alpha_part_180_21
    · exact alpha_part_180_22
    · exact alpha_part_180_23
    · exact alpha_part_180_24
    · exact alpha_part_180_25
    · exact alpha_part_180_26
    · exact alpha_part_180_27
    · exact alpha_part_180_28
    · exact alpha_part_180_29
    · exact alpha_part_180_30
    · exact alpha_part_180_31
    · exact alpha_part_180_32
    · exact alpha_part_180_33
    · exact alpha_part_180_34
    · exact alpha_part_180_35
    · exact alpha_part_180_36
    · exact alpha_part_180_37
    · exact alpha_part_180_38
    · exact alpha_part_180_39
    · exact alpha_part_180_40
    · exact alpha_part_180_41
    · exact alpha_part_180_42
    · exact alpha_part_180_43
    · exact alpha_part_180_44
    · exact alpha_part_180_45
    · exact alpha_part_180_46
    · exact alpha_part_180_47
    · exact alpha_part_180_48
    · exact alpha_part_180_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
