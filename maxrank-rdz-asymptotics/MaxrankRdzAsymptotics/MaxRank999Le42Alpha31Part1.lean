module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_500_0 : alphaPart 500 0 = 7366904310845252954452734 := by decide +kernel
theorem alpha_part_500_1 : alphaPart 500 1 = 8506682341859041279652522 := by decide +kernel
theorem alpha_part_500_2 : alphaPart 500 2 = 9481683927649397583415780 := by decide +kernel
theorem alpha_part_500_3 : alphaPart 500 3 = 7281931991363992769625378 := by decide +kernel
theorem alpha_part_500_4 : alphaPart 500 4 = 8741860755184531456865288 := by decide +kernel
theorem alpha_part_500_5 : alphaPart 500 5 = 7608122232240332593003906 := by decide +kernel
theorem alpha_part_500_6 : alphaPart 500 6 = 9103359091518383663373693 := by decide +kernel
theorem alpha_part_500_7 : alphaPart 500 7 = 7969248175902839657805142 := by decide +kernel
theorem alpha_part_500_8 : alphaPart 500 8 = 7827924053466360981917612 := by decide +kernel
theorem alpha_part_500_9 : alphaPart 500 9 = 6129269877508037095593911 := by decide +kernel
theorem alpha_part_500_10 : alphaPart 500 10 = 7316090040840869055797104 := by decide +kernel
theorem alpha_part_500_11 : alphaPart 500 11 = 7424953821835859376549110 := by decide +kernel
theorem alpha_part_500_12 : alphaPart 500 12 = 8769419841394515800580208 := by decide +kernel
theorem alpha_part_500_13 : alphaPart 500 13 = 10004626800987822688518727 := by decide +kernel
theorem alpha_part_500_14 : alphaPart 500 14 = 7424557183937408637949171 := by decide +kernel
theorem alpha_part_500_15 : alphaPart 500 15 = 10050592599102040239429465 := by decide +kernel
theorem alpha_part_500_16 : alphaPart 500 16 = 9572415662313511068559052 := by decide +kernel
theorem alpha_part_500_17 : alphaPart 500 17 = 7325001624514449841084224 := by decide +kernel
theorem alpha_part_500_18 : alphaPart 500 18 = 9768223101498940929459498 := by decide +kernel
theorem alpha_part_500_19 : alphaPart 500 19 = 9772898465854796497106592 := by decide +kernel
theorem alpha_part_500_20 : alphaPart 500 20 = 9911751736209053248020680 := by decide +kernel
theorem alpha_part_500_21 : alphaPart 500 21 = 6468083161011393783145942 := by decide +kernel
theorem alpha_part_500_22 : alphaPart 500 22 = 5571457675455415986673852 := by decide +kernel
theorem alpha_part_500_23 : alphaPart 500 23 = 7567206972197871161266982 := by decide +kernel
theorem alpha_part_500_24 : alphaPart 500 24 = 8426517474408426597973762 := by decide +kernel
theorem alpha_part_500_25 : alphaPart 500 25 = 7150106905509206640095517 := by decide +kernel
theorem alpha_part_500_26 : alphaPart 500 26 = 8411788305337103881539964 := by decide +kernel

theorem alpha_row_500 : alphaRow 500 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_500_0, alpha_part_500_1, alpha_part_500_2, alpha_part_500_3, alpha_part_500_4, alpha_part_500_5, alpha_part_500_6, alpha_part_500_7, alpha_part_500_8, alpha_part_500_9, alpha_part_500_10, alpha_part_500_11, alpha_part_500_12, alpha_part_500_13, alpha_part_500_14, alpha_part_500_15, alpha_part_500_16, alpha_part_500_17, alpha_part_500_18, alpha_part_500_19, alpha_part_500_20, alpha_part_500_21, alpha_part_500_22, alpha_part_500_23, alpha_part_500_24, alpha_part_500_25, alpha_part_500_26]
  decide +kernel

theorem alpha_part_501_0 : alphaPart 501 0 = 6799337234782324675362443 := by decide +kernel
theorem alpha_part_501_1 : alphaPart 501 1 = 7578227533368622563086226 := by decide +kernel
theorem alpha_part_501_2 : alphaPart 501 2 = 8727813235523026075771921 := by decide +kernel
theorem alpha_part_501_3 : alphaPart 501 3 = 5629510680751226384576523 := by decide +kernel
theorem alpha_part_501_4 : alphaPart 501 4 = 7740682145105621343113345 := by decide +kernel
theorem alpha_part_501_5 : alphaPart 501 5 = 9421324976088840088051152 := by decide +kernel
theorem alpha_part_501_6 : alphaPart 501 6 = 7882300892142347798075329 := by decide +kernel
theorem alpha_part_501_7 : alphaPart 501 7 = 7028220979157882255920654 := by decide +kernel
theorem alpha_part_501_8 : alphaPart 501 8 = 6999306121219669543921039 := by decide +kernel
theorem alpha_part_501_9 : alphaPart 501 9 = 7480173858304834969417020 := by decide +kernel
theorem alpha_part_501_10 : alphaPart 501 10 = 6131613683382295029327500 := by decide +kernel
theorem alpha_part_501_11 : alphaPart 501 11 = 7471084575912795643120852 := by decide +kernel
theorem alpha_part_501_12 : alphaPart 501 12 = 5274991455282931225166991 := by decide +kernel
theorem alpha_part_501_13 : alphaPart 501 13 = 6349404394480107966898714 := by decide +kernel
theorem alpha_part_501_14 : alphaPart 501 14 = 8675218996147088199883084 := by decide +kernel
theorem alpha_part_501_15 : alphaPart 501 15 = 8238172966933913500413031 := by decide +kernel
theorem alpha_part_501_16 : alphaPart 501 16 = 6592699559865365631839948 := by decide +kernel
theorem alpha_part_501_17 : alphaPart 501 17 = 7666180785202994976556529 := by decide +kernel
theorem alpha_part_501_18 : alphaPart 501 18 = 6918727071356289196869709 := by decide +kernel
theorem alpha_part_501_19 : alphaPart 501 19 = 7206782244062316136451434 := by decide +kernel
theorem alpha_part_501_20 : alphaPart 501 20 = 7037243450981024248998413 := by decide +kernel
theorem alpha_part_501_21 : alphaPart 501 21 = 8368607592299064885563002 := by decide +kernel
theorem alpha_part_501_22 : alphaPart 501 22 = 6117366988052624917416995 := by decide +kernel
theorem alpha_part_501_23 : alphaPart 501 23 = 7413554513550958149444303 := by decide +kernel
theorem alpha_part_501_24 : alphaPart 501 24 = 6419760390613535713421043 := by decide +kernel
theorem alpha_part_501_25 : alphaPart 501 25 = 7327193657181719180932157 := by decide +kernel
theorem alpha_part_501_26 : alphaPart 501 26 = 8899888948112331216527395 := by decide +kernel

theorem alpha_row_501 : alphaRow 501 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_501_0, alpha_part_501_1, alpha_part_501_2, alpha_part_501_3, alpha_part_501_4, alpha_part_501_5, alpha_part_501_6, alpha_part_501_7, alpha_part_501_8, alpha_part_501_9, alpha_part_501_10, alpha_part_501_11, alpha_part_501_12, alpha_part_501_13, alpha_part_501_14, alpha_part_501_15, alpha_part_501_16, alpha_part_501_17, alpha_part_501_18, alpha_part_501_19, alpha_part_501_20, alpha_part_501_21, alpha_part_501_22, alpha_part_501_23, alpha_part_501_24, alpha_part_501_25, alpha_part_501_26]
  decide +kernel

theorem alpha_part_502_0 : alphaPart 502 0 = 7181906153841069801066594 := by decide +kernel
theorem alpha_part_502_1 : alphaPart 502 1 = 4695096678386694513542102 := by decide +kernel
theorem alpha_part_502_2 : alphaPart 502 2 = 6078981082081625767135989 := by decide +kernel
theorem alpha_part_502_3 : alphaPart 502 3 = 5823163143395354065796634 := by decide +kernel
theorem alpha_part_502_4 : alphaPart 502 4 = 6860826556246492442593304 := by decide +kernel
theorem alpha_part_502_5 : alphaPart 502 5 = 6018027100959523465834941 := by decide +kernel
theorem alpha_part_502_6 : alphaPart 502 6 = 6957360573119371329309879 := by decide +kernel
theorem alpha_part_502_7 : alphaPart 502 7 = 6056584420699034229478475 := by decide +kernel
theorem alpha_part_502_8 : alphaPart 502 8 = 6055463053251168586225267 := by decide +kernel
theorem alpha_part_502_9 : alphaPart 502 9 = 6306221356146549983581582 := by decide +kernel
theorem alpha_part_502_10 : alphaPart 502 10 = 6937460341220200280346393 := by decide +kernel
theorem alpha_part_502_11 : alphaPart 502 11 = 5320303929048444463619295 := by decide +kernel
theorem alpha_part_502_12 : alphaPart 502 12 = 7073968856793257223510230 := by decide +kernel
theorem alpha_part_502_13 : alphaPart 502 13 = 5177418638774292757039519 := by decide +kernel
theorem alpha_part_502_14 : alphaPart 502 14 = 7342152118000694708074357 := by decide +kernel
theorem alpha_part_502_15 : alphaPart 502 15 = 7543720377228077779404647 := by decide +kernel
theorem alpha_part_502_16 : alphaPart 502 16 = 6646578961368106772122625 := by decide +kernel
theorem alpha_part_502_17 : alphaPart 502 17 = 8622996022231145675743679 := by decide +kernel
theorem alpha_part_502_18 : alphaPart 502 18 = 8203706960181746846366365 := by decide +kernel
theorem alpha_part_502_19 : alphaPart 502 19 = 4549754374924157104858767 := by decide +kernel
theorem alpha_part_502_20 : alphaPart 502 20 = 8679169316465523062941557 := by decide +kernel
theorem alpha_part_502_21 : alphaPart 502 21 = 7193015037286463624506507 := by decide +kernel
theorem alpha_part_502_22 : alphaPart 502 22 = 7568830681591128420751230 := by decide +kernel
theorem alpha_part_502_23 : alphaPart 502 23 = 7025782945416596578787685 := by decide +kernel
theorem alpha_part_502_24 : alphaPart 502 24 = 5185542586162881731209307 := by decide +kernel
theorem alpha_part_502_25 : alphaPart 502 25 = 8238562696641549728241588 := by decide +kernel
theorem alpha_part_502_26 : alphaPart 502 26 = 8185734276576755832983962 := by decide +kernel

theorem alpha_row_502 : alphaRow 502 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_502_0, alpha_part_502_1, alpha_part_502_2, alpha_part_502_3, alpha_part_502_4, alpha_part_502_5, alpha_part_502_6, alpha_part_502_7, alpha_part_502_8, alpha_part_502_9, alpha_part_502_10, alpha_part_502_11, alpha_part_502_12, alpha_part_502_13, alpha_part_502_14, alpha_part_502_15, alpha_part_502_16, alpha_part_502_17, alpha_part_502_18, alpha_part_502_19, alpha_part_502_20, alpha_part_502_21, alpha_part_502_22, alpha_part_502_23, alpha_part_502_24, alpha_part_502_25, alpha_part_502_26]
  decide +kernel

theorem alpha_part_503_0 : alphaPart 503 0 = 7966984899728268047053957 := by decide +kernel
theorem alpha_part_503_1 : alphaPart 503 1 = 7595366519627000059985293 := by decide +kernel
theorem alpha_part_503_2 : alphaPart 503 2 = 7779262185861842328112700 := by decide +kernel
theorem alpha_part_503_3 : alphaPart 503 3 = 7943559334873268774193474 := by decide +kernel
theorem alpha_part_503_4 : alphaPart 503 4 = 7579242464964384953989613 := by decide +kernel
theorem alpha_part_503_5 : alphaPart 503 5 = 6648136130590455232617037 := by decide +kernel
theorem alpha_part_503_6 : alphaPart 503 6 = 6054345674578295745202897 := by decide +kernel
theorem alpha_part_503_7 : alphaPart 503 7 = 7190949852510552073199592 := by decide +kernel
theorem alpha_part_503_8 : alphaPart 503 8 = 5989991495078979924287916 := by decide +kernel
theorem alpha_part_503_9 : alphaPart 503 9 = 7833116988121901629141589 := by decide +kernel
theorem alpha_part_503_10 : alphaPart 503 10 = 6162440837096158351235633 := by decide +kernel
theorem alpha_part_503_11 : alphaPart 503 11 = 5626650349872312962598041 := by decide +kernel
theorem alpha_part_503_12 : alphaPart 503 12 = 7398492999263166196924239 := by decide +kernel
theorem alpha_part_503_13 : alphaPart 503 13 = 6701843002128798862745956 := by decide +kernel
theorem alpha_part_503_14 : alphaPart 503 14 = 7800720467938114135348187 := by decide +kernel
theorem alpha_part_503_15 : alphaPart 503 15 = 7959529861910726612596541 := by decide +kernel
theorem alpha_part_503_16 : alphaPart 503 16 = 8849152390208275592634731 := by decide +kernel
theorem alpha_part_503_17 : alphaPart 503 17 = 6848134301035216228355863 := by decide +kernel
theorem alpha_part_503_18 : alphaPart 503 18 = 8696679901368228005200548 := by decide +kernel
theorem alpha_part_503_19 : alphaPart 503 19 = 5819538950586159825009085 := by decide +kernel
theorem alpha_part_503_20 : alphaPart 503 20 = 4699576081046449300734712 := by decide +kernel
theorem alpha_part_503_21 : alphaPart 503 21 = 6474677350661644900562024 := by decide +kernel
theorem alpha_part_503_22 : alphaPart 503 22 = 7703169886905586118984316 := by decide +kernel
theorem alpha_part_503_23 : alphaPart 503 23 = 5616793221688409939999921 := by decide +kernel
theorem alpha_part_503_24 : alphaPart 503 24 = 6093608448050663196388662 := by decide +kernel
theorem alpha_part_503_25 : alphaPart 503 25 = 8456222734227445406395777 := by decide +kernel
theorem alpha_part_503_26 : alphaPart 503 26 = 5505810827888526710527223 := by decide +kernel

theorem alpha_row_503 : alphaRow 503 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_503_0, alpha_part_503_1, alpha_part_503_2, alpha_part_503_3, alpha_part_503_4, alpha_part_503_5, alpha_part_503_6, alpha_part_503_7, alpha_part_503_8, alpha_part_503_9, alpha_part_503_10, alpha_part_503_11, alpha_part_503_12, alpha_part_503_13, alpha_part_503_14, alpha_part_503_15, alpha_part_503_16, alpha_part_503_17, alpha_part_503_18, alpha_part_503_19, alpha_part_503_20, alpha_part_503_21, alpha_part_503_22, alpha_part_503_23, alpha_part_503_24, alpha_part_503_25, alpha_part_503_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
