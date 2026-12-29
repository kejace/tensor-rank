module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized193 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1255398895633453605295234 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r983 col / rDen col % 65536))) + (1217293175028508562287348 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r993 col / rDen col % 65536))) + (1266283704122153359252600 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1003 col / rDen col % 65536))) + (1244952806369842218159760 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1013 col / rDen col % 65536))) + (1214099577904946581001901 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1023 col / rDen col % 65536))) + (1242012095155194348559249 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1033 col / rDen col % 65536))) + (1037619142673406980912327 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1043 col / rDen col % 65536))) + (858796033530724002289531 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1053 col / rDen col % 65536))) + (1190526085431885985071382 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1063 col / rDen col % 65536))) + (1252663793637099576176110 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1073 col / rDen col % 65536))) + (1114946721512185736100316 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1083 col / rDen col % 65536))) + (1223628942676058196656907 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1093 col / rDen col % 65536))) + (1162616353562153719601166 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1103 col / rDen col % 65536))) + (792028043772274189454760 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1113 col / rDen col % 65536))) + (1167327969714291354819637 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1123 col / rDen col % 65536))) + (1054789561628863157108462 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1133 col / rDen col % 65536))) + (1210586064338835197038144 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1143 col / rDen col % 65536))) + (1178824263852227627083692 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1153 col / rDen col % 65536))) + (1207877787249548458649308 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1163 col / rDen col % 65536))) + (1244085310626941890998166 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1173 col / rDen col % 65536))) + (1143969494301582835990963 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1183 col / rDen col % 65536))) + (1205219328258864167733078 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1193 col / rDen col % 65536))) + (1221494292462361592780984 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1203 col / rDen col % 65536))) + (1164734882520976772009158 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1213 col / rDen col % 65536))) + (1214874110121778089623814 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1223 col / rDen col % 65536))) + (1661341877160278117301071 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1233 col / rDen col % 65536))) + (1132006791587585818622031 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1243 col / rDen col % 65536))) + (1264271796100010397245062 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1253 col / rDen col % 65536))) + (1139938278174610023043714 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1263 col / rDen col % 65536))) + (1234196393392842845374517 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1273 col / rDen col % 65536))) + (1247994773398441605504224 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1283 col / rDen col % 65536))) + (1261097336783458332958588 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1293 col / rDen col % 65536))) + (1197162005950441825286764 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1303 col / rDen col % 65536))) + (1231928571983673728435591 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1313 col / rDen col % 65536))) + (1220348190591435432614236 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1323 col / rDen col % 65536))) + (1068852384841819914746551 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1333 col / rDen col % 65536))) + (1190749486943705033519040 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1343 col / rDen col % 65536))) + (1201736299468623636019415 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1353 col / rDen col % 65536))) + (1197396940666152207037312 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1363 col / rDen col % 65536))) + (1231895835950009305051981 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1373 col / rDen col % 65536))) + (968271429785195891757480 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1383 col / rDen col % 65536))) + (1204861157584848702232204 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1393 col / rDen col % 65536))) + (1208236634611241822241412 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1403 col / rDen col % 65536))) + (1270438083463401819462934 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1413 col / rDen col % 65536))) + (1199318342381079478357362 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1423 col / rDen col % 65536))) + (1305116295914773461573290 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1433 col / rDen col % 65536))) + (1197515365166706477481574 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1443 col / rDen col % 65536))) + (1589083713650469351720966 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1453 col / rDen col % 65536))) + (1301635598841438891112272 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175971069322536640693256943 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_193 (col : Nat) : specialized193 col = jrNat 193 col := by
  rfl

def alphaSpecial193 (b : Nat) : Nat :=
  sumNat (fun j => (specialized193 (20*b+j) - if 193 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_193 (b : Nat) : alphaPart 193 b = alphaSpecial193 b := by
  unfold alphaPart alphaSpecial193
  simp only [specialized_correct_193]

theorem alpha_part_193_0 : alphaPart 193 0 = 6812336516749806042046784 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_1 : alphaPart 193 1 = 5346568337856667741092061 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_2 : alphaPart 193 2 = 4807902030739707377477521 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_3 : alphaPart 193 3 = 6989262532128453589090280 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_4 : alphaPart 193 4 = 6938598405353388154685396 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_5 : alphaPart 193 5 = 5126270433518254609766286 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_6 : alphaPart 193 6 = 8080825363180457809368405 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_7 : alphaPart 193 7 = 6672213313997441561321962 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_8 : alphaPart 193 8 = 4284984035903906594471921 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_9 : alphaPart 193 9 = 6103409652427311196305584 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_10 : alphaPart 193 10 = 5161676880936623585849436 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_11 : alphaPart 193 11 = 5351524281100552673616044 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_12 : alphaPart 193 12 = 4529870444983002403165392 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_13 : alphaPart 193 13 = 5116233501112590558824339 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_14 : alphaPart 193 14 = 5250913446585303864562948 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_15 : alphaPart 193 15 = 5594589590250986563490950 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_16 : alphaPart 193 16 = 5540891391550168513269946 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_17 : alphaPart 193 17 = 4840667128173331426544542 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_18 : alphaPart 193 18 = 5358343578072421026439620 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_19 : alphaPart 193 19 = 3337280266177606448732845 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_20 : alphaPart 193 20 = 5723610973391355087298815 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_21 : alphaPart 193 21 = 5216288571404685514280982 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_22 : alphaPart 193 22 = 5253754892526713554733055 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_23 : alphaPart 193 23 = 6030431781403044022670120 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_24 : alphaPart 193 24 = 5935548697024665732948213 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_25 : alphaPart 193 25 = 5773518904387422539377944 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_26 : alphaPart 193 26 = 5448403913259565910898522 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_27 : alphaPart 193 27 = 5815915464663739421035394 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_28 : alphaPart 193 28 = 6420023280889859537955065 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_29 : alphaPart 193 29 = 7245400362225768085626318 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_30 : alphaPart 193 30 = 4954585098203669901543486 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_31 : alphaPart 193 31 = 6394242832592817925747716 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_32 : alphaPart 193 32 = 5815580337851086506535513 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_33 : alphaPart 193 33 = 6818150993113989486092190 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_34 : alphaPart 193 34 = 5804814390075833054443252 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_35 : alphaPart 193 35 = 5535807190604472632212103 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_36 : alphaPart 193 36 = 6021110109692210729386293 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_37 : alphaPart 193 37 = 4084125018123813700735465 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_38 : alphaPart 193 38 = 6589871907173424678871114 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_39 : alphaPart 193 39 = 5243431149296214996483609 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_40 : alphaPart 193 40 = 5073101093798190822961436 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_41 : alphaPart 193 41 = 6556187333308471252610935 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_42 : alphaPart 193 42 = 5090491969371182757184997 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_43 : alphaPart 193 43 = 5639974647722019929840426 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_44 : alphaPart 193 44 = 6237804276180608143950312 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_45 : alphaPart 193 45 = 5765808643433169865960189 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_46 : alphaPart 193 46 = 4998311520888938235976819 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_47 : alphaPart 193 47 = 5368283046561583960674945 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_48 : alphaPart 193 48 = 6307712212967205059517902 := by
  rw [alpha_special_eq_193]
  decide +kernel
theorem alpha_part_193_49 : alphaPart 193 49 = 7092524526850953661393174 := by
  rw [alpha_special_eq_193]
  decide +kernel

def alphaValues193 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6812336516749806042046784 else (if b < 2 then 5346568337856667741092061 else 4807902030739707377477521)) else (if b < 4 then 6989262532128453589090280 else (if b < 5 then 6938598405353388154685396 else 5126270433518254609766286))) else (if b < 9 then (if b < 7 then 8080825363180457809368405 else (if b < 8 then 6672213313997441561321962 else 4284984035903906594471921)) else (if b < 10 then 6103409652427311196305584 else (if b < 11 then 5161676880936623585849436 else 5351524281100552673616044)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4529870444983002403165392 else (if b < 14 then 5116233501112590558824339 else 5250913446585303864562948)) else (if b < 16 then 5594589590250986563490950 else (if b < 17 then 5540891391550168513269946 else 4840667128173331426544542))) else (if b < 21 then (if b < 19 then 5358343578072421026439620 else (if b < 20 then 3337280266177606448732845 else 5723610973391355087298815)) else (if b < 23 then (if b < 22 then 5216288571404685514280982 else 5253754892526713554733055) else (if b < 24 then 6030431781403044022670120 else 5935548697024665732948213))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5773518904387422539377944 else (if b < 27 then 5448403913259565910898522 else 5815915464663739421035394)) else (if b < 29 then 6420023280889859537955065 else (if b < 30 then 7245400362225768085626318 else 4954585098203669901543486))) else (if b < 34 then (if b < 32 then 6394242832592817925747716 else (if b < 33 then 5815580337851086506535513 else 6818150993113989486092190)) else (if b < 35 then 5804814390075833054443252 else (if b < 36 then 5535807190604472632212103 else 6021110109692210729386293)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4084125018123813700735465 else (if b < 39 then 6589871907173424678871114 else 5243431149296214996483609)) else (if b < 41 then 5073101093798190822961436 else (if b < 42 then 6556187333308471252610935 else 5090491969371182757184997))) else (if b < 46 then (if b < 44 then 5639974647722019929840426 else (if b < 45 then 6237804276180608143950312 else 5765808643433169865960189)) else (if b < 48 then (if b < 47 then 4998311520888938235976819 else 5368283046561583960674945) else (if b < 49 then 6307712212967205059517902 else 7092524526850953661393174))))))

theorem alpha_row_193 : alphaRow 193 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 193 380000000000000000000000000 alphaValues193
  · intro b
    fin_cases b
    · exact alpha_part_193_0
    · exact alpha_part_193_1
    · exact alpha_part_193_2
    · exact alpha_part_193_3
    · exact alpha_part_193_4
    · exact alpha_part_193_5
    · exact alpha_part_193_6
    · exact alpha_part_193_7
    · exact alpha_part_193_8
    · exact alpha_part_193_9
    · exact alpha_part_193_10
    · exact alpha_part_193_11
    · exact alpha_part_193_12
    · exact alpha_part_193_13
    · exact alpha_part_193_14
    · exact alpha_part_193_15
    · exact alpha_part_193_16
    · exact alpha_part_193_17
    · exact alpha_part_193_18
    · exact alpha_part_193_19
    · exact alpha_part_193_20
    · exact alpha_part_193_21
    · exact alpha_part_193_22
    · exact alpha_part_193_23
    · exact alpha_part_193_24
    · exact alpha_part_193_25
    · exact alpha_part_193_26
    · exact alpha_part_193_27
    · exact alpha_part_193_28
    · exact alpha_part_193_29
    · exact alpha_part_193_30
    · exact alpha_part_193_31
    · exact alpha_part_193_32
    · exact alpha_part_193_33
    · exact alpha_part_193_34
    · exact alpha_part_193_35
    · exact alpha_part_193_36
    · exact alpha_part_193_37
    · exact alpha_part_193_38
    · exact alpha_part_193_39
    · exact alpha_part_193_40
    · exact alpha_part_193_41
    · exact alpha_part_193_42
    · exact alpha_part_193_43
    · exact alpha_part_193_44
    · exact alpha_part_193_45
    · exact alpha_part_193_46
    · exact alpha_part_193_47
    · exact alpha_part_193_48
    · exact alpha_part_193_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
