module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_80_0 : alphaPart 80 0 = 8496415948571300370240413 := by decide +kernel
theorem alpha_part_80_1 : alphaPart 80 1 = 6687518523024392893177480 := by decide +kernel
theorem alpha_part_80_2 : alphaPart 80 2 = 7078068323236496782623211 := by decide +kernel
theorem alpha_part_80_3 : alphaPart 80 3 = 7072735484120779498698657 := by decide +kernel
theorem alpha_part_80_4 : alphaPart 80 4 = 7120191871580696646569314 := by decide +kernel
theorem alpha_part_80_5 : alphaPart 80 5 = 6662096219980113113494920 := by decide +kernel
theorem alpha_part_80_6 : alphaPart 80 6 = 6113366685261372788908906 := by decide +kernel
theorem alpha_part_80_7 : alphaPart 80 7 = 6774450426931118666881236 := by decide +kernel
theorem alpha_part_80_8 : alphaPart 80 8 = 6988806046509037553414121 := by decide +kernel
theorem alpha_part_80_9 : alphaPart 80 9 = 7719498040962959595375333 := by decide +kernel
theorem alpha_part_80_10 : alphaPart 80 10 = 7981758497917048931498645 := by decide +kernel
theorem alpha_part_80_11 : alphaPart 80 11 = 6003101065323798633214565 := by decide +kernel
theorem alpha_part_80_12 : alphaPart 80 12 = 8004051413129658905402622 := by decide +kernel
theorem alpha_part_80_13 : alphaPart 80 13 = 6373979086850442943190324 := by decide +kernel
theorem alpha_part_80_14 : alphaPart 80 14 = 8336469168806995349041109 := by decide +kernel
theorem alpha_part_80_15 : alphaPart 80 15 = 5999873117510865143913430 := by decide +kernel
theorem alpha_part_80_16 : alphaPart 80 16 = 6617412057992145273357463 := by decide +kernel
theorem alpha_part_80_17 : alphaPart 80 17 = 7310932348919476245723385 := by decide +kernel
theorem alpha_part_80_18 : alphaPart 80 18 = 6342267384109140301352462 := by decide +kernel
theorem alpha_part_80_19 : alphaPart 80 19 = 6225780624535850129321309 := by decide +kernel
theorem alpha_part_80_20 : alphaPart 80 20 = 5905706386404110497157640 := by decide +kernel
theorem alpha_part_80_21 : alphaPart 80 21 = 10701239599029147638195947 := by decide +kernel
theorem alpha_part_80_22 : alphaPart 80 22 = 6893543855928847023523372 := by decide +kernel
theorem alpha_part_80_23 : alphaPart 80 23 = 8514889087849222462796510 := by decide +kernel
theorem alpha_part_80_24 : alphaPart 80 24 = 6415276982087229813568595 := by decide +kernel
theorem alpha_part_80_25 : alphaPart 80 25 = 8812239334029396380698721 := by decide +kernel
theorem alpha_part_80_26 : alphaPart 80 26 = 6952593011819241480783517 := by decide +kernel

theorem alpha_row_80 : alphaRow 80 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_80_0, alpha_part_80_1, alpha_part_80_2, alpha_part_80_3, alpha_part_80_4, alpha_part_80_5, alpha_part_80_6, alpha_part_80_7, alpha_part_80_8, alpha_part_80_9, alpha_part_80_10, alpha_part_80_11, alpha_part_80_12, alpha_part_80_13, alpha_part_80_14, alpha_part_80_15, alpha_part_80_16, alpha_part_80_17, alpha_part_80_18, alpha_part_80_19, alpha_part_80_20, alpha_part_80_21, alpha_part_80_22, alpha_part_80_23, alpha_part_80_24, alpha_part_80_25, alpha_part_80_26]
  decide +kernel

theorem alpha_part_81_0 : alphaPart 81 0 = 7033570248317235760771243 := by decide +kernel
theorem alpha_part_81_1 : alphaPart 81 1 = 6946066269119094151446064 := by decide +kernel
theorem alpha_part_81_2 : alphaPart 81 2 = 8551480268235779737397766 := by decide +kernel
theorem alpha_part_81_3 : alphaPart 81 3 = 9338147446370942525627878 := by decide +kernel
theorem alpha_part_81_4 : alphaPart 81 4 = 7237627245444813135002645 := by decide +kernel
theorem alpha_part_81_5 : alphaPart 81 5 = 8207426545521316645047905 := by decide +kernel
theorem alpha_part_81_6 : alphaPart 81 6 = 7329065173059091973604799 := by decide +kernel
theorem alpha_part_81_7 : alphaPart 81 7 = 6322803699236490965377630 := by decide +kernel
theorem alpha_part_81_8 : alphaPart 81 8 = 7721058147339860067702191 := by decide +kernel
theorem alpha_part_81_9 : alphaPart 81 9 = 7437503381100399858813690 := by decide +kernel
theorem alpha_part_81_10 : alphaPart 81 10 = 8316403706743171664234015 := by decide +kernel
theorem alpha_part_81_11 : alphaPart 81 11 = 7186698025595707171596287 := by decide +kernel
theorem alpha_part_81_12 : alphaPart 81 12 = 6975250146898545819475393 := by decide +kernel
theorem alpha_part_81_13 : alphaPart 81 13 = 7833341453078916324183455 := by decide +kernel
theorem alpha_part_81_14 : alphaPart 81 14 = 7161330471529071725243995 := by decide +kernel
theorem alpha_part_81_15 : alphaPart 81 15 = 10361956707561471585316830 := by decide +kernel
theorem alpha_part_81_16 : alphaPart 81 16 = 5892921976951207824169112 := by decide +kernel
theorem alpha_part_81_17 : alphaPart 81 17 = 9255326655390580820630391 := by decide +kernel
theorem alpha_part_81_18 : alphaPart 81 18 = 7015445654686146963734178 := by decide +kernel
theorem alpha_part_81_19 : alphaPart 81 19 = 8789509657423037575422979 := by decide +kernel
theorem alpha_part_81_20 : alphaPart 81 20 = 6282814100833683241250269 := by decide +kernel
theorem alpha_part_81_21 : alphaPart 81 21 = 8758125336739385603544765 := by decide +kernel
theorem alpha_part_81_22 : alphaPart 81 22 = 8217070244096599045473031 := by decide +kernel
theorem alpha_part_81_23 : alphaPart 81 23 = 7931067421387786580254384 := by decide +kernel
theorem alpha_part_81_24 : alphaPart 81 24 = 7356433475592981036472155 := by decide +kernel
theorem alpha_part_81_25 : alphaPart 81 25 = 9786094984359569904452484 := by decide +kernel
theorem alpha_part_81_26 : alphaPart 81 26 = 7207354868751369076053897 := by decide +kernel

theorem alpha_row_81 : alphaRow 81 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_81_0, alpha_part_81_1, alpha_part_81_2, alpha_part_81_3, alpha_part_81_4, alpha_part_81_5, alpha_part_81_6, alpha_part_81_7, alpha_part_81_8, alpha_part_81_9, alpha_part_81_10, alpha_part_81_11, alpha_part_81_12, alpha_part_81_13, alpha_part_81_14, alpha_part_81_15, alpha_part_81_16, alpha_part_81_17, alpha_part_81_18, alpha_part_81_19, alpha_part_81_20, alpha_part_81_21, alpha_part_81_22, alpha_part_81_23, alpha_part_81_24, alpha_part_81_25, alpha_part_81_26]
  decide +kernel

theorem alpha_part_82_0 : alphaPart 82 0 = 7855670340893855488949533 := by decide +kernel
theorem alpha_part_82_1 : alphaPart 82 1 = 9979792998858640235746261 := by decide +kernel
theorem alpha_part_82_2 : alphaPart 82 2 = 10362948018552561077492277 := by decide +kernel
theorem alpha_part_82_3 : alphaPart 82 3 = 8499416740544548558804374 := by decide +kernel
theorem alpha_part_82_4 : alphaPart 82 4 = 11001236809148658518170079 := by decide +kernel
theorem alpha_part_82_5 : alphaPart 82 5 = 10586359149031859049158546 := by decide +kernel
theorem alpha_part_82_6 : alphaPart 82 6 = 9088669667437516515662605 := by decide +kernel
theorem alpha_part_82_7 : alphaPart 82 7 = 7665297354201399434533454 := by decide +kernel
theorem alpha_part_82_8 : alphaPart 82 8 = 8997937439217832737644403 := by decide +kernel
theorem alpha_part_82_9 : alphaPart 82 9 = 7895431568313480035533944 := by decide +kernel
theorem alpha_part_82_10 : alphaPart 82 10 = 9412034509828094074578433 := by decide +kernel
theorem alpha_part_82_11 : alphaPart 82 11 = 8537906157804413925265940 := by decide +kernel
theorem alpha_part_82_12 : alphaPart 82 12 = 8625993976192005762419634 := by decide +kernel
theorem alpha_part_82_13 : alphaPart 82 13 = 10018742708108916001429840 := by decide +kernel
theorem alpha_part_82_14 : alphaPart 82 14 = 9552384362669492491753669 := by decide +kernel
theorem alpha_part_82_15 : alphaPart 82 15 = 11672938465639350910692794 := by decide +kernel
theorem alpha_part_82_16 : alphaPart 82 16 = 10167994957538215979279148 := by decide +kernel
theorem alpha_part_82_17 : alphaPart 82 17 = 8554779866948354373801293 := by decide +kernel
theorem alpha_part_82_18 : alphaPart 82 18 = 10373927479810851026739032 := by decide +kernel
theorem alpha_part_82_19 : alphaPart 82 19 = 10293306445782887875530911 := by decide +kernel
theorem alpha_part_82_20 : alphaPart 82 20 = 10778696125722365174368254 := by decide +kernel
theorem alpha_part_82_21 : alphaPart 82 21 = 8502672294774868055791060 := by decide +kernel
theorem alpha_part_82_22 : alphaPart 82 22 = 9858754351273679010170865 := by decide +kernel
theorem alpha_part_82_23 : alphaPart 82 23 = 8629731236534102100804682 := by decide +kernel
theorem alpha_part_82_24 : alphaPart 82 24 = 8838739244230864251242933 := by decide +kernel
theorem alpha_part_82_25 : alphaPart 82 25 = 10787093501451413803361020 := by decide +kernel
theorem alpha_part_82_26 : alphaPart 82 26 = 7223175575482010607724645 := by decide +kernel

theorem alpha_row_82 : alphaRow 82 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_82_0, alpha_part_82_1, alpha_part_82_2, alpha_part_82_3, alpha_part_82_4, alpha_part_82_5, alpha_part_82_6, alpha_part_82_7, alpha_part_82_8, alpha_part_82_9, alpha_part_82_10, alpha_part_82_11, alpha_part_82_12, alpha_part_82_13, alpha_part_82_14, alpha_part_82_15, alpha_part_82_16, alpha_part_82_17, alpha_part_82_18, alpha_part_82_19, alpha_part_82_20, alpha_part_82_21, alpha_part_82_22, alpha_part_82_23, alpha_part_82_24, alpha_part_82_25, alpha_part_82_26]
  decide +kernel

theorem alpha_part_83_0 : alphaPart 83 0 = 9127657041214325200709103 := by decide +kernel
theorem alpha_part_83_1 : alphaPart 83 1 = 7863860752468631524626645 := by decide +kernel
theorem alpha_part_83_2 : alphaPart 83 2 = 7012804846294803216956035 := by decide +kernel
theorem alpha_part_83_3 : alphaPart 83 3 = 5505804911706263763208042 := by decide +kernel
theorem alpha_part_83_4 : alphaPart 83 4 = 8084205947236962466850739 := by decide +kernel
theorem alpha_part_83_5 : alphaPart 83 5 = 8550640470030896549596838 := by decide +kernel
theorem alpha_part_83_6 : alphaPart 83 6 = 7391414281366188428767399 := by decide +kernel
theorem alpha_part_83_7 : alphaPart 83 7 = 9258302030250879562618399 := by decide +kernel
theorem alpha_part_83_8 : alphaPart 83 8 = 8586305020006461143695567 := by decide +kernel
theorem alpha_part_83_9 : alphaPart 83 9 = 8764730315778883399638279 := by decide +kernel
theorem alpha_part_83_10 : alphaPart 83 10 = 6440621703536450384358938 := by decide +kernel
theorem alpha_part_83_11 : alphaPart 83 11 = 8399057453652652172652088 := by decide +kernel
theorem alpha_part_83_12 : alphaPart 83 12 = 8599958126386245317589453 := by decide +kernel
theorem alpha_part_83_13 : alphaPart 83 13 = 5293425245332465134763642 := by decide +kernel
theorem alpha_part_83_14 : alphaPart 83 14 = 8271547635118856594982697 := by decide +kernel
theorem alpha_part_83_15 : alphaPart 83 15 = 10284841833986278236088091 := by decide +kernel
theorem alpha_part_83_16 : alphaPart 83 16 = 8372244231745788735674556 := by decide +kernel
theorem alpha_part_83_17 : alphaPart 83 17 = 8284846516418794847423456 := by decide +kernel
theorem alpha_part_83_18 : alphaPart 83 18 = 8506668556919990117893824 := by decide +kernel
theorem alpha_part_83_19 : alphaPart 83 19 = 7213099700325349528395529 := by decide +kernel
theorem alpha_part_83_20 : alphaPart 83 20 = 7483266227788065908484643 := by decide +kernel
theorem alpha_part_83_21 : alphaPart 83 21 = 9661339621235650271329041 := by decide +kernel
theorem alpha_part_83_22 : alphaPart 83 22 = 8963774705635920468253293 := by decide +kernel
theorem alpha_part_83_23 : alphaPart 83 23 = 10871557972422650084772286 := by decide +kernel
theorem alpha_part_83_24 : alphaPart 83 24 = 6870885933002242383082219 := by decide +kernel
theorem alpha_part_83_25 : alphaPart 83 25 = 8585645661613300014964640 := by decide +kernel
theorem alpha_part_83_26 : alphaPart 83 26 = 9536512380526725982820134 := by decide +kernel

theorem alpha_row_83 : alphaRow 83 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_83_0, alpha_part_83_1, alpha_part_83_2, alpha_part_83_3, alpha_part_83_4, alpha_part_83_5, alpha_part_83_6, alpha_part_83_7, alpha_part_83_8, alpha_part_83_9, alpha_part_83_10, alpha_part_83_11, alpha_part_83_12, alpha_part_83_13, alpha_part_83_14, alpha_part_83_15, alpha_part_83_16, alpha_part_83_17, alpha_part_83_18, alpha_part_83_19, alpha_part_83_20, alpha_part_83_21, alpha_part_83_22, alpha_part_83_23, alpha_part_83_24, alpha_part_83_25, alpha_part_83_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
