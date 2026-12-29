module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized639 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r6 col / rDen col % 65536) + 1056417762958009449462182 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r16 col / rDen col % 65536) + 1380664286338763720713296 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r26 col / rDen col % 65536) + 1189274767923627428575531 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r36 col / rDen col % 65536) + 1486633029532191398903990 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r46 col / rDen col % 65536) + 1052044937343087259435516 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r56 col / rDen col % 65536) + 1360004743228496941994134 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r66 col / rDen col % 65536) + 1199110186954249164636830 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r76 col / rDen col % 65536) + 1203424479021681992646814 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r86 col / rDen col % 65536) + 1021409853613717466209136 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r96 col / rDen col % 65536) + 1199244776189358246578246 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r106 col / rDen col % 65536) + 1202777673659508323262876 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r116 col / rDen col % 65536) + 1136761389351666341711316 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r126 col / rDen col % 65536) + 1137786956361135291411956 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r136 col / rDen col % 65536) + 1239238119125461815870415 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r146 col / rDen col % 65536) + 1270971817893875671165951 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r156 col / rDen col % 65536) + 1201981277497024321327536 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r166 col / rDen col % 65536) + 1134593434624255087023148 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r176 col / rDen col % 65536) + 1255184129192449691705024 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r186 col / rDen col % 65536) + 1204341238233064850438551 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r196 col / rDen col % 65536) + 1226089774784050863676672 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r206 col / rDen col % 65536) + 1221326596001831226975673 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r216 col / rDen col % 65536) + 1181932598596474567850300 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r226 col / rDen col % 65536) + 1205685558884329472555800 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r236 col / rDen col % 65536) + 1135174851456145420613198 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r246 col / rDen col % 65536) + 1237477560430619045967790 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r256 col / rDen col % 65536) + 1190914253352725716152316 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r266 col / rDen col % 65536) + 1204705643874385106464933 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r276 col / rDen col % 65536) + 1194133853357684689970226 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r286 col / rDen col % 65536) + 1194677468174627613620455 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r296 col / rDen col % 65536) + 1175294176723256516716570 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r306 col / rDen col % 65536) + 1234961652399979609263516 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r316 col / rDen col % 65536) + 1346533954045194284652580 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r326 col / rDen col % 65536) + 1197857095242020615119768 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r336 col / rDen col % 65536) + 1475107073577299418955766 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r346 col / rDen col % 65536) + 1087183528222020263250835 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r356 col / rDen col % 65536) + 1252049427960362112334720 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r366 col / rDen col % 65536) + 1034431855280806489362352 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r376 col / rDen col % 65536) + 1205496286705844125654216 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r386 col / rDen col % 65536) + 1296321347694961359590710 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r396 col / rDen col % 65536) + 1134259851402643009469848 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r406 col / rDen col % 65536) + 1210564484219648973094222 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r416 col / rDen col % 65536) + 1251041885520506211093715 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r426 col / rDen col % 65536) + 1196536204495710382899676 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r436 col / rDen col % 65536) + 1242827980650073345759756 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r446 col / rDen col % 65536) + 1035575532196208626293888 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r456 col / rDen col % 65536) + 1197625029414183832564466 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r466 col / rDen col % 65536) + 1201774899385196097734496 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r476 col / rDen col % 65536) + 1303585990847344535353851 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r486 col / rDen col % 65536) + 1206396717137641338792370 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178665013006256675092288385 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_639 (col : Nat) : specialized639 col = jrNat 639 col := by
  rfl

def alphaSpecial639 (b : Nat) : Nat :=
  sumNat (fun j => (specialized639 (20*b+j) - if 639 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_639 (b : Nat) : alphaPart 639 b = alphaSpecial639 b := by
  unfold alphaPart alphaSpecial639
  simp only [specialized_correct_639]

theorem alpha_part_639_0 : alphaPart 639 0 = 4490379297539850417208606 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_1 : alphaPart 639 1 = 4400442701888618961134493 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_2 : alphaPart 639 2 = 6496608681423127075443885 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_3 : alphaPart 639 3 = 5271223446196834014747121 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_4 : alphaPart 639 4 = 5487233847764050217646132 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_5 : alphaPart 639 5 = 4863086308487135209829374 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_6 : alphaPart 639 6 = 3851499786303899611221165 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_7 : alphaPart 639 7 = 5765005084139439977768733 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_8 : alphaPart 639 8 = 4642262338855397457467720 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_9 : alphaPart 639 9 = 7546560230765897912625000 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_10 : alphaPart 639 10 = 4793545632186775359467733 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_11 : alphaPart 639 11 = 5597822553823599780613527 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_12 : alphaPart 639 12 = 5952228433791639991272161 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_13 : alphaPart 639 13 = 4992811848227382622992068 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_14 : alphaPart 639 14 = 6543627141565078599262856 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_15 : alphaPart 639 15 = 6074079498005104816249576 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_16 : alphaPart 639 16 = 5358010783189828935083957 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_17 : alphaPart 639 17 = 5486355712025164239147936 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_18 : alphaPart 639 18 = 4756946684484936314394863 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_19 : alphaPart 639 19 = 5610846568224773671266253 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_20 : alphaPart 639 20 = 3395729334692521906710794 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_21 : alphaPart 639 21 = 6073724976069145065496923 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_22 : alphaPart 639 22 = 6300871968477770454449028 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_23 : alphaPart 639 23 = 4907873639070789247421550 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_24 : alphaPart 639 24 = 5914348550730303962170896 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_25 : alphaPart 639 25 = 6180349830968498833750389 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_26 : alphaPart 639 26 = 4506535542099912937680361 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_27 : alphaPart 639 27 = 7422543739783511483961873 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_28 : alphaPart 639 28 = 5338002743469908162967590 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_29 : alphaPart 639 29 = 5755377137125935758126891 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_30 : alphaPart 639 30 = 4813721123262785468674819 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_31 : alphaPart 639 31 = 5139757764548242318469000 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_32 : alphaPart 639 32 = 5539992865560626552594392 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_33 : alphaPart 639 33 = 6743959629522477198336702 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_34 : alphaPart 639 34 = 7150783367478534462654439 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_35 : alphaPart 639 35 = 4846507122437500294289465 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_36 : alphaPart 639 36 = 4307214010168801094242372 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_37 : alphaPart 639 37 = 4745202626773848772214350 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_38 : alphaPart 639 38 = 4370334155484853618788013 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_39 : alphaPart 639 39 = 4486358905696943271601602 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_40 : alphaPart 639 40 = 7271514936298644030816414 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_41 : alphaPart 639 41 = 5569198354440314223585496 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_42 : alphaPart 639 42 = 5286173100047378655021491 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_43 : alphaPart 639 43 = 5554217366742857733572525 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_44 : alphaPart 639 44 = 6256836883786978905430742 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_45 : alphaPart 639 45 = 7038757861371521909645504 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_46 : alphaPart 639 46 = 5787698477890857048142995 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_47 : alphaPart 639 47 = 4847223863770330462069309 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_48 : alphaPart 639 48 = 6484227266060176876247093 := by
  rw [alpha_special_eq_639]
  decide +kernel
theorem alpha_part_639_49 : alphaPart 639 49 = 5259791724655577063659156 := by
  rw [alpha_special_eq_639]
  decide +kernel

def alphaValues639 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4490379297539850417208606 else (if b < 2 then 4400442701888618961134493 else 6496608681423127075443885)) else (if b < 4 then 5271223446196834014747121 else (if b < 5 then 5487233847764050217646132 else 4863086308487135209829374))) else (if b < 9 then (if b < 7 then 3851499786303899611221165 else (if b < 8 then 5765005084139439977768733 else 4642262338855397457467720)) else (if b < 10 then 7546560230765897912625000 else (if b < 11 then 4793545632186775359467733 else 5597822553823599780613527)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5952228433791639991272161 else (if b < 14 then 4992811848227382622992068 else 6543627141565078599262856)) else (if b < 16 then 6074079498005104816249576 else (if b < 17 then 5358010783189828935083957 else 5486355712025164239147936))) else (if b < 21 then (if b < 19 then 4756946684484936314394863 else (if b < 20 then 5610846568224773671266253 else 3395729334692521906710794)) else (if b < 23 then (if b < 22 then 6073724976069145065496923 else 6300871968477770454449028) else (if b < 24 then 4907873639070789247421550 else 5914348550730303962170896))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6180349830968498833750389 else (if b < 27 then 4506535542099912937680361 else 7422543739783511483961873)) else (if b < 29 then 5338002743469908162967590 else (if b < 30 then 5755377137125935758126891 else 4813721123262785468674819))) else (if b < 34 then (if b < 32 then 5139757764548242318469000 else (if b < 33 then 5539992865560626552594392 else 6743959629522477198336702)) else (if b < 35 then 7150783367478534462654439 else (if b < 36 then 4846507122437500294289465 else 4307214010168801094242372)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4745202626773848772214350 else (if b < 39 then 4370334155484853618788013 else 4486358905696943271601602)) else (if b < 41 then 7271514936298644030816414 else (if b < 42 then 5569198354440314223585496 else 5286173100047378655021491))) else (if b < 46 then (if b < 44 then 5554217366742857733572525 else (if b < 45 then 6256836883786978905430742 else 7038757861371521909645504)) else (if b < 48 then (if b < 47 then 5787698477890857048142995 else 4847223863770330462069309) else (if b < 49 then 6484227266060176876247093 else 5259791724655577063659156))))))

theorem alpha_row_639 : alphaRow 639 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 639 380000000000000000000000000 alphaValues639
  · intro b
    fin_cases b
    · exact alpha_part_639_0
    · exact alpha_part_639_1
    · exact alpha_part_639_2
    · exact alpha_part_639_3
    · exact alpha_part_639_4
    · exact alpha_part_639_5
    · exact alpha_part_639_6
    · exact alpha_part_639_7
    · exact alpha_part_639_8
    · exact alpha_part_639_9
    · exact alpha_part_639_10
    · exact alpha_part_639_11
    · exact alpha_part_639_12
    · exact alpha_part_639_13
    · exact alpha_part_639_14
    · exact alpha_part_639_15
    · exact alpha_part_639_16
    · exact alpha_part_639_17
    · exact alpha_part_639_18
    · exact alpha_part_639_19
    · exact alpha_part_639_20
    · exact alpha_part_639_21
    · exact alpha_part_639_22
    · exact alpha_part_639_23
    · exact alpha_part_639_24
    · exact alpha_part_639_25
    · exact alpha_part_639_26
    · exact alpha_part_639_27
    · exact alpha_part_639_28
    · exact alpha_part_639_29
    · exact alpha_part_639_30
    · exact alpha_part_639_31
    · exact alpha_part_639_32
    · exact alpha_part_639_33
    · exact alpha_part_639_34
    · exact alpha_part_639_35
    · exact alpha_part_639_36
    · exact alpha_part_639_37
    · exact alpha_part_639_38
    · exact alpha_part_639_39
    · exact alpha_part_639_40
    · exact alpha_part_639_41
    · exact alpha_part_639_42
    · exact alpha_part_639_43
    · exact alpha_part_639_44
    · exact alpha_part_639_45
    · exact alpha_part_639_46
    · exact alpha_part_639_47
    · exact alpha_part_639_48
    · exact alpha_part_639_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
