module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_16_0 : alphaPart 16 0 = 6826816162206829285194749 := by decide +kernel
theorem alpha_part_16_1 : alphaPart 16 1 = 7006964772877486555587493 := by decide +kernel
theorem alpha_part_16_2 : alphaPart 16 2 = 8800060562281430658079668 := by decide +kernel
theorem alpha_part_16_3 : alphaPart 16 3 = 8144832674475504625861094 := by decide +kernel
theorem alpha_part_16_4 : alphaPart 16 4 = 6545492563252057789907658 := by decide +kernel
theorem alpha_part_16_5 : alphaPart 16 5 = 7307856478976986256371463 := by decide +kernel
theorem alpha_part_16_6 : alphaPart 16 6 = 8574585798035562689266239 := by decide +kernel
theorem alpha_part_16_7 : alphaPart 16 7 = 7930063356834776633415080 := by decide +kernel
theorem alpha_part_16_8 : alphaPart 16 8 = 7059147740396579667932301 := by decide +kernel
theorem alpha_part_16_9 : alphaPart 16 9 = 8024895115757634584237404 := by decide +kernel
theorem alpha_part_16_10 : alphaPart 16 10 = 6528903338156168315590832 := by decide +kernel
theorem alpha_part_16_11 : alphaPart 16 11 = 10780922260198951211319811 := by decide +kernel
theorem alpha_part_16_12 : alphaPart 16 12 = 8651533867121116264599527 := by decide +kernel
theorem alpha_part_16_13 : alphaPart 16 13 = 10143086383323249775222141 := by decide +kernel
theorem alpha_part_16_14 : alphaPart 16 14 = 8671892001119265727987140 := by decide +kernel
theorem alpha_part_16_15 : alphaPart 16 15 = 8452159062994379523477219 := by decide +kernel
theorem alpha_part_16_16 : alphaPart 16 16 = 8614812124027480974203222 := by decide +kernel
theorem alpha_part_16_17 : alphaPart 16 17 = 8032259921448116642340370 := by decide +kernel
theorem alpha_part_16_18 : alphaPart 16 18 = 8887351879934019557073342 := by decide +kernel
theorem alpha_part_16_19 : alphaPart 16 19 = 9332170819912741383384567 := by decide +kernel
theorem alpha_part_16_20 : alphaPart 16 20 = 6214752508286095932157917 := by decide +kernel
theorem alpha_part_16_21 : alphaPart 16 21 = 8618049092682257135184853 := by decide +kernel
theorem alpha_part_16_22 : alphaPart 16 22 = 8116600199785481118529858 := by decide +kernel
theorem alpha_part_16_23 : alphaPart 16 23 = 8953929741117826309086011 := by decide +kernel
theorem alpha_part_16_24 : alphaPart 16 24 = 9252437005062200641267169 := by decide +kernel
theorem alpha_part_16_25 : alphaPart 16 25 = 9368845583921436085521708 := by decide +kernel
theorem alpha_part_16_26 : alphaPart 16 26 = 7014201368626345467597667 := by decide +kernel

theorem alpha_row_16 : alphaRow 16 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_16_0, alpha_part_16_1, alpha_part_16_2, alpha_part_16_3, alpha_part_16_4, alpha_part_16_5, alpha_part_16_6, alpha_part_16_7, alpha_part_16_8, alpha_part_16_9, alpha_part_16_10, alpha_part_16_11, alpha_part_16_12, alpha_part_16_13, alpha_part_16_14, alpha_part_16_15, alpha_part_16_16, alpha_part_16_17, alpha_part_16_18, alpha_part_16_19, alpha_part_16_20, alpha_part_16_21, alpha_part_16_22, alpha_part_16_23, alpha_part_16_24, alpha_part_16_25, alpha_part_16_26]
  decide +kernel

theorem alpha_part_17_0 : alphaPart 17 0 = 6222504992480106932212190 := by decide +kernel
theorem alpha_part_17_1 : alphaPart 17 1 = 6545058156333715898571116 := by decide +kernel
theorem alpha_part_17_2 : alphaPart 17 2 = 6565255655930563446854044 := by decide +kernel
theorem alpha_part_17_3 : alphaPart 17 3 = 6671343525146920783310026 := by decide +kernel
theorem alpha_part_17_4 : alphaPart 17 4 = 7119866654768056707528428 := by decide +kernel
theorem alpha_part_17_5 : alphaPart 17 5 = 8793073332838239293834156 := by decide +kernel
theorem alpha_part_17_6 : alphaPart 17 6 = 6808583906810613907608114 := by decide +kernel
theorem alpha_part_17_7 : alphaPart 17 7 = 8816723120872448819597520 := by decide +kernel
theorem alpha_part_17_8 : alphaPart 17 8 = 7642966671375683961105593 := by decide +kernel
theorem alpha_part_17_9 : alphaPart 17 9 = 6027642694055634185196812 := by decide +kernel
theorem alpha_part_17_10 : alphaPart 17 10 = 6878473936224527407600229 := by decide +kernel
theorem alpha_part_17_11 : alphaPart 17 11 = 6064148614533419533138205 := by decide +kernel
theorem alpha_part_17_12 : alphaPart 17 12 = 5829642576999216716235929 := by decide +kernel
theorem alpha_part_17_13 : alphaPart 17 13 = 4596892769019329586610452 := by decide +kernel
theorem alpha_part_17_14 : alphaPart 17 14 = 7679363560321407061879847 := by decide +kernel
theorem alpha_part_17_15 : alphaPart 17 15 = 7365778374849440684457551 := by decide +kernel
theorem alpha_part_17_16 : alphaPart 17 16 = 6674235624026033581368542 := by decide +kernel
theorem alpha_part_17_17 : alphaPart 17 17 = 7997235555469014795450955 := by decide +kernel
theorem alpha_part_17_18 : alphaPart 17 18 = 6113366400039088458277860 := by decide +kernel
theorem alpha_part_17_19 : alphaPart 17 19 = 6352348436468484705724878 := by decide +kernel
theorem alpha_part_17_20 : alphaPart 17 20 = 6835908292114828236298857 := by decide +kernel
theorem alpha_part_17_21 : alphaPart 17 21 = 5767312502209750556274481 := by decide +kernel
theorem alpha_part_17_22 : alphaPart 17 22 = 7834189436510579635806316 := by decide +kernel
theorem alpha_part_17_23 : alphaPart 17 23 = 6681983988861184696914963 := by decide +kernel
theorem alpha_part_17_24 : alphaPart 17 24 = 5207949005541829597390661 := by decide +kernel
theorem alpha_part_17_25 : alphaPart 17 25 = 4778736470809538321834786 := by decide +kernel
theorem alpha_part_17_26 : alphaPart 17 26 = 7045173591437549619115695 := by decide +kernel

theorem alpha_row_17 : alphaRow 17 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_17_0, alpha_part_17_1, alpha_part_17_2, alpha_part_17_3, alpha_part_17_4, alpha_part_17_5, alpha_part_17_6, alpha_part_17_7, alpha_part_17_8, alpha_part_17_9, alpha_part_17_10, alpha_part_17_11, alpha_part_17_12, alpha_part_17_13, alpha_part_17_14, alpha_part_17_15, alpha_part_17_16, alpha_part_17_17, alpha_part_17_18, alpha_part_17_19, alpha_part_17_20, alpha_part_17_21, alpha_part_17_22, alpha_part_17_23, alpha_part_17_24, alpha_part_17_25, alpha_part_17_26]
  decide +kernel

theorem alpha_part_18_0 : alphaPart 18 0 = 8448573277884408804894802 := by decide +kernel
theorem alpha_part_18_1 : alphaPart 18 1 = 10747170020441711411715501 := by decide +kernel
theorem alpha_part_18_2 : alphaPart 18 2 = 8963890622329061513516778 := by decide +kernel
theorem alpha_part_18_3 : alphaPart 18 3 = 7654552962279243786902808 := by decide +kernel
theorem alpha_part_18_4 : alphaPart 18 4 = 9768564929735359101969321 := by decide +kernel
theorem alpha_part_18_5 : alphaPart 18 5 = 8006783414251004635186537 := by decide +kernel
theorem alpha_part_18_6 : alphaPart 18 6 = 6325593014153023878963723 := by decide +kernel
theorem alpha_part_18_7 : alphaPart 18 7 = 7050357500696169524237156 := by decide +kernel
theorem alpha_part_18_8 : alphaPart 18 8 = 10230886052350681784388510 := by decide +kernel
theorem alpha_part_18_9 : alphaPart 18 9 = 8299060448020906464982607 := by decide +kernel
theorem alpha_part_18_10 : alphaPart 18 10 = 6192311741123206164004759 := by decide +kernel
theorem alpha_part_18_11 : alphaPart 18 11 = 9201744133201885695661120 := by decide +kernel
theorem alpha_part_18_12 : alphaPart 18 12 = 7962342693172290398845970 := by decide +kernel
theorem alpha_part_18_13 : alphaPart 18 13 = 8381270506398079364029692 := by decide +kernel
theorem alpha_part_18_14 : alphaPart 18 14 = 9814909453608408489917814 := by decide +kernel
theorem alpha_part_18_15 : alphaPart 18 15 = 8901559093297585315381272 := by decide +kernel
theorem alpha_part_18_16 : alphaPart 18 16 = 8342961979272763996529453 := by decide +kernel
theorem alpha_part_18_17 : alphaPart 18 17 = 7892310788498398298082577 := by decide +kernel
theorem alpha_part_18_18 : alphaPart 18 18 = 8130638456834104078382346 := by decide +kernel
theorem alpha_part_18_19 : alphaPart 18 19 = 6953961832790762587522706 := by decide +kernel
theorem alpha_part_18_20 : alphaPart 18 20 = 8569851962900722787939880 := by decide +kernel
theorem alpha_part_18_21 : alphaPart 18 21 = 8134346258348781981757673 := by decide +kernel
theorem alpha_part_18_22 : alphaPart 18 22 = 8551504842622945380187063 := by decide +kernel
theorem alpha_part_18_23 : alphaPart 18 23 = 7684291067450455332280754 := by decide +kernel
theorem alpha_part_18_24 : alphaPart 18 24 = 8659802716488944509657714 := by decide +kernel
theorem alpha_part_18_25 : alphaPart 18 25 = 8586944861667912636920727 := by decide +kernel
theorem alpha_part_18_26 : alphaPart 18 26 = 8088937762249252672397726 := by decide +kernel

theorem alpha_row_18 : alphaRow 18 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_18_0, alpha_part_18_1, alpha_part_18_2, alpha_part_18_3, alpha_part_18_4, alpha_part_18_5, alpha_part_18_6, alpha_part_18_7, alpha_part_18_8, alpha_part_18_9, alpha_part_18_10, alpha_part_18_11, alpha_part_18_12, alpha_part_18_13, alpha_part_18_14, alpha_part_18_15, alpha_part_18_16, alpha_part_18_17, alpha_part_18_18, alpha_part_18_19, alpha_part_18_20, alpha_part_18_21, alpha_part_18_22, alpha_part_18_23, alpha_part_18_24, alpha_part_18_25, alpha_part_18_26]
  decide +kernel

theorem alpha_part_19_0 : alphaPart 19 0 = 8214313814866780441035840 := by decide +kernel
theorem alpha_part_19_1 : alphaPart 19 1 = 6917970451980164387259082 := by decide +kernel
theorem alpha_part_19_2 : alphaPart 19 2 = 6213725807837733896259196 := by decide +kernel
theorem alpha_part_19_3 : alphaPart 19 3 = 7851145625432658100886231 := by decide +kernel
theorem alpha_part_19_4 : alphaPart 19 4 = 10192260639343125467942834 := by decide +kernel
theorem alpha_part_19_5 : alphaPart 19 5 = 9079606109178554221378525 := by decide +kernel
theorem alpha_part_19_6 : alphaPart 19 6 = 7330067991449675579308470 := by decide +kernel
theorem alpha_part_19_7 : alphaPart 19 7 = 8471210904115192007751908 := by decide +kernel
theorem alpha_part_19_8 : alphaPart 19 8 = 7313645200172216100834573 := by decide +kernel
theorem alpha_part_19_9 : alphaPart 19 9 = 8027152170679957939683536 := by decide +kernel
theorem alpha_part_19_10 : alphaPart 19 10 = 9656742511945311670883994 := by decide +kernel
theorem alpha_part_19_11 : alphaPart 19 11 = 8050483755692507108501898 := by decide +kernel
theorem alpha_part_19_12 : alphaPart 19 12 = 8382882767657916577982823 := by decide +kernel
theorem alpha_part_19_13 : alphaPart 19 13 = 7366016218142503464473382 := by decide +kernel
theorem alpha_part_19_14 : alphaPart 19 14 = 6775493948807576961176995 := by decide +kernel
theorem alpha_part_19_15 : alphaPart 19 15 = 7982244874879816377975960 := by decide +kernel
theorem alpha_part_19_16 : alphaPart 19 16 = 8510420662616737663075633 := by decide +kernel
theorem alpha_part_19_17 : alphaPart 19 17 = 8729116362413743966848550 := by decide +kernel
theorem alpha_part_19_18 : alphaPart 19 18 = 9275063112801838682417067 := by decide +kernel
theorem alpha_part_19_19 : alphaPart 19 19 = 7794514191178779729880111 := by decide +kernel
theorem alpha_part_19_20 : alphaPart 19 20 = 7259529494307174834181360 := by decide +kernel
theorem alpha_part_19_21 : alphaPart 19 21 = 9387967208825326950541033 := by decide +kernel
theorem alpha_part_19_22 : alphaPart 19 22 = 7916076374470685712434615 := by decide +kernel
theorem alpha_part_19_23 : alphaPart 19 23 = 7035447047819003086595211 := by decide +kernel
theorem alpha_part_19_24 : alphaPart 19 24 = 8110936992615792489055837 := by decide +kernel
theorem alpha_part_19_25 : alphaPart 19 25 = 6770974278819671020690546 := by decide +kernel
theorem alpha_part_19_26 : alphaPart 19 26 = 6388863371357971599888620 := by decide +kernel

theorem alpha_row_19 : alphaRow 19 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_19_0, alpha_part_19_1, alpha_part_19_2, alpha_part_19_3, alpha_part_19_4, alpha_part_19_5, alpha_part_19_6, alpha_part_19_7, alpha_part_19_8, alpha_part_19_9, alpha_part_19_10, alpha_part_19_11, alpha_part_19_12, alpha_part_19_13, alpha_part_19_14, alpha_part_19_15, alpha_part_19_16, alpha_part_19_17, alpha_part_19_18, alpha_part_19_19, alpha_part_19_20, alpha_part_19_21, alpha_part_19_22, alpha_part_19_23, alpha_part_19_24, alpha_part_19_25, alpha_part_19_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
