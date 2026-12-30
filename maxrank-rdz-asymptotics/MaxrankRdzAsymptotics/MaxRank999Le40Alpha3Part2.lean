module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_95_0 : alphaPart 95 0 = 58950822807888796894825 := by decide +kernel
theorem alpha_part_95_1 : alphaPart 95 1 = 52307221995678826333082 := by decide +kernel
theorem alpha_part_95_2 : alphaPart 95 2 = 65716219017665813046757 := by decide +kernel
theorem alpha_part_95_3 : alphaPart 95 3 = 88892406990583175382745 := by decide +kernel
theorem alpha_part_95_4 : alphaPart 95 4 = 64538171490217921483301 := by decide +kernel
theorem alpha_part_95_5 : alphaPart 95 5 = 77350513277005025374035 := by decide +kernel
theorem alpha_part_95_6 : alphaPart 95 6 = 66500475279141683969440 := by decide +kernel
theorem alpha_part_95_7 : alphaPart 95 7 = 65247285666550288105071 := by decide +kernel
theorem alpha_part_95_8 : alphaPart 95 8 = 69957430830806906779250 := by decide +kernel
theorem alpha_part_95_9 : alphaPart 95 9 = 73775985121962399807796 := by decide +kernel
theorem alpha_part_95_10 : alphaPart 95 10 = 67041381470000851927167 := by decide +kernel
theorem alpha_part_95_11 : alphaPart 95 11 = 62180645472955253570843 := by decide +kernel
theorem alpha_part_95_12 : alphaPart 95 12 = 76179938363155804754884 := by decide +kernel
theorem alpha_part_95_13 : alphaPart 95 13 = 75352184883139782659384 := by decide +kernel
theorem alpha_part_95_14 : alphaPart 95 14 = 56760151108867262743774 := by decide +kernel
theorem alpha_part_95_15 : alphaPart 95 15 = 81183698837720448626070 := by decide +kernel
theorem alpha_part_95_16 : alphaPart 95 16 = 68430138006035059536820 := by decide +kernel
theorem alpha_part_95_17 : alphaPart 95 17 = 72863041061283463286159 := by decide +kernel
theorem alpha_part_95_18 : alphaPart 95 18 = 71733848546625705451199 := by decide +kernel
theorem alpha_part_95_19 : alphaPart 95 19 = 75194571180771751602229 := by decide +kernel
theorem alpha_part_95_20 : alphaPart 95 20 = 76542488699891812087125 := by decide +kernel
theorem alpha_part_95_21 : alphaPart 95 21 = 75880985038874452342348 := by decide +kernel
theorem alpha_part_95_22 : alphaPart 95 22 = 81520220101267260835837 := by decide +kernel
theorem alpha_part_95_23 : alphaPart 95 23 = 71068063582997436520132 := by decide +kernel
theorem alpha_part_95_24 : alphaPart 95 24 = 75372056226298784703246 := by decide +kernel
theorem alpha_part_95_25 : alphaPart 95 25 = 87386289311597847361940 := by decide +kernel
theorem alpha_part_95_26 : alphaPart 95 26 = 73335838921041519486388 := by decide +kernel

theorem alpha_row_95 : alphaRow 95 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_95_0, alpha_part_95_1, alpha_part_95_2, alpha_part_95_3, alpha_part_95_4, alpha_part_95_5, alpha_part_95_6, alpha_part_95_7, alpha_part_95_8, alpha_part_95_9, alpha_part_95_10, alpha_part_95_11, alpha_part_95_12, alpha_part_95_13, alpha_part_95_14, alpha_part_95_15, alpha_part_95_16, alpha_part_95_17, alpha_part_95_18, alpha_part_95_19, alpha_part_95_20, alpha_part_95_21, alpha_part_95_22, alpha_part_95_23, alpha_part_95_24, alpha_part_95_25, alpha_part_95_26]
  decide +kernel

theorem alpha_part_96_0 : alphaPart 96 0 = 59687573583456076922032 := by decide +kernel
theorem alpha_part_96_1 : alphaPart 96 1 = 67431533302542771367333 := by decide +kernel
theorem alpha_part_96_2 : alphaPart 96 2 = 63536317651435828874500 := by decide +kernel
theorem alpha_part_96_3 : alphaPart 96 3 = 57862813913320466469430 := by decide +kernel
theorem alpha_part_96_4 : alphaPart 96 4 = 75336660351670688948588 := by decide +kernel
theorem alpha_part_96_5 : alphaPart 96 5 = 82396915072559012987983 := by decide +kernel
theorem alpha_part_96_6 : alphaPart 96 6 = 62320856827762798349006 := by decide +kernel
theorem alpha_part_96_7 : alphaPart 96 7 = 64782535085878593259363 := by decide +kernel
theorem alpha_part_96_8 : alphaPart 96 8 = 72833467252792100302215 := by decide +kernel
theorem alpha_part_96_9 : alphaPart 96 9 = 74617882996480013251977 := by decide +kernel
theorem alpha_part_96_10 : alphaPart 96 10 = 68069344911217820674177 := by decide +kernel
theorem alpha_part_96_11 : alphaPart 96 11 = 62889419987841553309054 := by decide +kernel
theorem alpha_part_96_12 : alphaPart 96 12 = 75083454135121716172031 := by decide +kernel
theorem alpha_part_96_13 : alphaPart 96 13 = 60988197267934304539344 := by decide +kernel
theorem alpha_part_96_14 : alphaPart 96 14 = 77729825205130072634560 := by decide +kernel
theorem alpha_part_96_15 : alphaPart 96 15 = 60000525524452091491803 := by decide +kernel
theorem alpha_part_96_16 : alphaPart 96 16 = 50942828462454959809565 := by decide +kernel
theorem alpha_part_96_17 : alphaPart 96 17 = 77934222239347765894796 := by decide +kernel
theorem alpha_part_96_18 : alphaPart 96 18 = 62409275338900674850527 := by decide +kernel
theorem alpha_part_96_19 : alphaPart 96 19 = 79113398622230564633245 := by decide +kernel
theorem alpha_part_96_20 : alphaPart 96 20 = 86250665848494925314512 := by decide +kernel
theorem alpha_part_96_21 : alphaPart 96 21 = 47563757884331458875689 := by decide +kernel
theorem alpha_part_96_22 : alphaPart 96 22 = 57836501100222897116331 := by decide +kernel
theorem alpha_part_96_23 : alphaPart 96 23 = 61565660642314342324642 := by decide +kernel
theorem alpha_part_96_24 : alphaPart 96 24 = 55750426026014818326424 := by decide +kernel
theorem alpha_part_96_25 : alphaPart 96 25 = 66862902978134181541184 := by decide +kernel
theorem alpha_part_96_26 : alphaPart 96 26 = 71519825637460570067092 := by decide +kernel

theorem alpha_row_96 : alphaRow 96 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_96_0, alpha_part_96_1, alpha_part_96_2, alpha_part_96_3, alpha_part_96_4, alpha_part_96_5, alpha_part_96_6, alpha_part_96_7, alpha_part_96_8, alpha_part_96_9, alpha_part_96_10, alpha_part_96_11, alpha_part_96_12, alpha_part_96_13, alpha_part_96_14, alpha_part_96_15, alpha_part_96_16, alpha_part_96_17, alpha_part_96_18, alpha_part_96_19, alpha_part_96_20, alpha_part_96_21, alpha_part_96_22, alpha_part_96_23, alpha_part_96_24, alpha_part_96_25, alpha_part_96_26]
  decide +kernel

theorem alpha_part_97_0 : alphaPart 97 0 = 66872254663273144554796 := by decide +kernel
theorem alpha_part_97_1 : alphaPart 97 1 = 57134995443530944386064 := by decide +kernel
theorem alpha_part_97_2 : alphaPart 97 2 = 55308395651659011312677 := by decide +kernel
theorem alpha_part_97_3 : alphaPart 97 3 = 60105703916780686931751 := by decide +kernel
theorem alpha_part_97_4 : alphaPart 97 4 = 70461611768193161465710 := by decide +kernel
theorem alpha_part_97_5 : alphaPart 97 5 = 73605799599201926794374 := by decide +kernel
theorem alpha_part_97_6 : alphaPart 97 6 = 82510531038507737962782 := by decide +kernel
theorem alpha_part_97_7 : alphaPart 97 7 = 64570140244992702015382 := by decide +kernel
theorem alpha_part_97_8 : alphaPart 97 8 = 73032701666418365684284 := by decide +kernel
theorem alpha_part_97_9 : alphaPart 97 9 = 78682396842269487193021 := by decide +kernel
theorem alpha_part_97_10 : alphaPart 97 10 = 71833014531818662782845 := by decide +kernel
theorem alpha_part_97_11 : alphaPart 97 11 = 84929482985021918558877 := by decide +kernel
theorem alpha_part_97_12 : alphaPart 97 12 = 70961831213949700621860 := by decide +kernel
theorem alpha_part_97_13 : alphaPart 97 13 = 78093213545494609957449 := by decide +kernel
theorem alpha_part_97_14 : alphaPart 97 14 = 70758343214615135572381 := by decide +kernel
theorem alpha_part_97_15 : alphaPart 97 15 = 72447079462206576671499 := by decide +kernel
theorem alpha_part_97_16 : alphaPart 97 16 = 59353449331871681026500 := by decide +kernel
theorem alpha_part_97_17 : alphaPart 97 17 = 68805543842633622366533 := by decide +kernel
theorem alpha_part_97_18 : alphaPart 97 18 = 75507871272176294950424 := by decide +kernel
theorem alpha_part_97_19 : alphaPart 97 19 = 70557463681591996136428 := by decide +kernel
theorem alpha_part_97_20 : alphaPart 97 20 = 54816313986883725165818 := by decide +kernel
theorem alpha_part_97_21 : alphaPart 97 21 = 59952589467962154810416 := by decide +kernel
theorem alpha_part_97_22 : alphaPart 97 22 = 75217072917974012757860 := by decide +kernel
theorem alpha_part_97_23 : alphaPart 97 23 = 66863019416647564532484 := by decide +kernel
theorem alpha_part_97_24 : alphaPart 97 24 = 50721982072699958565676 := by decide +kernel
theorem alpha_part_97_25 : alphaPart 97 25 = 48115013335572006033385 := by decide +kernel
theorem alpha_part_97_26 : alphaPart 97 26 = 50000014216990701782496 := by decide +kernel

theorem alpha_row_97 : alphaRow 97 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_97_0, alpha_part_97_1, alpha_part_97_2, alpha_part_97_3, alpha_part_97_4, alpha_part_97_5, alpha_part_97_6, alpha_part_97_7, alpha_part_97_8, alpha_part_97_9, alpha_part_97_10, alpha_part_97_11, alpha_part_97_12, alpha_part_97_13, alpha_part_97_14, alpha_part_97_15, alpha_part_97_16, alpha_part_97_17, alpha_part_97_18, alpha_part_97_19, alpha_part_97_20, alpha_part_97_21, alpha_part_97_22, alpha_part_97_23, alpha_part_97_24, alpha_part_97_25, alpha_part_97_26]
  decide +kernel

theorem alpha_part_98_0 : alphaPart 98 0 = 64597207928375460299315 := by decide +kernel
theorem alpha_part_98_1 : alphaPart 98 1 = 77662388103559621203542 := by decide +kernel
theorem alpha_part_98_2 : alphaPart 98 2 = 71639704871005397990125 := by decide +kernel
theorem alpha_part_98_3 : alphaPart 98 3 = 80906170293803194355419 := by decide +kernel
theorem alpha_part_98_4 : alphaPart 98 4 = 86189516154175239751235 := by decide +kernel
theorem alpha_part_98_5 : alphaPart 98 5 = 76078175180462888549684 := by decide +kernel
theorem alpha_part_98_6 : alphaPart 98 6 = 65586337267714928224801 := by decide +kernel
theorem alpha_part_98_7 : alphaPart 98 7 = 84515387606408256708298 := by decide +kernel
theorem alpha_part_98_8 : alphaPart 98 8 = 88001535935078158316112 := by decide +kernel
theorem alpha_part_98_9 : alphaPart 98 9 = 64993025622706300033068 := by decide +kernel
theorem alpha_part_98_10 : alphaPart 98 10 = 81832737091605768956859 := by decide +kernel
theorem alpha_part_98_11 : alphaPart 98 11 = 69380653686056437083316 := by decide +kernel
theorem alpha_part_98_12 : alphaPart 98 12 = 60520294224411852209438 := by decide +kernel
theorem alpha_part_98_13 : alphaPart 98 13 = 89776003063242931782619 := by decide +kernel
theorem alpha_part_98_14 : alphaPart 98 14 = 80260899768886666588641 := by decide +kernel
theorem alpha_part_98_15 : alphaPart 98 15 = 75826593086792507687808 := by decide +kernel
theorem alpha_part_98_16 : alphaPart 98 16 = 63505225385061231312711 := by decide +kernel
theorem alpha_part_98_17 : alphaPart 98 17 = 77952966120248548873477 := by decide +kernel
theorem alpha_part_98_18 : alphaPart 98 18 = 56799226505627695794065 := by decide +kernel
theorem alpha_part_98_19 : alphaPart 98 19 = 63369684896508501502269 := by decide +kernel
theorem alpha_part_98_20 : alphaPart 98 20 = 91343401116499895781926 := by decide +kernel
theorem alpha_part_98_21 : alphaPart 98 21 = 74169709615064328046286 := by decide +kernel
theorem alpha_part_98_22 : alphaPart 98 22 = 73357022854904980819030 := by decide +kernel
theorem alpha_part_98_23 : alphaPart 98 23 = 71973634758114821029174 := by decide +kernel
theorem alpha_part_98_24 : alphaPart 98 24 = 64097398007747482645048 := by decide +kernel
theorem alpha_part_98_25 : alphaPart 98 25 = 79550680478077082008353 := by decide +kernel
theorem alpha_part_98_26 : alphaPart 98 26 = 91741808732927610574808 := by decide +kernel

theorem alpha_row_98 : alphaRow 98 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_98_0, alpha_part_98_1, alpha_part_98_2, alpha_part_98_3, alpha_part_98_4, alpha_part_98_5, alpha_part_98_6, alpha_part_98_7, alpha_part_98_8, alpha_part_98_9, alpha_part_98_10, alpha_part_98_11, alpha_part_98_12, alpha_part_98_13, alpha_part_98_14, alpha_part_98_15, alpha_part_98_16, alpha_part_98_17, alpha_part_98_18, alpha_part_98_19, alpha_part_98_20, alpha_part_98_21, alpha_part_98_22, alpha_part_98_23, alpha_part_98_24, alpha_part_98_25, alpha_part_98_26]
  decide +kernel

theorem alpha_part_99_0 : alphaPart 99 0 = 82984411968214661615819 := by decide +kernel
theorem alpha_part_99_1 : alphaPart 99 1 = 76591096745335674731711 := by decide +kernel
theorem alpha_part_99_2 : alphaPart 99 2 = 74858725924212885687002 := by decide +kernel
theorem alpha_part_99_3 : alphaPart 99 3 = 76564421774618874807119 := by decide +kernel
theorem alpha_part_99_4 : alphaPart 99 4 = 95473563906586464444975 := by decide +kernel
theorem alpha_part_99_5 : alphaPart 99 5 = 75956514614431281050580 := by decide +kernel
theorem alpha_part_99_6 : alphaPart 99 6 = 77072448464099411539388 := by decide +kernel
theorem alpha_part_99_7 : alphaPart 99 7 = 74445621945754364196806 := by decide +kernel
theorem alpha_part_99_8 : alphaPart 99 8 = 80466080453357239774966 := by decide +kernel
theorem alpha_part_99_9 : alphaPart 99 9 = 86565400050127610841399 := by decide +kernel
theorem alpha_part_99_10 : alphaPart 99 10 = 81651353737576563678243 := by decide +kernel
theorem alpha_part_99_11 : alphaPart 99 11 = 78663454000898732852360 := by decide +kernel
theorem alpha_part_99_12 : alphaPart 99 12 = 87951346998224703696390 := by decide +kernel
theorem alpha_part_99_13 : alphaPart 99 13 = 94933590993278324344281 := by decide +kernel
theorem alpha_part_99_14 : alphaPart 99 14 = 91614351539957887721433 := by decide +kernel
theorem alpha_part_99_15 : alphaPart 99 15 = 77302831224157721419772 := by decide +kernel
theorem alpha_part_99_16 : alphaPart 99 16 = 100069160147150359347004 := by decide +kernel
theorem alpha_part_99_17 : alphaPart 99 17 = 61669160218047639541761 := by decide +kernel
theorem alpha_part_99_18 : alphaPart 99 18 = 109395890152435915367368 := by decide +kernel
theorem alpha_part_99_19 : alphaPart 99 19 = 95023984149071911155188 := by decide +kernel
theorem alpha_part_99_20 : alphaPart 99 20 = 68615148928605900129536 := by decide +kernel
theorem alpha_part_99_21 : alphaPart 99 21 = 75357674385997438674848 := by decide +kernel
theorem alpha_part_99_22 : alphaPart 99 22 = 75904799386105671297155 := by decide +kernel
theorem alpha_part_99_23 : alphaPart 99 23 = 74469551838241474334381 := by decide +kernel
theorem alpha_part_99_24 : alphaPart 99 24 = 57803067428030009885858 := by decide +kernel
theorem alpha_part_99_25 : alphaPart 99 25 = 85510317113672294474425 := by decide +kernel
theorem alpha_part_99_26 : alphaPart 99 26 = 72439335950474424118139 := by decide +kernel

theorem alpha_row_99 : alphaRow 99 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_99_0, alpha_part_99_1, alpha_part_99_2, alpha_part_99_3, alpha_part_99_4, alpha_part_99_5, alpha_part_99_6, alpha_part_99_7, alpha_part_99_8, alpha_part_99_9, alpha_part_99_10, alpha_part_99_11, alpha_part_99_12, alpha_part_99_13, alpha_part_99_14, alpha_part_99_15, alpha_part_99_16, alpha_part_99_17, alpha_part_99_18, alpha_part_99_19, alpha_part_99_20, alpha_part_99_21, alpha_part_99_22, alpha_part_99_23, alpha_part_99_24, alpha_part_99_25, alpha_part_99_26]
  decide +kernel

theorem alpha_part_100_0 : alphaPart 100 0 = 76084956476751140782846 := by decide +kernel
theorem alpha_part_100_1 : alphaPart 100 1 = 97484646002484761807681 := by decide +kernel
theorem alpha_part_100_2 : alphaPart 100 2 = 86636264440906022250432 := by decide +kernel
theorem alpha_part_100_3 : alphaPart 100 3 = 95064516487392094201057 := by decide +kernel
theorem alpha_part_100_4 : alphaPart 100 4 = 81639405200549243766449 := by decide +kernel
theorem alpha_part_100_5 : alphaPart 100 5 = 91658640810309237670702 := by decide +kernel
theorem alpha_part_100_6 : alphaPart 100 6 = 70258954196081992277694 := by decide +kernel
theorem alpha_part_100_7 : alphaPart 100 7 = 93385011555369835994773 := by decide +kernel
theorem alpha_part_100_8 : alphaPart 100 8 = 76105589749258161418804 := by decide +kernel
theorem alpha_part_100_9 : alphaPart 100 9 = 91446970295397252865332 := by decide +kernel
theorem alpha_part_100_10 : alphaPart 100 10 = 75739396650203849974358 := by decide +kernel
theorem alpha_part_100_11 : alphaPart 100 11 = 88572562766975917636823 := by decide +kernel
theorem alpha_part_100_12 : alphaPart 100 12 = 87662593379439360807976 := by decide +kernel
theorem alpha_part_100_13 : alphaPart 100 13 = 90761075774971917747346 := by decide +kernel
theorem alpha_part_100_14 : alphaPart 100 14 = 77910836919670379242327 := by decide +kernel
theorem alpha_part_100_15 : alphaPart 100 15 = 88420971762564150645997 := by decide +kernel
theorem alpha_part_100_16 : alphaPart 100 16 = 92503000616577205905195 := by decide +kernel
theorem alpha_part_100_17 : alphaPart 100 17 = 78366186042225919714047 := by decide +kernel
theorem alpha_part_100_18 : alphaPart 100 18 = 75189398328993226040323 := by decide +kernel
theorem alpha_part_100_19 : alphaPart 100 19 = 83874845581326183478140 := by decide +kernel
theorem alpha_part_100_20 : alphaPart 100 20 = 70572614460474838705391 := by decide +kernel
theorem alpha_part_100_21 : alphaPart 100 21 = 71967575447258914442921 := by decide +kernel
theorem alpha_part_100_22 : alphaPart 100 22 = 67848864400263182402707 := by decide +kernel
theorem alpha_part_100_23 : alphaPart 100 23 = 83721299759769369131099 := by decide +kernel
theorem alpha_part_100_24 : alphaPart 100 24 = 99096314074347003858909 := by decide +kernel
theorem alpha_part_100_25 : alphaPart 100 25 = 66691585600907522616941 := by decide +kernel
theorem alpha_part_100_26 : alphaPart 100 26 = 97536385443046137271344 := by decide +kernel

theorem alpha_row_100 : alphaRow 100 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_100_0, alpha_part_100_1, alpha_part_100_2, alpha_part_100_3, alpha_part_100_4, alpha_part_100_5, alpha_part_100_6, alpha_part_100_7, alpha_part_100_8, alpha_part_100_9, alpha_part_100_10, alpha_part_100_11, alpha_part_100_12, alpha_part_100_13, alpha_part_100_14, alpha_part_100_15, alpha_part_100_16, alpha_part_100_17, alpha_part_100_18, alpha_part_100_19, alpha_part_100_20, alpha_part_100_21, alpha_part_100_22, alpha_part_100_23, alpha_part_100_24, alpha_part_100_25, alpha_part_100_26]
  decide +kernel

theorem alpha_part_101_0 : alphaPart 101 0 = 80014302139881968287481 := by decide +kernel
theorem alpha_part_101_1 : alphaPart 101 1 = 113013762945678713851311 := by decide +kernel
theorem alpha_part_101_2 : alphaPart 101 2 = 101940103961943041179172 := by decide +kernel
theorem alpha_part_101_3 : alphaPart 101 3 = 69583639350067351859963 := by decide +kernel
theorem alpha_part_101_4 : alphaPart 101 4 = 88094518377218576406447 := by decide +kernel
theorem alpha_part_101_5 : alphaPart 101 5 = 82340787805423304174153 := by decide +kernel
theorem alpha_part_101_6 : alphaPart 101 6 = 61559177801541363633085 := by decide +kernel
theorem alpha_part_101_7 : alphaPart 101 7 = 102926531522095222712838 := by decide +kernel
theorem alpha_part_101_8 : alphaPart 101 8 = 70162587687802654288834 := by decide +kernel
theorem alpha_part_101_9 : alphaPart 101 9 = 80142853933626703550118 := by decide +kernel
theorem alpha_part_101_10 : alphaPart 101 10 = 62485500539757496556694 := by decide +kernel
theorem alpha_part_101_11 : alphaPart 101 11 = 79470971892341617455222 := by decide +kernel
theorem alpha_part_101_12 : alphaPart 101 12 = 84034083460635464671249 := by decide +kernel
theorem alpha_part_101_13 : alphaPart 101 13 = 59443943615340641098229 := by decide +kernel
theorem alpha_part_101_14 : alphaPart 101 14 = 68879710031844870760533 := by decide +kernel
theorem alpha_part_101_15 : alphaPart 101 15 = 101441368639060843060580 := by decide +kernel
theorem alpha_part_101_16 : alphaPart 101 16 = 63974221940472886560927 := by decide +kernel
theorem alpha_part_101_17 : alphaPart 101 17 = 66692074652155323641354 := by decide +kernel
theorem alpha_part_101_18 : alphaPart 101 18 = 67498327080744643033936 := by decide +kernel
theorem alpha_part_101_19 : alphaPart 101 19 = 90924786957899597579498 := by decide +kernel
theorem alpha_part_101_20 : alphaPart 101 20 = 79916281584809214427689 := by decide +kernel
theorem alpha_part_101_21 : alphaPart 101 21 = 75548597020375417255072 := by decide +kernel
theorem alpha_part_101_22 : alphaPart 101 22 = 87373961966568039353544 := by decide +kernel
theorem alpha_part_101_23 : alphaPart 101 23 = 94389082646789533512950 := by decide +kernel
theorem alpha_part_101_24 : alphaPart 101 24 = 80447454582828394203739 := by decide +kernel
theorem alpha_part_101_25 : alphaPart 101 25 = 93954447061860200352398 := by decide +kernel
theorem alpha_part_101_26 : alphaPart 101 26 = 102352141613523701805855 := by decide +kernel

theorem alpha_row_101 : alphaRow 101 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_101_0, alpha_part_101_1, alpha_part_101_2, alpha_part_101_3, alpha_part_101_4, alpha_part_101_5, alpha_part_101_6, alpha_part_101_7, alpha_part_101_8, alpha_part_101_9, alpha_part_101_10, alpha_part_101_11, alpha_part_101_12, alpha_part_101_13, alpha_part_101_14, alpha_part_101_15, alpha_part_101_16, alpha_part_101_17, alpha_part_101_18, alpha_part_101_19, alpha_part_101_20, alpha_part_101_21, alpha_part_101_22, alpha_part_101_23, alpha_part_101_24, alpha_part_101_25, alpha_part_101_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
