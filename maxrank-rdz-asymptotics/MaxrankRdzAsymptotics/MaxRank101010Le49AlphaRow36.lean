module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized36 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178251619146743930392828066 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_36 (col : Nat) : specialized36 col = jrNat 36 col := by
  rfl

def alphaSpecial36 (b : Nat) : Nat :=
  sumNat (fun j => (specialized36 (20*b+j) - if 36 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_36 (b : Nat) : alphaPart 36 b = alphaSpecial36 b := by
  unfold alphaPart alphaSpecial36
  simp only [specialized_correct_36]

theorem alpha_part_36_0 : alphaPart 36 0 = 6816407131381656828463120 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_1 : alphaPart 36 1 = 3843464826563600562120628 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_2 : alphaPart 36 2 = 4332505207513097538494886 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_3 : alphaPart 36 3 = 5802002209743892590348076 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_4 : alphaPart 36 4 = 6869464129199328162691332 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_5 : alphaPart 36 5 = 5563918923136744174584825 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_6 : alphaPart 36 6 = 5572655124113009400452223 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_7 : alphaPart 36 7 = 5008385934178259116802523 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_8 : alphaPart 36 8 = 5956069893440840463733563 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_9 : alphaPart 36 9 = 4987881468404335837449486 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_10 : alphaPart 36 10 = 4531373199487076398054863 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_11 : alphaPart 36 11 = 4559905461008376871812555 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_12 : alphaPart 36 12 = 6043042466242546272475659 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_13 : alphaPart 36 13 = 5541774289421346816918687 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_14 : alphaPart 36 14 = 5439387412058504099406917 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_15 : alphaPart 36 15 = 5010961084428930595883938 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_16 : alphaPart 36 16 = 5758021798674805374674698 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_17 : alphaPart 36 17 = 5752427633000561643055637 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_18 : alphaPart 36 18 = 5996859799272220880821360 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_19 : alphaPart 36 19 = 6786640541487867339455254 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_20 : alphaPart 36 20 = 5990709825200612427891962 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_21 : alphaPart 36 21 = 4228233460089787969520586 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_22 : alphaPart 36 22 = 6323924248210121244446657 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_23 : alphaPart 36 23 = 7474652088467299373332388 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_24 : alphaPart 36 24 = 4570469332053393582516907 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_25 : alphaPart 36 25 = 5885254894606171573810336 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_26 : alphaPart 36 26 = 5579839132894918582684154 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_27 : alphaPart 36 27 = 6870925968087289444226273 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_28 : alphaPart 36 28 = 4731482992558945724243052 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_29 : alphaPart 36 29 = 5661817458110943889889694 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_30 : alphaPart 36 30 = 5307172487828910506489015 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_31 : alphaPart 36 31 = 4505661652041825886454162 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_32 : alphaPart 36 32 = 5317785282881312150598173 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_33 : alphaPart 36 33 = 4642803298387315454135049 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_34 : alphaPart 36 34 = 3420362655055674042529436 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_35 : alphaPart 36 35 = 6181402806917727977482794 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_36 : alphaPart 36 36 = 5880610583952059338880428 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_37 : alphaPart 36 37 = 5672992779883962168759355 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_38 : alphaPart 36 38 = 3578097132944027552670811 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_39 : alphaPart 36 39 = 4933562314836580674017161 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_40 : alphaPart 36 40 = 5876697967508322568283934 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_41 : alphaPart 36 41 = 6151361212038660734532720 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_42 : alphaPart 36 42 = 4788355925829348869269276 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_43 : alphaPart 36 43 = 4453628486073537927492687 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_44 : alphaPart 36 44 = 6251065300878757109767259 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_45 : alphaPart 36 45 = 5017829628011833583314063 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_46 : alphaPart 36 46 = 5030614710790073293149455 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_47 : alphaPart 36 47 = 6348501929562341345618809 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_48 : alphaPart 36 48 = 6056009981801032507336394 := by
  rw [alpha_special_eq_36]
  decide +kernel
theorem alpha_part_36_49 : alphaPart 36 49 = 4542147355720723280451815 := by
  rw [alpha_special_eq_36]
  decide +kernel

def alphaValues36 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6816407131381656828463120 else (if b < 2 then 3843464826563600562120628 else 4332505207513097538494886)) else (if b < 4 then 5802002209743892590348076 else (if b < 5 then 6869464129199328162691332 else 5563918923136744174584825))) else (if b < 9 then (if b < 7 then 5572655124113009400452223 else (if b < 8 then 5008385934178259116802523 else 5956069893440840463733563)) else (if b < 10 then 4987881468404335837449486 else (if b < 11 then 4531373199487076398054863 else 4559905461008376871812555)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6043042466242546272475659 else (if b < 14 then 5541774289421346816918687 else 5439387412058504099406917)) else (if b < 16 then 5010961084428930595883938 else (if b < 17 then 5758021798674805374674698 else 5752427633000561643055637))) else (if b < 21 then (if b < 19 then 5996859799272220880821360 else (if b < 20 then 6786640541487867339455254 else 5990709825200612427891962)) else (if b < 23 then (if b < 22 then 4228233460089787969520586 else 6323924248210121244446657) else (if b < 24 then 7474652088467299373332388 else 4570469332053393582516907))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5885254894606171573810336 else (if b < 27 then 5579839132894918582684154 else 6870925968087289444226273)) else (if b < 29 then 4731482992558945724243052 else (if b < 30 then 5661817458110943889889694 else 5307172487828910506489015))) else (if b < 34 then (if b < 32 then 4505661652041825886454162 else (if b < 33 then 5317785282881312150598173 else 4642803298387315454135049)) else (if b < 35 then 3420362655055674042529436 else (if b < 36 then 6181402806917727977482794 else 5880610583952059338880428)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5672992779883962168759355 else (if b < 39 then 3578097132944027552670811 else 4933562314836580674017161)) else (if b < 41 then 5876697967508322568283934 else (if b < 42 then 6151361212038660734532720 else 4788355925829348869269276))) else (if b < 46 then (if b < 44 then 4453628486073537927492687 else (if b < 45 then 6251065300878757109767259 else 5017829628011833583314063)) else (if b < 48 then (if b < 47 then 5030614710790073293149455 else 6348501929562341345618809) else (if b < 49 then 6056009981801032507336394 else 4542147355720723280451815))))))

theorem alpha_row_36 : alphaRow 36 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 36 380000000000000000000000000 alphaValues36
  · intro b
    fin_cases b
    · exact alpha_part_36_0
    · exact alpha_part_36_1
    · exact alpha_part_36_2
    · exact alpha_part_36_3
    · exact alpha_part_36_4
    · exact alpha_part_36_5
    · exact alpha_part_36_6
    · exact alpha_part_36_7
    · exact alpha_part_36_8
    · exact alpha_part_36_9
    · exact alpha_part_36_10
    · exact alpha_part_36_11
    · exact alpha_part_36_12
    · exact alpha_part_36_13
    · exact alpha_part_36_14
    · exact alpha_part_36_15
    · exact alpha_part_36_16
    · exact alpha_part_36_17
    · exact alpha_part_36_18
    · exact alpha_part_36_19
    · exact alpha_part_36_20
    · exact alpha_part_36_21
    · exact alpha_part_36_22
    · exact alpha_part_36_23
    · exact alpha_part_36_24
    · exact alpha_part_36_25
    · exact alpha_part_36_26
    · exact alpha_part_36_27
    · exact alpha_part_36_28
    · exact alpha_part_36_29
    · exact alpha_part_36_30
    · exact alpha_part_36_31
    · exact alpha_part_36_32
    · exact alpha_part_36_33
    · exact alpha_part_36_34
    · exact alpha_part_36_35
    · exact alpha_part_36_36
    · exact alpha_part_36_37
    · exact alpha_part_36_38
    · exact alpha_part_36_39
    · exact alpha_part_36_40
    · exact alpha_part_36_41
    · exact alpha_part_36_42
    · exact alpha_part_36_43
    · exact alpha_part_36_44
    · exact alpha_part_36_45
    · exact alpha_part_36_46
    · exact alpha_part_36_47
    · exact alpha_part_36_48
    · exact alpha_part_36_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
