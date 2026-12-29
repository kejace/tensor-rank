module

public import OctonionTensorRank.OctonionRank25Data
import Mathlib.Tactic

set_option Elab.async false
set_option trace.profiler true
set_option trace.profiler.threshold 2000

@[expose] public section
namespace OctonionTensorRank.Rank25Cert
set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem alpha_part_96_0 : alphaPart 96 0 = 672241663637947958923387144 := by
  decide +kernel

theorem alpha_part_96_1 : alphaPart 96 1 = 541445373905423013302755528 := by
  decide +kernel

theorem alpha_part_96_2 : alphaPart 96 2 = 686369463328696353308284648 := by
  decide +kernel

theorem alpha_part_96_3 : alphaPart 96 3 = 755325906325309165864052712 := by
  decide +kernel

theorem alpha_part_96_4 : alphaPart 96 4 = 585635789618571497742372260 := by
  decide +kernel

theorem alpha_part_96_5 : alphaPart 96 5 = 752674397532441335330675416 := by
  decide +kernel

theorem alpha_part_96_6 : alphaPart 96 6 = 430649540465787256174686664 := by
  decide +kernel

theorem alpha_part_96_7 : alphaPart 96 7 = 693100038034410691361486904 := by
  decide +kernel

theorem alpha_row_96 : alphaRow 96 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_96_0, alpha_part_96_1, alpha_part_96_2, alpha_part_96_3, alpha_part_96_4, alpha_part_96_5, alpha_part_96_6, alpha_part_96_7, alphaBound, Nat.zero_add]

theorem alpha_part_97_0 : alphaPart 97 0 = 362660207801773526385310324 := by
  decide +kernel

theorem alpha_part_97_1 : alphaPart 97 1 = 301888326689415533835511144 := by
  decide +kernel

theorem alpha_part_97_2 : alphaPart 97 2 = 373329177281284794960982248 := by
  decide +kernel

theorem alpha_part_97_3 : alphaPart 97 3 = 427204121856969169776087656 := by
  decide +kernel

theorem alpha_part_97_4 : alphaPart 97 4 = 318786179297188240323928124 := by
  decide +kernel

theorem alpha_part_97_5 : alphaPart 97 5 = 403121269496027102965852964 := by
  decide +kernel

theorem alpha_part_97_6 : alphaPart 97 6 = 238899337492233347490903608 := by
  decide +kernel

theorem alpha_part_97_7 : alphaPart 97 7 = 385538485221465249185883056 := by
  decide +kernel

theorem alpha_row_97 : alphaRow 97 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_97_0, alpha_part_97_1, alpha_part_97_2, alpha_part_97_3, alpha_part_97_4, alpha_part_97_5, alpha_part_97_6, alpha_part_97_7, alphaBound, Nat.zero_add]

theorem alpha_part_98_0 : alphaPart 98 0 = 1090226965575968663067896620 := by
  decide +kernel

theorem alpha_part_98_1 : alphaPart 98 1 = 896594409042033289231852120 := by
  decide +kernel

theorem alpha_part_98_2 : alphaPart 98 2 = 1112031845541056967666986548 := by
  decide +kernel

theorem alpha_part_98_3 : alphaPart 98 3 = 1307601415163700317774140532 := by
  decide +kernel

theorem alpha_part_98_4 : alphaPart 98 4 = 898477354529981959321146784 := by
  decide +kernel

theorem alpha_part_98_5 : alphaPart 98 5 = 1227574954655869453126800704 := by
  decide +kernel

theorem alpha_part_98_6 : alphaPart 98 6 = 775989158212234414560780520 := by
  decide +kernel

theorem alpha_part_98_7 : alphaPart 98 7 = 1253956492105355241354154624 := by
  decide +kernel

theorem alpha_row_98 : alphaRow 98 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_98_0, alpha_part_98_1, alpha_part_98_2, alpha_part_98_3, alpha_part_98_4, alpha_part_98_5, alpha_part_98_6, alpha_part_98_7, alphaBound, Nat.zero_add]

theorem alpha_part_99_0 : alphaPart 99 0 = 589146400166530712065734864 := by
  decide +kernel

theorem alpha_part_99_1 : alphaPart 99 1 = 524063430137330900485681520 := by
  decide +kernel

theorem alpha_part_99_2 : alphaPart 99 2 = 610447148331650861666234876 := by
  decide +kernel

theorem alpha_part_99_3 : alphaPart 99 3 = 746562411899455019955132268 := by
  decide +kernel

theorem alpha_part_99_4 : alphaPart 99 4 = 535815665644391888102968256 := by
  decide +kernel

theorem alpha_part_99_5 : alphaPart 99 5 = 671584881800132010880137752 := by
  decide +kernel

theorem alpha_part_99_6 : alphaPart 99 6 = 446144529073195522873797684 := by
  decide +kernel

theorem alpha_part_99_7 : alphaPart 99 7 = 676407897698148304348036832 := by
  decide +kernel

theorem alpha_row_99 : alphaRow 99 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_99_0, alpha_part_99_1, alpha_part_99_2, alpha_part_99_3, alpha_part_99_4, alpha_part_99_5, alpha_part_99_6, alpha_part_99_7, alphaBound, Nat.zero_add]

theorem alpha_part_100_0 : alphaPart 100 0 = 20678969193172665489005680 := by
  decide +kernel

theorem alpha_part_100_1 : alphaPart 100 1 = 21121772908296465571923232 := by
  decide +kernel

theorem alpha_part_100_2 : alphaPart 100 2 = 28523570154576953573361788 := by
  decide +kernel

theorem alpha_part_100_3 : alphaPart 100 3 = 27865097951521666400575584 := by
  decide +kernel

theorem alpha_part_100_4 : alphaPart 100 4 = 22465726718227682338945468 := by
  decide +kernel

theorem alpha_part_100_5 : alphaPart 100 5 = 28746181319785627062466256 := by
  decide +kernel

theorem alpha_part_100_6 : alphaPart 100 6 = 20162192020697367837164248 := by
  decide +kernel

theorem alpha_part_100_7 : alphaPart 100 7 = 34524041072448314707249356 := by
  decide +kernel

theorem alpha_row_100 : alphaRow 100 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_100_0, alpha_part_100_1, alpha_part_100_2, alpha_part_100_3, alpha_part_100_4, alpha_part_100_5, alpha_part_100_6, alpha_part_100_7, alphaBound, Nat.zero_add]

theorem alpha_part_101_0 : alphaPart 101 0 = 45772368514877129298941060 := by
  decide +kernel

theorem alpha_part_101_1 : alphaPart 101 1 = 30102103294950172301528676 := by
  decide +kernel

theorem alpha_part_101_2 : alphaPart 101 2 = 47252527429657303953870452 := by
  decide +kernel

theorem alpha_part_101_3 : alphaPart 101 3 = 46409780337428996537848428 := by
  decide +kernel

theorem alpha_part_101_4 : alphaPart 101 4 = 42352991014623057953982600 := by
  decide +kernel

theorem alpha_part_101_5 : alphaPart 101 5 = 58613701981759071937877040 := by
  decide +kernel

theorem alpha_part_101_6 : alphaPart 101 6 = 49999017228017749009928732 := by
  decide +kernel

theorem alpha_part_101_7 : alphaPart 101 7 = 43209621472121978599709764 := by
  decide +kernel

theorem alpha_row_101 : alphaRow 101 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_101_0, alpha_part_101_1, alpha_part_101_2, alpha_part_101_3, alpha_part_101_4, alpha_part_101_5, alpha_part_101_6, alpha_part_101_7, alphaBound, Nat.zero_add]

theorem alpha_part_102_0 : alphaPart 102 0 = 15174114471441489290433364 := by
  decide +kernel

theorem alpha_part_102_1 : alphaPart 102 1 = 18748684400983921668498788 := by
  decide +kernel

theorem alpha_part_102_2 : alphaPart 102 2 = 14416603906199197264147016 := by
  decide +kernel

theorem alpha_part_102_3 : alphaPart 102 3 = 10116552923133226572636684 := by
  decide +kernel

theorem alpha_part_102_4 : alphaPart 102 4 = 18061940317519484646735336 := by
  decide +kernel

theorem alpha_part_102_5 : alphaPart 102 5 = 16752638529499632874462128 := by
  decide +kernel

theorem alpha_part_102_6 : alphaPart 102 6 = 15079707318339253032066972 := by
  decide +kernel

theorem alpha_part_102_7 : alphaPart 102 7 = 13114581260956881117200196 := by
  decide +kernel

theorem alpha_row_102 : alphaRow 102 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_102_0, alpha_part_102_1, alpha_part_102_2, alpha_part_102_3, alpha_part_102_4, alpha_part_102_5, alpha_part_102_6, alpha_part_102_7, alphaBound, Nat.zero_add]

theorem alpha_part_103_0 : alphaPart 103 0 = 14539165178529374583556428 := by
  decide +kernel

theorem alpha_part_103_1 : alphaPart 103 1 = 16326281034442286053379308 := by
  decide +kernel

theorem alpha_part_103_2 : alphaPart 103 2 = 15352223686877449127868412 := by
  decide +kernel

theorem alpha_part_103_3 : alphaPart 103 3 = 10688584552106400778557812 := by
  decide +kernel

theorem alpha_part_103_4 : alphaPart 103 4 = 12055500553203716095766016 := by
  decide +kernel

theorem alpha_part_103_5 : alphaPart 103 5 = 10581373821496030098958912 := by
  decide +kernel

theorem alpha_part_103_6 : alphaPart 103 6 = 12625019432729783094641636 := by
  decide +kernel

theorem alpha_part_103_7 : alphaPart 103 7 = 11940204271698143328039620 := by
  decide +kernel

theorem alpha_row_103 : alphaRow 103 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_103_0, alpha_part_103_1, alpha_part_103_2, alpha_part_103_3, alpha_part_103_4, alpha_part_103_5, alpha_part_103_6, alpha_part_103_7, alphaBound, Nat.zero_add]

theorem alpha_part_104_0 : alphaPart 104 0 = 309924004246457116752362356 := by
  decide +kernel

theorem alpha_part_104_1 : alphaPart 104 1 = 301450652731019149178997336 := by
  decide +kernel

theorem alpha_part_104_2 : alphaPart 104 2 = 289281948948558633761323120 := by
  decide +kernel

theorem alpha_part_104_3 : alphaPart 104 3 = 380052896070495766310295124 := by
  decide +kernel

theorem alpha_part_104_4 : alphaPart 104 4 = 265189203916241029113888968 := by
  decide +kernel

theorem alpha_part_104_5 : alphaPart 104 5 = 419271682447685931688249544 := by
  decide +kernel

theorem alpha_part_104_6 : alphaPart 104 6 = 326004782055669383782612876 := by
  decide +kernel

theorem alpha_part_104_7 : alphaPart 104 7 = 275071176480137868609220512 := by
  decide +kernel

theorem alpha_row_104 : alphaRow 104 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_104_0, alpha_part_104_1, alpha_part_104_2, alpha_part_104_3, alpha_part_104_4, alpha_part_104_5, alpha_part_104_6, alpha_part_104_7, alphaBound, Nat.zero_add]

theorem alpha_part_105_0 : alphaPart 105 0 = 658189048702542675296433284 := by
  decide +kernel

theorem alpha_part_105_1 : alphaPart 105 1 = 647534324423007626989051004 := by
  decide +kernel

theorem alpha_part_105_2 : alphaPart 105 2 = 574669688419818875945689152 := by
  decide +kernel

theorem alpha_part_105_3 : alphaPart 105 3 = 725275838955784947031628376 := by
  decide +kernel

theorem alpha_part_105_4 : alphaPart 105 4 = 548469435652922938226767536 := by
  decide +kernel

theorem alpha_part_105_5 : alphaPart 105 5 = 593945067314015124026058272 := by
  decide +kernel

theorem alpha_part_105_6 : alphaPart 105 6 = 657015057852819987638014604 := by
  decide +kernel

theorem alpha_part_105_7 : alphaPart 105 7 = 737343583579780755958193900 := by
  decide +kernel

theorem alpha_row_105 : alphaRow 105 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_105_0, alpha_part_105_1, alpha_part_105_2, alpha_part_105_3, alpha_part_105_4, alpha_part_105_5, alpha_part_105_6, alpha_part_105_7, alphaBound, Nat.zero_add]

theorem alpha_part_106_0 : alphaPart 106 0 = 76073052375512454506211168 := by
  decide +kernel

theorem alpha_part_106_1 : alphaPart 106 1 = 78816321216620107352379592 := by
  decide +kernel

theorem alpha_part_106_2 : alphaPart 106 2 = 71532306696131132920058520 := by
  decide +kernel

theorem alpha_part_106_3 : alphaPart 106 3 = 100847137073533730477098164 := by
  decide +kernel

theorem alpha_part_106_4 : alphaPart 106 4 = 70117602037772104293174932 := by
  decide +kernel

theorem alpha_part_106_5 : alphaPart 106 5 = 103484408942765525289864508 := by
  decide +kernel

theorem alpha_part_106_6 : alphaPart 106 6 = 85029702545871013761051256 := by
  decide +kernel

theorem alpha_part_106_7 : alphaPart 106 7 = 69886285862486409557385188 := by
  decide +kernel

theorem alpha_row_106 : alphaRow 106 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_106_0, alpha_part_106_1, alpha_part_106_2, alpha_part_106_3, alpha_part_106_4, alpha_part_106_5, alpha_part_106_6, alpha_part_106_7, alphaBound, Nat.zero_add]

theorem alpha_part_107_0 : alphaPart 107 0 = 170694981988563771329342692 := by
  decide +kernel

theorem alpha_part_107_1 : alphaPart 107 1 = 175703121934634333456357684 := by
  decide +kernel

theorem alpha_part_107_2 : alphaPart 107 2 = 154523576799604071677996324 := by
  decide +kernel

theorem alpha_part_107_3 : alphaPart 107 3 = 190195111521972524994575632 := by
  decide +kernel

theorem alpha_part_107_4 : alphaPart 107 4 = 151246041061262802477905520 := by
  decide +kernel

theorem alpha_part_107_5 : alphaPart 107 5 = 152794910180657617595472128 := by
  decide +kernel

theorem alpha_part_107_6 : alphaPart 107 6 = 166513632381064672262536588 := by
  decide +kernel

theorem alpha_part_107_7 : alphaPart 107 7 = 184508502234615777899672628 := by
  decide +kernel

theorem alpha_row_107 : alphaRow 107 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_107_0, alpha_part_107_1, alpha_part_107_2, alpha_part_107_3, alpha_part_107_4, alpha_part_107_5, alpha_part_107_6, alpha_part_107_7, alphaBound, Nat.zero_add]

theorem alpha_part_108_0 : alphaPart 108 0 = 30610591818079522925438116 := by
  decide +kernel

theorem alpha_part_108_1 : alphaPart 108 1 = 29384018409652957362559596 := by
  decide +kernel

theorem alpha_part_108_2 : alphaPart 108 2 = 25611871466172744483010928 := by
  decide +kernel

theorem alpha_part_108_3 : alphaPart 108 3 = 28228987120248962568200668 := by
  decide +kernel

theorem alpha_part_108_4 : alphaPart 108 4 = 26477073222302666516630072 := by
  decide +kernel

theorem alpha_part_108_5 : alphaPart 108 5 = 29724057718635888062456352 := by
  decide +kernel

theorem alpha_part_108_6 : alphaPart 108 6 = 23576983804117555478812216 := by
  decide +kernel

theorem alpha_part_108_7 : alphaPart 108 7 = 31436117054132399611914068 := by
  decide +kernel

theorem alpha_row_108 : alphaRow 108 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_108_0, alpha_part_108_1, alpha_part_108_2, alpha_part_108_3, alpha_part_108_4, alpha_part_108_5, alpha_part_108_6, alpha_part_108_7, alphaBound, Nat.zero_add]

theorem alpha_part_109_0 : alphaPart 109 0 = 36863186829722568106778320 := by
  decide +kernel

theorem alpha_part_109_1 : alphaPart 109 1 = 43403901401810315507713916 := by
  decide +kernel

theorem alpha_part_109_2 : alphaPart 109 2 = 48720285650536658963983104 := by
  decide +kernel

theorem alpha_part_109_3 : alphaPart 109 3 = 38107755385622325514377340 := by
  decide +kernel

theorem alpha_part_109_4 : alphaPart 109 4 = 53691869712942669427217508 := by
  decide +kernel

theorem alpha_part_109_5 : alphaPart 109 5 = 42874646457444445113709924 := by
  decide +kernel

theorem alpha_part_109_6 : alphaPart 109 6 = 32661863103566718023092956 := by
  decide +kernel

theorem alpha_part_109_7 : alphaPart 109 7 = 43545268885195261794093148 := by
  decide +kernel

theorem alpha_row_109 : alphaRow 109 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_109_0, alpha_part_109_1, alpha_part_109_2, alpha_part_109_3, alpha_part_109_4, alpha_part_109_5, alpha_part_109_6, alpha_part_109_7, alphaBound, Nat.zero_add]

theorem alpha_part_110_0 : alphaPart 110 0 = 18691353209646927523499280 := by
  decide +kernel

theorem alpha_part_110_1 : alphaPart 110 1 = 30599551859505034536690340 := by
  decide +kernel

theorem alpha_part_110_2 : alphaPart 110 2 = 23912827011128843531893216 := by
  decide +kernel

theorem alpha_part_110_3 : alphaPart 110 3 = 37437295832400141168534936 := by
  decide +kernel

theorem alpha_part_110_4 : alphaPart 110 4 = 32579960803952639612753816 := by
  decide +kernel

theorem alpha_part_110_5 : alphaPart 110 5 = 33662239080599694595987744 := by
  decide +kernel

theorem alpha_part_110_6 : alphaPart 110 6 = 29528651347744728013284352 := by
  decide +kernel

theorem alpha_part_110_7 : alphaPart 110 7 = 43670037332710771452973560 := by
  decide +kernel

theorem alpha_row_110 : alphaRow 110 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_110_0, alpha_part_110_1, alpha_part_110_2, alpha_part_110_3, alpha_part_110_4, alpha_part_110_5, alpha_part_110_6, alpha_part_110_7, alphaBound, Nat.zero_add]

theorem alpha_part_111_0 : alphaPart 111 0 = 31724927140506531253920612 := by
  decide +kernel

theorem alpha_part_111_1 : alphaPart 111 1 = 35867765575506722301617196 := by
  decide +kernel

theorem alpha_part_111_2 : alphaPart 111 2 = 45166340552879230427536360 := by
  decide +kernel

theorem alpha_part_111_3 : alphaPart 111 3 = 43458669848967468741126820 := by
  decide +kernel

theorem alpha_part_111_4 : alphaPart 111 4 = 43183027414538555966418592 := by
  decide +kernel

theorem alpha_part_111_5 : alphaPart 111 5 = 44465084452156359032179352 := by
  decide +kernel

theorem alpha_part_111_6 : alphaPart 111 6 = 37932742100165653391340512 := by
  decide +kernel

theorem alpha_part_111_7 : alphaPart 111 7 = 48836412171837148017461040 := by
  decide +kernel

theorem alpha_row_111 : alphaRow 111 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_111_0, alpha_part_111_1, alpha_part_111_2, alpha_part_111_3, alpha_part_111_4, alpha_part_111_5, alpha_part_111_6, alpha_part_111_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
