module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_7_0 : alphaPart 7 0 = 82431806668371036901893 := by decide +kernel
theorem alpha_part_7_1 : alphaPart 7 1 = 64424548500423946885212 := by decide +kernel
theorem alpha_part_7_2 : alphaPart 7 2 = 64287061535680645879416 := by decide +kernel
theorem alpha_part_7_3 : alphaPart 7 3 = 78037038756419030161693 := by decide +kernel
theorem alpha_part_7_4 : alphaPart 7 4 = 83143268719069161322691 := by decide +kernel
theorem alpha_part_7_5 : alphaPart 7 5 = 80463720673364878040995 := by decide +kernel
theorem alpha_part_7_6 : alphaPart 7 6 = 97837556405700494469197 := by decide +kernel
theorem alpha_part_7_7 : alphaPart 7 7 = 46296180975924592621436 := by decide +kernel
theorem alpha_part_7_8 : alphaPart 7 8 = 83592558101882964069259 := by decide +kernel
theorem alpha_part_7_9 : alphaPart 7 9 = 62663104047861565010660 := by decide +kernel
theorem alpha_part_7_10 : alphaPart 7 10 = 58329970592185996221976 := by decide +kernel
theorem alpha_part_7_11 : alphaPart 7 11 = 72833763974136822902701 := by decide +kernel
theorem alpha_part_7_12 : alphaPart 7 12 = 72499773333637881475928 := by decide +kernel
theorem alpha_part_7_13 : alphaPart 7 13 = 80017558976797970285151 := by decide +kernel
theorem alpha_part_7_14 : alphaPart 7 14 = 75280052507706238913791 := by decide +kernel
theorem alpha_part_7_15 : alphaPart 7 15 = 53748320490553345462807 := by decide +kernel
theorem alpha_part_7_16 : alphaPart 7 16 = 82247637000289394002085 := by decide +kernel
theorem alpha_part_7_17 : alphaPart 7 17 = 71410545227952932278218 := by decide +kernel
theorem alpha_part_7_18 : alphaPart 7 18 = 76761050046819835753462 := by decide +kernel
theorem alpha_part_7_19 : alphaPart 7 19 = 97366318628071531927337 := by decide +kernel
theorem alpha_part_7_20 : alphaPart 7 20 = 75617951846383299561722 := by decide +kernel
theorem alpha_part_7_21 : alphaPart 7 21 = 71231114639037777991842 := by decide +kernel
theorem alpha_part_7_22 : alphaPart 7 22 = 60455743173297193103381 := by decide +kernel
theorem alpha_part_7_23 : alphaPart 7 23 = 76556404306284618271677 := by decide +kernel
theorem alpha_part_7_24 : alphaPart 7 24 = 76618628815343247185825 := by decide +kernel
theorem alpha_part_7_25 : alphaPart 7 25 = 85587989318173248726172 := by decide +kernel
theorem alpha_part_7_26 : alphaPart 7 26 = 66475336754837911160504 := by decide +kernel

theorem alpha_row_7 : alphaRow 7 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_7_0, alpha_part_7_1, alpha_part_7_2, alpha_part_7_3, alpha_part_7_4, alpha_part_7_5, alpha_part_7_6, alpha_part_7_7, alpha_part_7_8, alpha_part_7_9, alpha_part_7_10, alpha_part_7_11, alpha_part_7_12, alpha_part_7_13, alpha_part_7_14, alpha_part_7_15, alpha_part_7_16, alpha_part_7_17, alpha_part_7_18, alpha_part_7_19, alpha_part_7_20, alpha_part_7_21, alpha_part_7_22, alpha_part_7_23, alpha_part_7_24, alpha_part_7_25, alpha_part_7_26]
  decide +kernel

theorem alpha_part_8_0 : alphaPart 8 0 = 67411137003118330681139 := by decide +kernel
theorem alpha_part_8_1 : alphaPart 8 1 = 60018693103560657354947 := by decide +kernel
theorem alpha_part_8_2 : alphaPart 8 2 = 53080630722511851118445 := by decide +kernel
theorem alpha_part_8_3 : alphaPart 8 3 = 59842201067821974341829 := by decide +kernel
theorem alpha_part_8_4 : alphaPart 8 4 = 53589112262454988446815 := by decide +kernel
theorem alpha_part_8_5 : alphaPart 8 5 = 78397419232285340728158 := by decide +kernel
theorem alpha_part_8_6 : alphaPart 8 6 = 72755088930564720267432 := by decide +kernel
theorem alpha_part_8_7 : alphaPart 8 7 = 63054892930246803439080 := by decide +kernel
theorem alpha_part_8_8 : alphaPart 8 8 = 69949338572321060594618 := by decide +kernel
theorem alpha_part_8_9 : alphaPart 8 9 = 68313295391673130803459 := by decide +kernel
theorem alpha_part_8_10 : alphaPart 8 10 = 59484888963434843244811 := by decide +kernel
theorem alpha_part_8_11 : alphaPart 8 11 = 64485869765280504696318 := by decide +kernel
theorem alpha_part_8_12 : alphaPart 8 12 = 63550434044872752995421 := by decide +kernel
theorem alpha_part_8_13 : alphaPart 8 13 = 73157610951939183852384 := by decide +kernel
theorem alpha_part_8_14 : alphaPart 8 14 = 68544037131826511062144 := by decide +kernel
theorem alpha_part_8_15 : alphaPart 8 15 = 45922512873884989999307 := by decide +kernel
theorem alpha_part_8_16 : alphaPart 8 16 = 62491275544615225556067 := by decide +kernel
theorem alpha_part_8_17 : alphaPart 8 17 = 63506662525151732131359 := by decide +kernel
theorem alpha_part_8_18 : alphaPart 8 18 = 49728408130030779764267 := by decide +kernel
theorem alpha_part_8_19 : alphaPart 8 19 = 59584752555598315211905 := by decide +kernel
theorem alpha_part_8_20 : alphaPart 8 20 = 65021468927989014470920 := by decide +kernel
theorem alpha_part_8_21 : alphaPart 8 21 = 52118820795941869440308 := by decide +kernel
theorem alpha_part_8_22 : alphaPart 8 22 = 49512390141017409340902 := by decide +kernel
theorem alpha_part_8_23 : alphaPart 8 23 = 82042659617411508798514 := by decide +kernel
theorem alpha_part_8_24 : alphaPart 8 24 = 65487564643786618099202 := by decide +kernel
theorem alpha_part_8_25 : alphaPart 8 25 = 67183021732182013751142 := by decide +kernel
theorem alpha_part_8_26 : alphaPart 8 26 = 52434225866070373423087 := by decide +kernel

theorem alpha_row_8 : alphaRow 8 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_8_0, alpha_part_8_1, alpha_part_8_2, alpha_part_8_3, alpha_part_8_4, alpha_part_8_5, alpha_part_8_6, alpha_part_8_7, alpha_part_8_8, alpha_part_8_9, alpha_part_8_10, alpha_part_8_11, alpha_part_8_12, alpha_part_8_13, alpha_part_8_14, alpha_part_8_15, alpha_part_8_16, alpha_part_8_17, alpha_part_8_18, alpha_part_8_19, alpha_part_8_20, alpha_part_8_21, alpha_part_8_22, alpha_part_8_23, alpha_part_8_24, alpha_part_8_25, alpha_part_8_26]
  decide +kernel

theorem alpha_part_9_0 : alphaPart 9 0 = 67099301011063667540125 := by decide +kernel
theorem alpha_part_9_1 : alphaPart 9 1 = 69356219885377236029379 := by decide +kernel
theorem alpha_part_9_2 : alphaPart 9 2 = 61508627017881076662207 := by decide +kernel
theorem alpha_part_9_3 : alphaPart 9 3 = 64476058003065062711879 := by decide +kernel
theorem alpha_part_9_4 : alphaPart 9 4 = 76476459478479507001107 := by decide +kernel
theorem alpha_part_9_5 : alphaPart 9 5 = 80433038235766875977821 := by decide +kernel
theorem alpha_part_9_6 : alphaPart 9 6 = 54980156600989871902959 := by decide +kernel
theorem alpha_part_9_7 : alphaPart 9 7 = 66770133841372673978859 := by decide +kernel
theorem alpha_part_9_8 : alphaPart 9 8 = 75825729068680997336543 := by decide +kernel
theorem alpha_part_9_9 : alphaPart 9 9 = 59899282814261876933602 := by decide +kernel
theorem alpha_part_9_10 : alphaPart 9 10 = 58446620646609228750985 := by decide +kernel
theorem alpha_part_9_11 : alphaPart 9 11 = 76507467163185926820763 := by decide +kernel
theorem alpha_part_9_12 : alphaPart 9 12 = 63771478861380557431674 := by decide +kernel
theorem alpha_part_9_13 : alphaPart 9 13 = 90054788322046037882020 := by decide +kernel
theorem alpha_part_9_14 : alphaPart 9 14 = 53073071656945616545206 := by decide +kernel
theorem alpha_part_9_15 : alphaPart 9 15 = 76105150905878038876065 := by decide +kernel
theorem alpha_part_9_16 : alphaPart 9 16 = 53216625876416591762740 := by decide +kernel
theorem alpha_part_9_17 : alphaPart 9 17 = 82199543744470868565596 := by decide +kernel
theorem alpha_part_9_18 : alphaPart 9 18 = 63964642085179046061263 := by decide +kernel
theorem alpha_part_9_19 : alphaPart 9 19 = 81860628018408313326393 := by decide +kernel
theorem alpha_part_9_20 : alphaPart 9 20 = 62421519860315722725987 := by decide +kernel
theorem alpha_part_9_21 : alphaPart 9 21 = 65492226109497674271234 := by decide +kernel
theorem alpha_part_9_22 : alphaPart 9 22 = 69241933560048748238933 := by decide +kernel
theorem alpha_part_9_23 : alphaPart 9 23 = 61288914333101006717408 := by decide +kernel
theorem alpha_part_9_24 : alphaPart 9 24 = 85275213887250588399739 := by decide +kernel
theorem alpha_part_9_25 : alphaPart 9 25 = 57462370604543124760011 := by decide +kernel
theorem alpha_part_9_26 : alphaPart 9 26 = 70813475477821633426606 := by decide +kernel

theorem alpha_row_9 : alphaRow 9 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_9_0, alpha_part_9_1, alpha_part_9_2, alpha_part_9_3, alpha_part_9_4, alpha_part_9_5, alpha_part_9_6, alpha_part_9_7, alpha_part_9_8, alpha_part_9_9, alpha_part_9_10, alpha_part_9_11, alpha_part_9_12, alpha_part_9_13, alpha_part_9_14, alpha_part_9_15, alpha_part_9_16, alpha_part_9_17, alpha_part_9_18, alpha_part_9_19, alpha_part_9_20, alpha_part_9_21, alpha_part_9_22, alpha_part_9_23, alpha_part_9_24, alpha_part_9_25, alpha_part_9_26]
  decide +kernel

theorem alpha_part_10_0 : alphaPart 10 0 = 69911262038093021151379 := by decide +kernel
theorem alpha_part_10_1 : alphaPart 10 1 = 53486991898107507337765 := by decide +kernel
theorem alpha_part_10_2 : alphaPart 10 2 = 56054430532078297358447 := by decide +kernel
theorem alpha_part_10_3 : alphaPart 10 3 = 60581346487499812857858 := by decide +kernel
theorem alpha_part_10_4 : alphaPart 10 4 = 84552234045069150153533 := by decide +kernel
theorem alpha_part_10_5 : alphaPart 10 5 = 71765967936551300707447 := by decide +kernel
theorem alpha_part_10_6 : alphaPart 10 6 = 56988276116669051318920 := by decide +kernel
theorem alpha_part_10_7 : alphaPart 10 7 = 51911815374328411923852 := by decide +kernel
theorem alpha_part_10_8 : alphaPart 10 8 = 65868709920524803608571 := by decide +kernel
theorem alpha_part_10_9 : alphaPart 10 9 = 48815069084881498700555 := by decide +kernel
theorem alpha_part_10_10 : alphaPart 10 10 = 44959720087958967732264 := by decide +kernel
theorem alpha_part_10_11 : alphaPart 10 11 = 53397860410038193367766 := by decide +kernel
theorem alpha_part_10_12 : alphaPart 10 12 = 78871634212089172074314 := by decide +kernel
theorem alpha_part_10_13 : alphaPart 10 13 = 61205708184978839594405 := by decide +kernel
theorem alpha_part_10_14 : alphaPart 10 14 = 68913984238414416727970 := by decide +kernel
theorem alpha_part_10_15 : alphaPart 10 15 = 65806727951763812341993 := by decide +kernel
theorem alpha_part_10_16 : alphaPart 10 16 = 52817585309196218749387 := by decide +kernel
theorem alpha_part_10_17 : alphaPart 10 17 = 54264121100763939128190 := by decide +kernel
theorem alpha_part_10_18 : alphaPart 10 18 = 64063615100438253570819 := by decide +kernel
theorem alpha_part_10_19 : alphaPart 10 19 = 65758403041071845895371 := by decide +kernel
theorem alpha_part_10_20 : alphaPart 10 20 = 52651738449636464279248 := by decide +kernel
theorem alpha_part_10_21 : alphaPart 10 21 = 54493402190221261846601 := by decide +kernel
theorem alpha_part_10_22 : alphaPart 10 22 = 78408723079117272743107 := by decide +kernel
theorem alpha_part_10_23 : alphaPart 10 23 = 75015657578024844825053 := by decide +kernel
theorem alpha_part_10_24 : alphaPart 10 24 = 70404081348817368347703 := by decide +kernel
theorem alpha_part_10_25 : alphaPart 10 25 = 60363445795162187508798 := by decide +kernel
theorem alpha_part_10_26 : alphaPart 10 26 = 73416501514628989169193 := by decide +kernel

theorem alpha_row_10 : alphaRow 10 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_10_0, alpha_part_10_1, alpha_part_10_2, alpha_part_10_3, alpha_part_10_4, alpha_part_10_5, alpha_part_10_6, alpha_part_10_7, alpha_part_10_8, alpha_part_10_9, alpha_part_10_10, alpha_part_10_11, alpha_part_10_12, alpha_part_10_13, alpha_part_10_14, alpha_part_10_15, alpha_part_10_16, alpha_part_10_17, alpha_part_10_18, alpha_part_10_19, alpha_part_10_20, alpha_part_10_21, alpha_part_10_22, alpha_part_10_23, alpha_part_10_24, alpha_part_10_25, alpha_part_10_26]
  decide +kernel

theorem alpha_part_11_0 : alphaPart 11 0 = 97939289181832008708269 := by decide +kernel
theorem alpha_part_11_1 : alphaPart 11 1 = 87447665921113632613813 := by decide +kernel
theorem alpha_part_11_2 : alphaPart 11 2 = 55339975954906242163678 := by decide +kernel
theorem alpha_part_11_3 : alphaPart 11 3 = 68530851953962816199410 := by decide +kernel
theorem alpha_part_11_4 : alphaPart 11 4 = 64133032278998178483275 := by decide +kernel
theorem alpha_part_11_5 : alphaPart 11 5 = 74387737128601590148705 := by decide +kernel
theorem alpha_part_11_6 : alphaPart 11 6 = 79788114544306560990251 := by decide +kernel
theorem alpha_part_11_7 : alphaPart 11 7 = 62264489768257127414760 := by decide +kernel
theorem alpha_part_11_8 : alphaPart 11 8 = 58494752369249340159947 := by decide +kernel
theorem alpha_part_11_9 : alphaPart 11 9 = 57772943996789472109720 := by decide +kernel
theorem alpha_part_11_10 : alphaPart 11 10 = 75012338825766976508862 := by decide +kernel
theorem alpha_part_11_11 : alphaPart 11 11 = 76196306962849646280859 := by decide +kernel
theorem alpha_part_11_12 : alphaPart 11 12 = 72293440818221389405636 := by decide +kernel
theorem alpha_part_11_13 : alphaPart 11 13 = 68779863907311690352566 := by decide +kernel
theorem alpha_part_11_14 : alphaPart 11 14 = 56045846392970047761196 := by decide +kernel
theorem alpha_part_11_15 : alphaPart 11 15 = 77169069544275536846273 := by decide +kernel
theorem alpha_part_11_16 : alphaPart 11 16 = 82344982085776439275252 := by decide +kernel
theorem alpha_part_11_17 : alphaPart 11 17 = 64216791855897476747560 := by decide +kernel
theorem alpha_part_11_18 : alphaPart 11 18 = 86740155087126826018929 := by decide +kernel
theorem alpha_part_11_19 : alphaPart 11 19 = 71769643596334024095232 := by decide +kernel
theorem alpha_part_11_20 : alphaPart 11 20 = 85317410034506438124244 := by decide +kernel
theorem alpha_part_11_21 : alphaPart 11 21 = 87723204531940923030618 := by decide +kernel
theorem alpha_part_11_22 : alphaPart 11 22 = 76744708217931743886249 := by decide +kernel
theorem alpha_part_11_23 : alphaPart 11 23 = 87633600345757411770920 := by decide +kernel
theorem alpha_part_11_24 : alphaPart 11 24 = 86788611974838990740389 := by decide +kernel
theorem alpha_part_11_25 : alphaPart 11 25 = 88582560146311817091073 := by decide +kernel
theorem alpha_part_11_26 : alphaPart 11 26 = 67787698296479002387779 := by decide +kernel

theorem alpha_row_11 : alphaRow 11 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_11_0, alpha_part_11_1, alpha_part_11_2, alpha_part_11_3, alpha_part_11_4, alpha_part_11_5, alpha_part_11_6, alpha_part_11_7, alpha_part_11_8, alpha_part_11_9, alpha_part_11_10, alpha_part_11_11, alpha_part_11_12, alpha_part_11_13, alpha_part_11_14, alpha_part_11_15, alpha_part_11_16, alpha_part_11_17, alpha_part_11_18, alpha_part_11_19, alpha_part_11_20, alpha_part_11_21, alpha_part_11_22, alpha_part_11_23, alpha_part_11_24, alpha_part_11_25, alpha_part_11_26]
  decide +kernel

theorem alpha_part_12_0 : alphaPart 12 0 = 69392047650832881439913 := by decide +kernel
theorem alpha_part_12_1 : alphaPart 12 1 = 61472956089722006573233 := by decide +kernel
theorem alpha_part_12_2 : alphaPart 12 2 = 47659977573806715030666 := by decide +kernel
theorem alpha_part_12_3 : alphaPart 12 3 = 79302386386440794468072 := by decide +kernel
theorem alpha_part_12_4 : alphaPart 12 4 = 65791936121747591700826 := by decide +kernel
theorem alpha_part_12_5 : alphaPart 12 5 = 63217673391675462509449 := by decide +kernel
theorem alpha_part_12_6 : alphaPart 12 6 = 74039502302616011748193 := by decide +kernel
theorem alpha_part_12_7 : alphaPart 12 7 = 75207899693184336494416 := by decide +kernel
theorem alpha_part_12_8 : alphaPart 12 8 = 53208989691003431599058 := by decide +kernel
theorem alpha_part_12_9 : alphaPart 12 9 = 61338030260122841509338 := by decide +kernel
theorem alpha_part_12_10 : alphaPart 12 10 = 71767342325630370228685 := by decide +kernel
theorem alpha_part_12_11 : alphaPart 12 11 = 64286499584651214037075 := by decide +kernel
theorem alpha_part_12_12 : alphaPart 12 12 = 65657144639310683224400 := by decide +kernel
theorem alpha_part_12_13 : alphaPart 12 13 = 71502489661355387305605 := by decide +kernel
theorem alpha_part_12_14 : alphaPart 12 14 = 76526125718965142913427 := by decide +kernel
theorem alpha_part_12_15 : alphaPart 12 15 = 72891102489310496315546 := by decide +kernel
theorem alpha_part_12_16 : alphaPart 12 16 = 71768770414089170142568 := by decide +kernel
theorem alpha_part_12_17 : alphaPart 12 17 = 69688534591414303894009 := by decide +kernel
theorem alpha_part_12_18 : alphaPart 12 18 = 84144053281406273360574 := by decide +kernel
theorem alpha_part_12_19 : alphaPart 12 19 = 58226422934084743355044 := by decide +kernel
theorem alpha_part_12_20 : alphaPart 12 20 = 70694711973143216086252 := by decide +kernel
theorem alpha_part_12_21 : alphaPart 12 21 = 59258293563785775331727 := by decide +kernel
theorem alpha_part_12_22 : alphaPart 12 22 = 63861940613705076867538 := by decide +kernel
theorem alpha_part_12_23 : alphaPart 12 23 = 91247970920621825061960 := by decide +kernel
theorem alpha_part_12_24 : alphaPart 12 24 = 60379230631178271008080 := by decide +kernel
theorem alpha_part_12_25 : alphaPart 12 25 = 59365080744715323779326 := by decide +kernel
theorem alpha_part_12_26 : alphaPart 12 26 = 54589223147255173776090 := by decide +kernel

theorem alpha_row_12 : alphaRow 12 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_12_0, alpha_part_12_1, alpha_part_12_2, alpha_part_12_3, alpha_part_12_4, alpha_part_12_5, alpha_part_12_6, alpha_part_12_7, alpha_part_12_8, alpha_part_12_9, alpha_part_12_10, alpha_part_12_11, alpha_part_12_12, alpha_part_12_13, alpha_part_12_14, alpha_part_12_15, alpha_part_12_16, alpha_part_12_17, alpha_part_12_18, alpha_part_12_19, alpha_part_12_20, alpha_part_12_21, alpha_part_12_22, alpha_part_12_23, alpha_part_12_24, alpha_part_12_25, alpha_part_12_26]
  decide +kernel

theorem alpha_part_13_0 : alphaPart 13 0 = 61851182110873681323385 := by decide +kernel
theorem alpha_part_13_1 : alphaPart 13 1 = 65368629737991466550982 := by decide +kernel
theorem alpha_part_13_2 : alphaPart 13 2 = 72191663885045920600013 := by decide +kernel
theorem alpha_part_13_3 : alphaPart 13 3 = 74596415386868183477082 := by decide +kernel
theorem alpha_part_13_4 : alphaPart 13 4 = 73107029216331732329571 := by decide +kernel
theorem alpha_part_13_5 : alphaPart 13 5 = 73098252780689188529183 := by decide +kernel
theorem alpha_part_13_6 : alphaPart 13 6 = 72261972476796916148800 := by decide +kernel
theorem alpha_part_13_7 : alphaPart 13 7 = 72111672184882215828360 := by decide +kernel
theorem alpha_part_13_8 : alphaPart 13 8 = 76637044016753491577275 := by decide +kernel
theorem alpha_part_13_9 : alphaPart 13 9 = 85313267112393128185772 := by decide +kernel
theorem alpha_part_13_10 : alphaPart 13 10 = 74381526774515085166587 := by decide +kernel
theorem alpha_part_13_11 : alphaPart 13 11 = 75106016764618297280887 := by decide +kernel
theorem alpha_part_13_12 : alphaPart 13 12 = 65303219194183692280703 := by decide +kernel
theorem alpha_part_13_13 : alphaPart 13 13 = 80485624460117329532655 := by decide +kernel
theorem alpha_part_13_14 : alphaPart 13 14 = 88434272357318718365471 := by decide +kernel
theorem alpha_part_13_15 : alphaPart 13 15 = 64650792298868013948781 := by decide +kernel
theorem alpha_part_13_16 : alphaPart 13 16 = 65961377316195836617047 := by decide +kernel
theorem alpha_part_13_17 : alphaPart 13 17 = 77148947206594732338802 := by decide +kernel
theorem alpha_part_13_18 : alphaPart 13 18 = 76026809546031117106588 := by decide +kernel
theorem alpha_part_13_19 : alphaPart 13 19 = 89349635186099527458496 := by decide +kernel
theorem alpha_part_13_20 : alphaPart 13 20 = 67167393490473098454162 := by decide +kernel
theorem alpha_part_13_21 : alphaPart 13 21 = 85529794738740684032373 := by decide +kernel
theorem alpha_part_13_22 : alphaPart 13 22 = 70899456355176260334785 := by decide +kernel
theorem alpha_part_13_23 : alphaPart 13 23 = 93501241560556050825685 := by decide +kernel
theorem alpha_part_13_24 : alphaPart 13 24 = 77290499322852059493024 := by decide +kernel
theorem alpha_part_13_25 : alphaPart 13 25 = 78787216376484930767006 := by decide +kernel
theorem alpha_part_13_26 : alphaPart 13 26 = 58151642530303409813619 := by decide +kernel

theorem alpha_row_13 : alphaRow 13 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_13_0, alpha_part_13_1, alpha_part_13_2, alpha_part_13_3, alpha_part_13_4, alpha_part_13_5, alpha_part_13_6, alpha_part_13_7, alpha_part_13_8, alpha_part_13_9, alpha_part_13_10, alpha_part_13_11, alpha_part_13_12, alpha_part_13_13, alpha_part_13_14, alpha_part_13_15, alpha_part_13_16, alpha_part_13_17, alpha_part_13_18, alpha_part_13_19, alpha_part_13_20, alpha_part_13_21, alpha_part_13_22, alpha_part_13_23, alpha_part_13_24, alpha_part_13_25, alpha_part_13_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
