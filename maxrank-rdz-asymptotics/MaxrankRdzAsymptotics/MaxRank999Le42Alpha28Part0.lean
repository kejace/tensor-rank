module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_448_0 : alphaPart 448 0 = 9910178292357504621608534 := by decide +kernel
theorem alpha_part_448_1 : alphaPart 448 1 = 7035252138935478582039550 := by decide +kernel
theorem alpha_part_448_2 : alphaPart 448 2 = 9106973665060022228706604 := by decide +kernel
theorem alpha_part_448_3 : alphaPart 448 3 = 9109350397283030146434342 := by decide +kernel
theorem alpha_part_448_4 : alphaPart 448 4 = 9966993235328985413156022 := by decide +kernel
theorem alpha_part_448_5 : alphaPart 448 5 = 10923587642142293939483874 := by decide +kernel
theorem alpha_part_448_6 : alphaPart 448 6 = 8047570112738936400822565 := by decide +kernel
theorem alpha_part_448_7 : alphaPart 448 7 = 7709615053279289360472007 := by decide +kernel
theorem alpha_part_448_8 : alphaPart 448 8 = 7642104075170555587924728 := by decide +kernel
theorem alpha_part_448_9 : alphaPart 448 9 = 7102455175492003020200512 := by decide +kernel
theorem alpha_part_448_10 : alphaPart 448 10 = 8074055944543588916737248 := by decide +kernel
theorem alpha_part_448_11 : alphaPart 448 11 = 7557793873981415648109107 := by decide +kernel
theorem alpha_part_448_12 : alphaPart 448 12 = 7016804091761895846979737 := by decide +kernel
theorem alpha_part_448_13 : alphaPart 448 13 = 8446865802278658156028504 := by decide +kernel
theorem alpha_part_448_14 : alphaPart 448 14 = 8922915349507561400983977 := by decide +kernel
theorem alpha_part_448_15 : alphaPart 448 15 = 10025371621551679940748368 := by decide +kernel
theorem alpha_part_448_16 : alphaPart 448 16 = 9345223461870070716493123 := by decide +kernel
theorem alpha_part_448_17 : alphaPart 448 17 = 9332116438558826182422780 := by decide +kernel
theorem alpha_part_448_18 : alphaPart 448 18 = 10659146796498267881057996 := by decide +kernel
theorem alpha_part_448_19 : alphaPart 448 19 = 9623840827008022987831943 := by decide +kernel
theorem alpha_part_448_20 : alphaPart 448 20 = 8510234916893497564705905 := by decide +kernel
theorem alpha_part_448_21 : alphaPart 448 21 = 7668294902480543965361735 := by decide +kernel
theorem alpha_part_448_22 : alphaPart 448 22 = 10820850009226529239506409 := by decide +kernel
theorem alpha_part_448_23 : alphaPart 448 23 = 9745538140404828557220106 := by decide +kernel
theorem alpha_part_448_24 : alphaPart 448 24 = 10887776894108468406483457 := by decide +kernel
theorem alpha_part_448_25 : alphaPart 448 25 = 10606964304191063801445171 := by decide +kernel
theorem alpha_part_448_26 : alphaPart 448 26 = 7809682098775334180860174 := by decide +kernel

theorem alpha_row_448 : alphaRow 448 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_448_0, alpha_part_448_1, alpha_part_448_2, alpha_part_448_3, alpha_part_448_4, alpha_part_448_5, alpha_part_448_6, alpha_part_448_7, alpha_part_448_8, alpha_part_448_9, alpha_part_448_10, alpha_part_448_11, alpha_part_448_12, alpha_part_448_13, alpha_part_448_14, alpha_part_448_15, alpha_part_448_16, alpha_part_448_17, alpha_part_448_18, alpha_part_448_19, alpha_part_448_20, alpha_part_448_21, alpha_part_448_22, alpha_part_448_23, alpha_part_448_24, alpha_part_448_25, alpha_part_448_26]
  decide +kernel

theorem alpha_part_449_0 : alphaPart 449 0 = 10371475022586396909336470 := by decide +kernel
theorem alpha_part_449_1 : alphaPart 449 1 = 11960705170707718213087844 := by decide +kernel
theorem alpha_part_449_2 : alphaPart 449 2 = 10084424371780977686330548 := by decide +kernel
theorem alpha_part_449_3 : alphaPart 449 3 = 11212049604900653510635227 := by decide +kernel
theorem alpha_part_449_4 : alphaPart 449 4 = 12477325722080484137328061 := by decide +kernel
theorem alpha_part_449_5 : alphaPart 449 5 = 9837972643516944043244081 := by decide +kernel
theorem alpha_part_449_6 : alphaPart 449 6 = 11200313676889079721380731 := by decide +kernel
theorem alpha_part_449_7 : alphaPart 449 7 = 14076911716237141219661950 := by decide +kernel
theorem alpha_part_449_8 : alphaPart 449 8 = 10996697450099242933134581 := by decide +kernel
theorem alpha_part_449_9 : alphaPart 449 9 = 12896751781483368902091121 := by decide +kernel
theorem alpha_part_449_10 : alphaPart 449 10 = 9933975897973740627699468 := by decide +kernel
theorem alpha_part_449_11 : alphaPart 449 11 = 10528359660082185739808759 := by decide +kernel
theorem alpha_part_449_12 : alphaPart 449 12 = 13975864456971235702670939 := by decide +kernel
theorem alpha_part_449_13 : alphaPart 449 13 = 11439671727181123374079615 := by decide +kernel
theorem alpha_part_449_14 : alphaPart 449 14 = 13805669226137712667913060 := by decide +kernel
theorem alpha_part_449_15 : alphaPart 449 15 = 11569211381756562864356281 := by decide +kernel
theorem alpha_part_449_16 : alphaPart 449 16 = 12040946946026527831218357 := by decide +kernel
theorem alpha_part_449_17 : alphaPart 449 17 = 14821675557545873195204942 := by decide +kernel
theorem alpha_part_449_18 : alphaPart 449 18 = 12401625216192405613978333 := by decide +kernel
theorem alpha_part_449_19 : alphaPart 449 19 = 15301065209563553940792059 := by decide +kernel
theorem alpha_part_449_20 : alphaPart 449 20 = 12069376713270190652113233 := by decide +kernel
theorem alpha_part_449_21 : alphaPart 449 21 = 12339906136700515337855620 := by decide +kernel
theorem alpha_part_449_22 : alphaPart 449 22 = 9773820448265291994645675 := by decide +kernel
theorem alpha_part_449_23 : alphaPart 449 23 = 14417145254812727017378561 := by decide +kernel
theorem alpha_part_449_24 : alphaPart 449 24 = 8528730925148929734536619 := by decide +kernel
theorem alpha_part_449_25 : alphaPart 449 25 = 10814917736100944547814487 := by decide +kernel
theorem alpha_part_449_26 : alphaPart 449 26 = 11374016504871477428680585 := by decide +kernel

theorem alpha_row_449 : alphaRow 449 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_449_0, alpha_part_449_1, alpha_part_449_2, alpha_part_449_3, alpha_part_449_4, alpha_part_449_5, alpha_part_449_6, alpha_part_449_7, alpha_part_449_8, alpha_part_449_9, alpha_part_449_10, alpha_part_449_11, alpha_part_449_12, alpha_part_449_13, alpha_part_449_14, alpha_part_449_15, alpha_part_449_16, alpha_part_449_17, alpha_part_449_18, alpha_part_449_19, alpha_part_449_20, alpha_part_449_21, alpha_part_449_22, alpha_part_449_23, alpha_part_449_24, alpha_part_449_25, alpha_part_449_26]
  decide +kernel

theorem alpha_part_450_0 : alphaPart 450 0 = 6701986476324619627932415 := by decide +kernel
theorem alpha_part_450_1 : alphaPart 450 1 = 7523327183836325156604834 := by decide +kernel
theorem alpha_part_450_2 : alphaPart 450 2 = 8481438196527328641611588 := by decide +kernel
theorem alpha_part_450_3 : alphaPart 450 3 = 7704848133393250616747437 := by decide +kernel
theorem alpha_part_450_4 : alphaPart 450 4 = 7180507704661431069641483 := by decide +kernel
theorem alpha_part_450_5 : alphaPart 450 5 = 7222518101673870714747270 := by decide +kernel
theorem alpha_part_450_6 : alphaPart 450 6 = 7517853408994245862966627 := by decide +kernel
theorem alpha_part_450_7 : alphaPart 450 7 = 4169818816458948968701769 := by decide +kernel
theorem alpha_part_450_8 : alphaPart 450 8 = 6917602524630439230496408 := by decide +kernel
theorem alpha_part_450_9 : alphaPart 450 9 = 6367974712134806748730272 := by decide +kernel
theorem alpha_part_450_10 : alphaPart 450 10 = 7161862593584636190864963 := by decide +kernel
theorem alpha_part_450_11 : alphaPart 450 11 = 7466654304361485320215328 := by decide +kernel
theorem alpha_part_450_12 : alphaPart 450 12 = 6474664033658344899708720 := by decide +kernel
theorem alpha_part_450_13 : alphaPart 450 13 = 4917463355826261420244319 := by decide +kernel
theorem alpha_part_450_14 : alphaPart 450 14 = 4693641329203818622555125 := by decide +kernel
theorem alpha_part_450_15 : alphaPart 450 15 = 7376818746337823754957624 := by decide +kernel
theorem alpha_part_450_16 : alphaPart 450 16 = 5491682622538658748630058 := by decide +kernel
theorem alpha_part_450_17 : alphaPart 450 17 = 5843570223174765038695703 := by decide +kernel
theorem alpha_part_450_18 : alphaPart 450 18 = 7691984088718450465331267 := by decide +kernel
theorem alpha_part_450_19 : alphaPart 450 19 = 6934313029363241795196635 := by decide +kernel
theorem alpha_part_450_20 : alphaPart 450 20 = 6139602051504952752961873 := by decide +kernel
theorem alpha_part_450_21 : alphaPart 450 21 = 5551514818353649646296373 := by decide +kernel
theorem alpha_part_450_22 : alphaPart 450 22 = 7366006742103092109018421 := by decide +kernel
theorem alpha_part_450_23 : alphaPart 450 23 = 5678333401174603147029391 := by decide +kernel
theorem alpha_part_450_24 : alphaPart 450 24 = 5017436695764008160116951 := by decide +kernel
theorem alpha_part_450_25 : alphaPart 450 25 = 5316735081818821641554194 := by decide +kernel
theorem alpha_part_450_26 : alphaPart 450 26 = 6328641119347365242605155 := by decide +kernel

theorem alpha_row_450 : alphaRow 450 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_450_0, alpha_part_450_1, alpha_part_450_2, alpha_part_450_3, alpha_part_450_4, alpha_part_450_5, alpha_part_450_6, alpha_part_450_7, alpha_part_450_8, alpha_part_450_9, alpha_part_450_10, alpha_part_450_11, alpha_part_450_12, alpha_part_450_13, alpha_part_450_14, alpha_part_450_15, alpha_part_450_16, alpha_part_450_17, alpha_part_450_18, alpha_part_450_19, alpha_part_450_20, alpha_part_450_21, alpha_part_450_22, alpha_part_450_23, alpha_part_450_24, alpha_part_450_25, alpha_part_450_26]
  decide +kernel

theorem alpha_part_451_0 : alphaPart 451 0 = 5469750096361111867567911 := by decide +kernel
theorem alpha_part_451_1 : alphaPart 451 1 = 5374478589508893010668672 := by decide +kernel
theorem alpha_part_451_2 : alphaPart 451 2 = 8475268071739407989360322 := by decide +kernel
theorem alpha_part_451_3 : alphaPart 451 3 = 6566093082962976423068523 := by decide +kernel
theorem alpha_part_451_4 : alphaPart 451 4 = 8716166872972990734333791 := by decide +kernel
theorem alpha_part_451_5 : alphaPart 451 5 = 8313760045363323598631897 := by decide +kernel
theorem alpha_part_451_6 : alphaPart 451 6 = 7515980581399946686348853 := by decide +kernel
theorem alpha_part_451_7 : alphaPart 451 7 = 7143181469677828909614129 := by decide +kernel
theorem alpha_part_451_8 : alphaPart 451 8 = 6306087113510831237405531 := by decide +kernel
theorem alpha_part_451_9 : alphaPart 451 9 = 6527188260652682370422805 := by decide +kernel
theorem alpha_part_451_10 : alphaPart 451 10 = 5848366114392392464679919 := by decide +kernel
theorem alpha_part_451_11 : alphaPart 451 11 = 6776875419895450935550957 := by decide +kernel
theorem alpha_part_451_12 : alphaPart 451 12 = 6495932502799322529172920 := by decide +kernel
theorem alpha_part_451_13 : alphaPart 451 13 = 8611274925089212808277300 := by decide +kernel
theorem alpha_part_451_14 : alphaPart 451 14 = 7614660220770071795854101 := by decide +kernel
theorem alpha_part_451_15 : alphaPart 451 15 = 7212123859126621203493513 := by decide +kernel
theorem alpha_part_451_16 : alphaPart 451 16 = 7284891076753495080424020 := by decide +kernel
theorem alpha_part_451_17 : alphaPart 451 17 = 6336798531702232629261457 := by decide +kernel
theorem alpha_part_451_18 : alphaPart 451 18 = 7120683511930320603450266 := by decide +kernel
theorem alpha_part_451_19 : alphaPart 451 19 = 6692789885855114331600139 := by decide +kernel
theorem alpha_part_451_20 : alphaPart 451 20 = 8593550458680071693983082 := by decide +kernel
theorem alpha_part_451_21 : alphaPart 451 21 = 5904159781071165811987202 := by decide +kernel
theorem alpha_part_451_22 : alphaPart 451 22 = 6706351450635978885192814 := by decide +kernel
theorem alpha_part_451_23 : alphaPart 451 23 = 7301416443650461518297131 := by decide +kernel
theorem alpha_part_451_24 : alphaPart 451 24 = 5923658690676204455990655 := by decide +kernel
theorem alpha_part_451_25 : alphaPart 451 25 = 7333662171316512007295881 := by decide +kernel
theorem alpha_part_451_26 : alphaPart 451 26 = 5699543067928994394200981 := by decide +kernel

theorem alpha_row_451 : alphaRow 451 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_451_0, alpha_part_451_1, alpha_part_451_2, alpha_part_451_3, alpha_part_451_4, alpha_part_451_5, alpha_part_451_6, alpha_part_451_7, alpha_part_451_8, alpha_part_451_9, alpha_part_451_10, alpha_part_451_11, alpha_part_451_12, alpha_part_451_13, alpha_part_451_14, alpha_part_451_15, alpha_part_451_16, alpha_part_451_17, alpha_part_451_18, alpha_part_451_19, alpha_part_451_20, alpha_part_451_21, alpha_part_451_22, alpha_part_451_23, alpha_part_451_24, alpha_part_451_25, alpha_part_451_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
