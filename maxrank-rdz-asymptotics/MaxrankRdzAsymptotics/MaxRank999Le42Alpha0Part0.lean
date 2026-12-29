module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_0_0 : alphaPart 0 0 = 10553325161317449111808416 := by decide +kernel
theorem alpha_part_0_1 : alphaPart 0 1 = 9600269147592080245420833 := by decide +kernel
theorem alpha_part_0_2 : alphaPart 0 2 = 8200218070868925884583260 := by decide +kernel
theorem alpha_part_0_3 : alphaPart 0 3 = 8650478327313863835834823 := by decide +kernel
theorem alpha_part_0_4 : alphaPart 0 4 = 9792739327415334573196300 := by decide +kernel
theorem alpha_part_0_5 : alphaPart 0 5 = 8300904200430176873512619 := by decide +kernel
theorem alpha_part_0_6 : alphaPart 0 6 = 8362987750067399340181940 := by decide +kernel
theorem alpha_part_0_7 : alphaPart 0 7 = 7807043486865587425437984 := by decide +kernel
theorem alpha_part_0_8 : alphaPart 0 8 = 10308943349750939044026967 := by decide +kernel
theorem alpha_part_0_9 : alphaPart 0 9 = 9231189963107099067160057 := by decide +kernel
theorem alpha_part_0_10 : alphaPart 0 10 = 8967453625890289242873546 := by decide +kernel
theorem alpha_part_0_11 : alphaPart 0 11 = 8097163122170293912420560 := by decide +kernel
theorem alpha_part_0_12 : alphaPart 0 12 = 9794705390036984903725160 := by decide +kernel
theorem alpha_part_0_13 : alphaPart 0 13 = 10472791609633934000903512 := by decide +kernel
theorem alpha_part_0_14 : alphaPart 0 14 = 8669560196052073053606310 := by decide +kernel
theorem alpha_part_0_15 : alphaPart 0 15 = 8835845502957643723736868 := by decide +kernel
theorem alpha_part_0_16 : alphaPart 0 16 = 7260187469362767207516523 := by decide +kernel
theorem alpha_part_0_17 : alphaPart 0 17 = 7791307560188958857440542 := by decide +kernel
theorem alpha_part_0_18 : alphaPart 0 18 = 10915334341490905014055310 := by decide +kernel
theorem alpha_part_0_19 : alphaPart 0 19 = 9363679140884231393408598 := by decide +kernel
theorem alpha_part_0_20 : alphaPart 0 20 = 6837788440139435544239868 := by decide +kernel
theorem alpha_part_0_21 : alphaPart 0 21 = 7184862185978456253393857 := by decide +kernel
theorem alpha_part_0_22 : alphaPart 0 22 = 8342209913960568040470541 := by decide +kernel
theorem alpha_part_0_23 : alphaPart 0 23 = 10188365467731646921920138 := by decide +kernel
theorem alpha_part_0_24 : alphaPart 0 24 = 8011352428056328065972096 := by decide +kernel
theorem alpha_part_0_25 : alphaPart 0 25 = 9081822717873516213669595 := by decide +kernel
theorem alpha_part_0_26 : alphaPart 0 26 = 9198992161824105229200040 := by decide +kernel

theorem alpha_row_0 : alphaRow 0 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_0_0, alpha_part_0_1, alpha_part_0_2, alpha_part_0_3, alpha_part_0_4, alpha_part_0_5, alpha_part_0_6, alpha_part_0_7, alpha_part_0_8, alpha_part_0_9, alpha_part_0_10, alpha_part_0_11, alpha_part_0_12, alpha_part_0_13, alpha_part_0_14, alpha_part_0_15, alpha_part_0_16, alpha_part_0_17, alpha_part_0_18, alpha_part_0_19, alpha_part_0_20, alpha_part_0_21, alpha_part_0_22, alpha_part_0_23, alpha_part_0_24, alpha_part_0_25, alpha_part_0_26]
  decide +kernel

theorem alpha_part_1_0 : alphaPart 1 0 = 7385222860771532850609035 := by decide +kernel
theorem alpha_part_1_1 : alphaPart 1 1 = 10715048431367901463162154 := by decide +kernel
theorem alpha_part_1_2 : alphaPart 1 2 = 12612025542832768560496941 := by decide +kernel
theorem alpha_part_1_3 : alphaPart 1 3 = 10327246902419717700403825 := by decide +kernel
theorem alpha_part_1_4 : alphaPart 1 4 = 8449300930869646130398352 := by decide +kernel
theorem alpha_part_1_5 : alphaPart 1 5 = 11663620492661758837124415 := by decide +kernel
theorem alpha_part_1_6 : alphaPart 1 6 = 11072741840832648960228358 := by decide +kernel
theorem alpha_part_1_7 : alphaPart 1 7 = 8859444763573810496000556 := by decide +kernel
theorem alpha_part_1_8 : alphaPart 1 8 = 10697852394140663836036640 := by decide +kernel
theorem alpha_part_1_9 : alphaPart 1 9 = 10231558936270442443082183 := by decide +kernel
theorem alpha_part_1_10 : alphaPart 1 10 = 13440667789810590014167346 := by decide +kernel
theorem alpha_part_1_11 : alphaPart 1 11 = 8438527833415131263844157 := by decide +kernel
theorem alpha_part_1_12 : alphaPart 1 12 = 9665682441882754823511414 := by decide +kernel
theorem alpha_part_1_13 : alphaPart 1 13 = 10041934035977390489495460 := by decide +kernel
theorem alpha_part_1_14 : alphaPart 1 14 = 10971058811587580283328027 := by decide +kernel
theorem alpha_part_1_15 : alphaPart 1 15 = 8027706807901244148828843 := by decide +kernel
theorem alpha_part_1_16 : alphaPart 1 16 = 10722353755740390864812706 := by decide +kernel
theorem alpha_part_1_17 : alphaPart 1 17 = 9579380953499934182508982 := by decide +kernel
theorem alpha_part_1_18 : alphaPart 1 18 = 10194016321903353319499155 := by decide +kernel
theorem alpha_part_1_19 : alphaPart 1 19 = 10222255027444239324746167 := by decide +kernel
theorem alpha_part_1_20 : alphaPart 1 20 = 12033313906294147032665842 := by decide +kernel
theorem alpha_part_1_21 : alphaPart 1 21 = 11252948978316686552130833 := by decide +kernel
theorem alpha_part_1_22 : alphaPart 1 22 = 9754959262507666402841837 := by decide +kernel
theorem alpha_part_1_23 : alphaPart 1 23 = 9538990627890672144529916 := by decide +kernel
theorem alpha_part_1_24 : alphaPart 1 24 = 9362682683026876203396008 := by decide +kernel
theorem alpha_part_1_25 : alphaPart 1 25 = 9662608297951538087657529 := by decide +kernel
theorem alpha_part_1_26 : alphaPart 1 26 = 11284422459194342165386818 := by decide +kernel

theorem alpha_row_1 : alphaRow 1 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_1_0, alpha_part_1_1, alpha_part_1_2, alpha_part_1_3, alpha_part_1_4, alpha_part_1_5, alpha_part_1_6, alpha_part_1_7, alpha_part_1_8, alpha_part_1_9, alpha_part_1_10, alpha_part_1_11, alpha_part_1_12, alpha_part_1_13, alpha_part_1_14, alpha_part_1_15, alpha_part_1_16, alpha_part_1_17, alpha_part_1_18, alpha_part_1_19, alpha_part_1_20, alpha_part_1_21, alpha_part_1_22, alpha_part_1_23, alpha_part_1_24, alpha_part_1_25, alpha_part_1_26]
  decide +kernel

theorem alpha_part_2_0 : alphaPart 2 0 = 6577743331230070601667906 := by decide +kernel
theorem alpha_part_2_1 : alphaPart 2 1 = 10415740370515214357668996 := by decide +kernel
theorem alpha_part_2_2 : alphaPart 2 2 = 9483332108669594569888230 := by decide +kernel
theorem alpha_part_2_3 : alphaPart 2 3 = 9833658364476654562934728 := by decide +kernel
theorem alpha_part_2_4 : alphaPart 2 4 = 9070313955982909797549255 := by decide +kernel
theorem alpha_part_2_5 : alphaPart 2 5 = 10707124224408840990890568 := by decide +kernel
theorem alpha_part_2_6 : alphaPart 2 6 = 9376594169840284443744129 := by decide +kernel
theorem alpha_part_2_7 : alphaPart 2 7 = 9927672172809403004423589 := by decide +kernel
theorem alpha_part_2_8 : alphaPart 2 8 = 8750504429757330408816860 := by decide +kernel
theorem alpha_part_2_9 : alphaPart 2 9 = 9708073187208618727974205 := by decide +kernel
theorem alpha_part_2_10 : alphaPart 2 10 = 9697971063664222648623697 := by decide +kernel
theorem alpha_part_2_11 : alphaPart 2 11 = 10901727640293348225074162 := by decide +kernel
theorem alpha_part_2_12 : alphaPart 2 12 = 9427398275843590810616833 := by decide +kernel
theorem alpha_part_2_13 : alphaPart 2 13 = 9989179371690075021505492 := by decide +kernel
theorem alpha_part_2_14 : alphaPart 2 14 = 8262568198452850524910749 := by decide +kernel
theorem alpha_part_2_15 : alphaPart 2 15 = 9079963395185862080997753 := by decide +kernel
theorem alpha_part_2_16 : alphaPart 2 16 = 9604003311961210742430984 := by decide +kernel
theorem alpha_part_2_17 : alphaPart 2 17 = 8934468786437808790212152 := by decide +kernel
theorem alpha_part_2_18 : alphaPart 2 18 = 8263418278896544845679553 := by decide +kernel
theorem alpha_part_2_19 : alphaPart 2 19 = 8960730253132866134441659 := by decide +kernel
theorem alpha_part_2_20 : alphaPart 2 20 = 9339975105051427945497012 := by decide +kernel
theorem alpha_part_2_21 : alphaPart 2 21 = 9095620291236987003554810 := by decide +kernel
theorem alpha_part_2_22 : alphaPart 2 22 = 7965536474181314930910101 := by decide +kernel
theorem alpha_part_2_23 : alphaPart 2 23 = 9336540599510857305490635 := by decide +kernel
theorem alpha_part_2_24 : alphaPart 2 24 = 7944056401008920736725921 := by decide +kernel
theorem alpha_part_2_25 : alphaPart 2 25 = 8740556218508861380593822 := by decide +kernel
theorem alpha_part_2_26 : alphaPart 2 26 = 7726210226591904696327171 := by decide +kernel

theorem alpha_row_2 : alphaRow 2 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_2_0, alpha_part_2_1, alpha_part_2_2, alpha_part_2_3, alpha_part_2_4, alpha_part_2_5, alpha_part_2_6, alpha_part_2_7, alpha_part_2_8, alpha_part_2_9, alpha_part_2_10, alpha_part_2_11, alpha_part_2_12, alpha_part_2_13, alpha_part_2_14, alpha_part_2_15, alpha_part_2_16, alpha_part_2_17, alpha_part_2_18, alpha_part_2_19, alpha_part_2_20, alpha_part_2_21, alpha_part_2_22, alpha_part_2_23, alpha_part_2_24, alpha_part_2_25, alpha_part_2_26]
  decide +kernel

theorem alpha_part_3_0 : alphaPart 3 0 = 9706242064919368716074400 := by decide +kernel
theorem alpha_part_3_1 : alphaPart 3 1 = 9034349754248758776678496 := by decide +kernel
theorem alpha_part_3_2 : alphaPart 3 2 = 7758509095982235065108470 := by decide +kernel
theorem alpha_part_3_3 : alphaPart 3 3 = 7822160314054858460792813 := by decide +kernel
theorem alpha_part_3_4 : alphaPart 3 4 = 8066091017469024625857769 := by decide +kernel
theorem alpha_part_3_5 : alphaPart 3 5 = 9056401697969298269579157 := by decide +kernel
theorem alpha_part_3_6 : alphaPart 3 6 = 7117697355176809488300051 := by decide +kernel
theorem alpha_part_3_7 : alphaPart 3 7 = 7757402983030027592166940 := by decide +kernel
theorem alpha_part_3_8 : alphaPart 3 8 = 7340973301250773744474448 := by decide +kernel
theorem alpha_part_3_9 : alphaPart 3 9 = 10805419254187742740285454 := by decide +kernel
theorem alpha_part_3_10 : alphaPart 3 10 = 8944344642472716150726343 := by decide +kernel
theorem alpha_part_3_11 : alphaPart 3 11 = 11183249469890693240555584 := by decide +kernel
theorem alpha_part_3_12 : alphaPart 3 12 = 7987740735367512821253987 := by decide +kernel
theorem alpha_part_3_13 : alphaPart 3 13 = 8421744803236230023163647 := by decide +kernel
theorem alpha_part_3_14 : alphaPart 3 14 = 7392360605509926786825219 := by decide +kernel
theorem alpha_part_3_15 : alphaPart 3 15 = 8196400800671379167167606 := by decide +kernel
theorem alpha_part_3_16 : alphaPart 3 16 = 7319250286144878885787144 := by decide +kernel
theorem alpha_part_3_17 : alphaPart 3 17 = 9238788222032837234460604 := by decide +kernel
theorem alpha_part_3_18 : alphaPart 3 18 = 8777599655753836194979881 := by decide +kernel
theorem alpha_part_3_19 : alphaPart 3 19 = 10039211240504699133924493 := by decide +kernel
theorem alpha_part_3_20 : alphaPart 3 20 = 11490194244248148536855821 := by decide +kernel
theorem alpha_part_3_21 : alphaPart 3 21 = 10293717423697235602702564 := by decide +kernel
theorem alpha_part_3_22 : alphaPart 3 22 = 7401359884910406984257392 := by decide +kernel
theorem alpha_part_3_23 : alphaPart 3 23 = 7857858189087968043025340 := by decide +kernel
theorem alpha_part_3_24 : alphaPart 3 24 = 8870195150337071901306173 := by decide +kernel
theorem alpha_part_3_25 : alphaPart 3 25 = 9726195116699388259398111 := by decide +kernel
theorem alpha_part_3_26 : alphaPart 3 26 = 8809952568798855614562391 := by decide +kernel

theorem alpha_row_3 : alphaRow 3 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_3_0, alpha_part_3_1, alpha_part_3_2, alpha_part_3_3, alpha_part_3_4, alpha_part_3_5, alpha_part_3_6, alpha_part_3_7, alpha_part_3_8, alpha_part_3_9, alpha_part_3_10, alpha_part_3_11, alpha_part_3_12, alpha_part_3_13, alpha_part_3_14, alpha_part_3_15, alpha_part_3_16, alpha_part_3_17, alpha_part_3_18, alpha_part_3_19, alpha_part_3_20, alpha_part_3_21, alpha_part_3_22, alpha_part_3_23, alpha_part_3_24, alpha_part_3_25, alpha_part_3_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
