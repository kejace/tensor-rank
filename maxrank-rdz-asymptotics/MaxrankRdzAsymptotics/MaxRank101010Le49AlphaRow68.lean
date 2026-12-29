module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized68 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r0 col / rDen col % 65536) + 1282064526254560773850896 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r10 col / rDen col % 65536) + 1090793913461962923839616 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r20 col / rDen col % 65536) + 1261940895250334199166784 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r30 col / rDen col % 65536) + 1130250420096808856780332 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r40 col / rDen col % 65536) + 1285522143943220070662816 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r50 col / rDen col % 65536) + 1360476984391573866033508 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r60 col / rDen col % 65536) + 1235671648858035611711453 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r70 col / rDen col % 65536) + 1132348001282990904185248 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r80 col / rDen col % 65536) + 1302731885166516460525234 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r90 col / rDen col % 65536) + 1434747434952969169771544 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r100 col / rDen col % 65536) + 1238289447879712313765236 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r110 col / rDen col % 65536) + 1175747918968598472189436 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r120 col / rDen col % 65536) + 1302211946451037861698823 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r130 col / rDen col % 65536) + 1126915303720769213289176 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r140 col / rDen col % 65536) + 1208945550679401940069354 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r150 col / rDen col % 65536) + 1119615816911725570832776 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r160 col / rDen col % 65536) + 1282055170849265489865416 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r170 col / rDen col % 65536) + 1176182354662360769519488 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r180 col / rDen col % 65536) + 1173931928492809596367330 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r190 col / rDen col % 65536) + 1207972958197476513017560 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r200 col / rDen col % 65536) + 959777955261409682322769 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r210 col / rDen col % 65536) + 1210443181355917812659446 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r220 col / rDen col % 65536) + 1288712160610751095847810 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r230 col / rDen col % 65536) + 1210008791197117934410006 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r240 col / rDen col % 65536) + 1110535372755460201724080 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r250 col / rDen col % 65536) + 1111030044084513559236400 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r260 col / rDen col % 65536) + 1159421748881915233945840 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r270 col / rDen col % 65536) + 1222334789873822701477076 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r280 col / rDen col % 65536) + 1218899557513277312036893 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r290 col / rDen col % 65536) + 1025460430072967982925943 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r300 col / rDen col % 65536) + 1219077952604653494018983 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r310 col / rDen col % 65536) + 1365426911619871539144869 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r320 col / rDen col % 65536) + 1211042317267265044065186 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r330 col / rDen col % 65536) + 1068158005604374323554492 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r340 col / rDen col % 65536) + 1209674430234707758684623 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r350 col / rDen col % 65536) + 1148468866411506684352952 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r360 col / rDen col % 65536) + 1270703296369478985826627 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r370 col / rDen col % 65536) + 1210395577153540409402451 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r380 col / rDen col % 65536) + 1223100024416649276680899 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r390 col / rDen col % 65536) + 1184958651582609597170008 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r400 col / rDen col % 65536) + 1183190762861401999198096 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r410 col / rDen col % 65536) + 1198482765803581106542996 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r420 col / rDen col % 65536) + 1190131017214601744209876 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r430 col / rDen col % 65536) + 1151684280159345829595066 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r440 col / rDen col % 65536) + 1296673004281764050579395 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r450 col / rDen col % 65536) + 1324254829896452934018340 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r460 col / rDen col % 65536) + 987564245515511639533316 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r470 col / rDen col % 65536) + 1106558353372302047945262 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r480 col / rDen col % 65536) + 1326253280058643639410726 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176692335580762014443312337 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_68 (col : Nat) : specialized68 col = jrNat 68 col := by
  rfl

def alphaSpecial68 (b : Nat) : Nat :=
  sumNat (fun j => (specialized68 (20*b+j) - if 68 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_68 (b : Nat) : alphaPart 68 b = alphaSpecial68 b := by
  unfold alphaPart alphaSpecial68
  simp only [specialized_correct_68]

theorem alpha_part_68_0 : alphaPart 68 0 = 4875130290901762517223182 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_1 : alphaPart 68 1 = 6206825960724089973894685 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_2 : alphaPart 68 2 = 5551236584801133628024439 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_3 : alphaPart 68 3 = 5581735658028311393730242 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_4 : alphaPart 68 4 = 5656116689450216627737727 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_5 : alphaPart 68 5 = 5514126391258699170149313 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_6 : alphaPart 68 6 = 4881232634094130156109775 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_7 : alphaPart 68 7 = 5138982992730797456254898 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_8 : alphaPart 68 8 = 7146056687828974284963231 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_9 : alphaPart 68 9 = 4502240202392238788091816 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_10 : alphaPart 68 10 = 4756775869136057489535857 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_11 : alphaPart 68 11 = 5616971705172496109766667 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_12 : alphaPart 68 12 = 4713300130483755913576813 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_13 : alphaPart 68 13 = 3395322416127786987917857 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_14 : alphaPart 68 14 = 6048382984103754844092134 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_15 : alphaPart 68 15 = 5063023153742193797680788 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_16 : alphaPart 68 16 = 5080059385807161560159260 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_17 : alphaPart 68 17 = 5796307602576095111389427 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_18 : alphaPart 68 18 = 4842639994750707859685988 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_19 : alphaPart 68 19 = 5252155248591866088690070 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_20 : alphaPart 68 20 = 5737016007817689731490710 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_21 : alphaPart 68 21 = 5740710560935566984979480 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_22 : alphaPart 68 22 = 4113812977252197338569335 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_23 : alphaPart 68 23 = 3659040323270068880497276 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_24 : alphaPart 68 24 = 5246854900409883128322658 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_25 : alphaPart 68 25 = 5659464409539866238832899 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_26 : alphaPart 68 26 = 4593510956292569218672775 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_27 : alphaPart 68 27 = 5794025869677572108154351 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_28 : alphaPart 68 28 = 5093535416032088773417324 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_29 : alphaPart 68 29 = 6046961970856102281836148 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_30 : alphaPart 68 30 = 6768789893247796090343592 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_31 : alphaPart 68 31 = 4918683213447468121441256 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_32 : alphaPart 68 32 = 4892916971387191642906780 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_33 : alphaPart 68 33 = 7905467611510831681756380 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_34 : alphaPart 68 34 = 4803444852618257497502082 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_35 : alphaPart 68 35 = 4413606990798976426960559 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_36 : alphaPart 68 36 = 4118273231319111097802672 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_37 : alphaPart 68 37 = 4092922396448083643895231 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_38 : alphaPart 68 38 = 5464402946506506461120854 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_39 : alphaPart 68 39 = 5328656262302106722260141 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_40 : alphaPart 68 40 = 5709577857977546451622167 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_41 : alphaPart 68 41 = 5388653688139630205752218 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_42 : alphaPart 68 42 = 5912781570087929301994838 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_43 : alphaPart 68 43 = 4502716890053918525378705 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_44 : alphaPart 68 44 = 5134524757736974439705888 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_45 : alphaPart 68 45 = 5831066510587963256823242 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_46 : alphaPart 68 46 = 4103195929166616660533020 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_47 : alphaPart 68 47 = 5295790221096673981759962 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_48 : alphaPart 68 48 = 5146062975060536360156556 := by
  rw [alpha_special_eq_68]
  decide +kernel
theorem alpha_part_68_49 : alphaPart 68 49 = 6001996225526078383667427 := by
  rw [alpha_special_eq_68]
  decide +kernel

def alphaValues68 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4875130290901762517223182 else (if b < 2 then 6206825960724089973894685 else 5551236584801133628024439)) else (if b < 4 then 5581735658028311393730242 else (if b < 5 then 5656116689450216627737727 else 5514126391258699170149313))) else (if b < 9 then (if b < 7 then 4881232634094130156109775 else (if b < 8 then 5138982992730797456254898 else 7146056687828974284963231)) else (if b < 10 then 4502240202392238788091816 else (if b < 11 then 4756775869136057489535857 else 5616971705172496109766667)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4713300130483755913576813 else (if b < 14 then 3395322416127786987917857 else 6048382984103754844092134)) else (if b < 16 then 5063023153742193797680788 else (if b < 17 then 5080059385807161560159260 else 5796307602576095111389427))) else (if b < 21 then (if b < 19 then 4842639994750707859685988 else (if b < 20 then 5252155248591866088690070 else 5737016007817689731490710)) else (if b < 23 then (if b < 22 then 5740710560935566984979480 else 4113812977252197338569335) else (if b < 24 then 3659040323270068880497276 else 5246854900409883128322658))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5659464409539866238832899 else (if b < 27 then 4593510956292569218672775 else 5794025869677572108154351)) else (if b < 29 then 5093535416032088773417324 else (if b < 30 then 6046961970856102281836148 else 6768789893247796090343592))) else (if b < 34 then (if b < 32 then 4918683213447468121441256 else (if b < 33 then 4892916971387191642906780 else 7905467611510831681756380)) else (if b < 35 then 4803444852618257497502082 else (if b < 36 then 4413606990798976426960559 else 4118273231319111097802672)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4092922396448083643895231 else (if b < 39 then 5464402946506506461120854 else 5328656262302106722260141)) else (if b < 41 then 5709577857977546451622167 else (if b < 42 then 5388653688139630205752218 else 5912781570087929301994838))) else (if b < 46 then (if b < 44 then 4502716890053918525378705 else (if b < 45 then 5134524757736974439705888 else 5831066510587963256823242)) else (if b < 48 then (if b < 47 then 4103195929166616660533020 else 5295790221096673981759962) else (if b < 49 then 5146062975060536360156556 else 6001996225526078383667427))))))

theorem alpha_row_68 : alphaRow 68 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 68 380000000000000000000000000 alphaValues68
  · intro b
    fin_cases b
    · exact alpha_part_68_0
    · exact alpha_part_68_1
    · exact alpha_part_68_2
    · exact alpha_part_68_3
    · exact alpha_part_68_4
    · exact alpha_part_68_5
    · exact alpha_part_68_6
    · exact alpha_part_68_7
    · exact alpha_part_68_8
    · exact alpha_part_68_9
    · exact alpha_part_68_10
    · exact alpha_part_68_11
    · exact alpha_part_68_12
    · exact alpha_part_68_13
    · exact alpha_part_68_14
    · exact alpha_part_68_15
    · exact alpha_part_68_16
    · exact alpha_part_68_17
    · exact alpha_part_68_18
    · exact alpha_part_68_19
    · exact alpha_part_68_20
    · exact alpha_part_68_21
    · exact alpha_part_68_22
    · exact alpha_part_68_23
    · exact alpha_part_68_24
    · exact alpha_part_68_25
    · exact alpha_part_68_26
    · exact alpha_part_68_27
    · exact alpha_part_68_28
    · exact alpha_part_68_29
    · exact alpha_part_68_30
    · exact alpha_part_68_31
    · exact alpha_part_68_32
    · exact alpha_part_68_33
    · exact alpha_part_68_34
    · exact alpha_part_68_35
    · exact alpha_part_68_36
    · exact alpha_part_68_37
    · exact alpha_part_68_38
    · exact alpha_part_68_39
    · exact alpha_part_68_40
    · exact alpha_part_68_41
    · exact alpha_part_68_42
    · exact alpha_part_68_43
    · exact alpha_part_68_44
    · exact alpha_part_68_45
    · exact alpha_part_68_46
    · exact alpha_part_68_47
    · exact alpha_part_68_48
    · exact alpha_part_68_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
