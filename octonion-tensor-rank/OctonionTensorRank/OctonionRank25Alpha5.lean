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

theorem alpha_part_80_0 : alphaPart 80 0 = 179691356090476008682841716 := by
  decide +kernel

theorem alpha_part_80_1 : alphaPart 80 1 = 174573600396423075154048884 := by
  decide +kernel

theorem alpha_part_80_2 : alphaPart 80 2 = 203801990288896087295104244 := by
  decide +kernel

theorem alpha_part_80_3 : alphaPart 80 3 = 118754291270565478452698884 := by
  decide +kernel

theorem alpha_part_80_4 : alphaPart 80 4 = 149252907906108270676211392 := by
  decide +kernel

theorem alpha_part_80_5 : alphaPart 80 5 = 166372296052779579087834516 := by
  decide +kernel

theorem alpha_part_80_6 : alphaPart 80 6 = 117397680424383664443163328 := by
  decide +kernel

theorem alpha_part_80_7 : alphaPart 80 7 = 165601514136980796159122960 := by
  decide +kernel

theorem alpha_row_80 : alphaRow 80 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_80_0, alpha_part_80_1, alpha_part_80_2, alpha_part_80_3, alpha_part_80_4, alpha_part_80_5, alpha_part_80_6, alpha_part_80_7, alphaBound, Nat.zero_add]

theorem alpha_part_81_0 : alphaPart 81 0 = 182093579920837632252016824 := by
  decide +kernel

theorem alpha_part_81_1 : alphaPart 81 1 = 145722438428490426456440328 := by
  decide +kernel

theorem alpha_part_81_2 : alphaPart 81 2 = 233170164713540752874694868 := by
  decide +kernel

theorem alpha_part_81_3 : alphaPart 81 3 = 151075698020634935138913872 := by
  decide +kernel

theorem alpha_part_81_4 : alphaPart 81 4 = 226686013313806944481354572 := by
  decide +kernel

theorem alpha_part_81_5 : alphaPart 81 5 = 197667461739627449293589068 := by
  decide +kernel

theorem alpha_part_81_6 : alphaPart 81 6 = 167751018351420440053042568 := by
  decide +kernel

theorem alpha_part_81_7 : alphaPart 81 7 = 242269384504745261445380696 := by
  decide +kernel

theorem alpha_row_81 : alphaRow 81 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_81_0, alpha_part_81_1, alpha_part_81_2, alpha_part_81_3, alpha_part_81_4, alpha_part_81_5, alpha_part_81_6, alpha_part_81_7, alphaBound, Nat.zero_add]

theorem alpha_part_82_0 : alphaPart 82 0 = 318372338858042467615448968 := by
  decide +kernel

theorem alpha_part_82_1 : alphaPart 82 1 = 355253409002437309156097332 := by
  decide +kernel

theorem alpha_part_82_2 : alphaPart 82 2 = 350867923611184727361746280 := by
  decide +kernel

theorem alpha_part_82_3 : alphaPart 82 3 = 222524482863842225256156048 := by
  decide +kernel

theorem alpha_part_82_4 : alphaPart 82 4 = 262727485097136033163836132 := by
  decide +kernel

theorem alpha_part_82_5 : alphaPart 82 5 = 306102444944886496104620508 := by
  decide +kernel

theorem alpha_part_82_6 : alphaPart 82 6 = 189299681336799597591039460 := by
  decide +kernel

theorem alpha_part_82_7 : alphaPart 82 7 = 289948764814973966493817876 := by
  decide +kernel

theorem alpha_row_82 : alphaRow 82 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_82_0, alpha_part_82_1, alpha_part_82_2, alpha_part_82_3, alpha_part_82_4, alpha_part_82_5, alpha_part_82_6, alpha_part_82_7, alphaBound, Nat.zero_add]

theorem alpha_part_83_0 : alphaPart 83 0 = 335774665841272061926928280 := by
  decide +kernel

theorem alpha_part_83_1 : alphaPart 83 1 = 257880958537225873991484668 := by
  decide +kernel

theorem alpha_part_83_2 : alphaPart 83 2 = 417011879747106358525337712 := by
  decide +kernel

theorem alpha_part_83_3 : alphaPart 83 3 = 299610085190299976380075812 := by
  decide +kernel

theorem alpha_part_83_4 : alphaPart 83 4 = 418740978809872347451328684 := by
  decide +kernel

theorem alpha_part_83_5 : alphaPart 83 5 = 358492915311539021716003076 := by
  decide +kernel

theorem alpha_part_83_6 : alphaPart 83 6 = 296342231044425922413571772 := by
  decide +kernel

theorem alpha_part_83_7 : alphaPart 83 7 = 420783643422969602070201752 := by
  decide +kernel

theorem alpha_row_83 : alphaRow 83 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_83_0, alpha_part_83_1, alpha_part_83_2, alpha_part_83_3, alpha_part_83_4, alpha_part_83_5, alpha_part_83_6, alpha_part_83_7, alphaBound, Nat.zero_add]

theorem alpha_part_84_0 : alphaPart 84 0 = 335212808003177825594961364 := by
  decide +kernel

theorem alpha_part_84_1 : alphaPart 84 1 = 449394573218732755734498792 := by
  decide +kernel

theorem alpha_part_84_2 : alphaPart 84 2 = 483015698127340152248995364 := by
  decide +kernel

theorem alpha_part_84_3 : alphaPart 84 3 = 521333173110350071442854120 := by
  decide +kernel

theorem alpha_part_84_4 : alphaPart 84 4 = 453131860466359027144913196 := by
  decide +kernel

theorem alpha_part_84_5 : alphaPart 84 5 = 441715816054581119043621776 := by
  decide +kernel

theorem alpha_part_84_6 : alphaPart 84 6 = 360707189601572062189971920 := by
  decide +kernel

theorem alpha_part_84_7 : alphaPart 84 7 = 364041052754122253106905172 := by
  decide +kernel

theorem alpha_row_84 : alphaRow 84 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_84_0, alpha_part_84_1, alpha_part_84_2, alpha_part_84_3, alpha_part_84_4, alpha_part_84_5, alpha_part_84_6, alpha_part_84_7, alphaBound, Nat.zero_add]

theorem alpha_part_85_0 : alphaPart 85 0 = 195299160419689632754682272 := by
  decide +kernel

theorem alpha_part_85_1 : alphaPart 85 1 = 242360157741553826120973064 := by
  decide +kernel

theorem alpha_part_85_2 : alphaPart 85 2 = 261900912211138154999301612 := by
  decide +kernel

theorem alpha_part_85_3 : alphaPart 85 3 = 304489343812124520359391632 := by
  decide +kernel

theorem alpha_part_85_4 : alphaPart 85 4 = 283578132816565468844779276 := by
  decide +kernel

theorem alpha_part_85_5 : alphaPart 85 5 = 260766866370249000727801816 := by
  decide +kernel

theorem alpha_part_85_6 : alphaPart 85 6 = 184379020624998745121584532 := by
  decide +kernel

theorem alpha_part_85_7 : alphaPart 85 7 = 234803338112354615216933000 := by
  decide +kernel

theorem alpha_row_85 : alphaRow 85 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_85_0, alpha_part_85_1, alpha_part_85_2, alpha_part_85_3, alpha_part_85_4, alpha_part_85_5, alpha_part_85_6, alpha_part_85_7, alphaBound, Nat.zero_add]

theorem alpha_part_86_0 : alphaPart 86 0 = 308083101081989667473736000 := by
  decide +kernel

theorem alpha_part_86_1 : alphaPart 86 1 = 458062417006955342579731480 := by
  decide +kernel

theorem alpha_part_86_2 : alphaPart 86 2 = 412678767143337943445228068 := by
  decide +kernel

theorem alpha_part_86_3 : alphaPart 86 3 = 208501858523720499693085248 := by
  decide +kernel

theorem alpha_part_86_4 : alphaPart 86 4 = 308799252911437716911463640 := by
  decide +kernel

theorem alpha_part_86_5 : alphaPart 86 5 = 381293022589399029567383316 := by
  decide +kernel

theorem alpha_part_86_6 : alphaPart 86 6 = 286917107547771825943607592 := by
  decide +kernel

theorem alpha_part_86_7 : alphaPart 86 7 = 422516931892839543476201084 := by
  decide +kernel

theorem alpha_row_86 : alphaRow 86 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_86_0, alpha_part_86_1, alpha_part_86_2, alpha_part_86_3, alpha_part_86_4, alpha_part_86_5, alpha_part_86_6, alpha_part_86_7, alphaBound, Nat.zero_add]

theorem alpha_part_87_0 : alphaPart 87 0 = 160605388825941308389310792 := by
  decide +kernel

theorem alpha_part_87_1 : alphaPart 87 1 = 240711353814451730221978588 := by
  decide +kernel

theorem alpha_part_87_2 : alphaPart 87 2 = 227549858522773344080702816 := by
  decide +kernel

theorem alpha_part_87_3 : alphaPart 87 3 = 112545474780941644824412192 := by
  decide +kernel

theorem alpha_part_87_4 : alphaPart 87 4 = 167691131772595042635854340 := by
  decide +kernel

theorem alpha_part_87_5 : alphaPart 87 5 = 192074672256516966185195308 := by
  decide +kernel

theorem alpha_part_87_6 : alphaPart 87 6 = 171550893205988033614999992 := by
  decide +kernel

theorem alpha_part_87_7 : alphaPart 87 7 = 227480627570745218318911364 := by
  decide +kernel

theorem alpha_row_87 : alphaRow 87 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_87_0, alpha_part_87_1, alpha_part_87_2, alpha_part_87_3, alpha_part_87_4, alpha_part_87_5, alpha_part_87_6, alpha_part_87_7, alphaBound, Nat.zero_add]

theorem alpha_part_88_0 : alphaPart 88 0 = 209038546845023142440257948 := by
  decide +kernel

theorem alpha_part_88_1 : alphaPart 88 1 = 329528771301654242519781252 := by
  decide +kernel

theorem alpha_part_88_2 : alphaPart 88 2 = 298446532725310988860036744 := by
  decide +kernel

theorem alpha_part_88_3 : alphaPart 88 3 = 140808632220472197910910048 := by
  decide +kernel

theorem alpha_part_88_4 : alphaPart 88 4 = 200779837489719588184223000 := by
  decide +kernel

theorem alpha_part_88_5 : alphaPart 88 5 = 265701272209628782366600276 := by
  decide +kernel

theorem alpha_part_88_6 : alphaPart 88 6 = 272297312760465706028235600 := by
  decide +kernel

theorem alpha_part_88_7 : alphaPart 88 7 = 306791740684388528293310112 := by
  decide +kernel

theorem alpha_row_88 : alphaRow 88 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_88_0, alpha_part_88_1, alpha_part_88_2, alpha_part_88_3, alpha_part_88_4, alpha_part_88_5, alpha_part_88_6, alpha_part_88_7, alphaBound, Nat.zero_add]

theorem alpha_part_89_0 : alphaPart 89 0 = 560394737607465577409955532 := by
  decide +kernel

theorem alpha_part_89_1 : alphaPart 89 1 = 485013971530973390512591132 := by
  decide +kernel

theorem alpha_part_89_2 : alphaPart 89 2 = 501725179395402477581235260 := by
  decide +kernel

theorem alpha_part_89_3 : alphaPart 89 3 = 498186539375131544740815716 := by
  decide +kernel

theorem alpha_part_89_4 : alphaPart 89 4 = 393043205584666829252512976 := by
  decide +kernel

theorem alpha_part_89_5 : alphaPart 89 5 = 564669236516651562814953884 := by
  decide +kernel

theorem alpha_part_89_6 : alphaPart 89 6 = 665121520256086708188019012 := by
  decide +kernel

theorem alpha_part_89_7 : alphaPart 89 7 = 514043981998483520258290080 := by
  decide +kernel

theorem alpha_row_89 : alphaRow 89 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_89_0, alpha_part_89_1, alpha_part_89_2, alpha_part_89_3, alpha_part_89_4, alpha_part_89_5, alpha_part_89_6, alpha_part_89_7, alphaBound, Nat.zero_add]

theorem alpha_part_90_0 : alphaPart 90 0 = 126612605413469235500586080 := by
  decide +kernel

theorem alpha_part_90_1 : alphaPart 90 1 = 121089059090553411015130312 := by
  decide +kernel

theorem alpha_part_90_2 : alphaPart 90 2 = 108047312749864175639226932 := by
  decide +kernel

theorem alpha_part_90_3 : alphaPart 90 3 = 124444604155998286566036376 := by
  decide +kernel

theorem alpha_part_90_4 : alphaPart 90 4 = 135277395020328787483484300 := by
  decide +kernel

theorem alpha_part_90_5 : alphaPart 90 5 = 168136847563778546264502588 := by
  decide +kernel

theorem alpha_part_90_6 : alphaPart 90 6 = 82663471378621068770174136 := by
  decide +kernel

theorem alpha_part_90_7 : alphaPart 90 7 = 127986244146033861710040368 := by
  decide +kernel

theorem alpha_row_90 : alphaRow 90 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_90_0, alpha_part_90_1, alpha_part_90_2, alpha_part_90_3, alpha_part_90_4, alpha_part_90_5, alpha_part_90_6, alpha_part_90_7, alphaBound, Nat.zero_add]

theorem alpha_part_91_0 : alphaPart 91 0 = 206662049727644177897625528 := by
  decide +kernel

theorem alpha_part_91_1 : alphaPart 91 1 = 163937332227721213305900672 := by
  decide +kernel

theorem alpha_part_91_2 : alphaPart 91 2 = 164521258169236159899370284 := by
  decide +kernel

theorem alpha_part_91_3 : alphaPart 91 3 = 169002296810669662579086372 := by
  decide +kernel

theorem alpha_part_91_4 : alphaPart 91 4 = 161779491366978475702991536 := by
  decide +kernel

theorem alpha_part_91_5 : alphaPart 91 5 = 166504512091002776871169272 := by
  decide +kernel

theorem alpha_part_91_6 : alphaPart 91 6 = 184930174292138213323135884 := by
  decide +kernel

theorem alpha_part_91_7 : alphaPart 91 7 = 191924962827876559663513028 := by
  decide +kernel

theorem alpha_row_91 : alphaRow 91 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_91_0, alpha_part_91_1, alpha_part_91_2, alpha_part_91_3, alpha_part_91_4, alpha_part_91_5, alpha_part_91_6, alpha_part_91_7, alphaBound, Nat.zero_add]

theorem alpha_part_92_0 : alphaPart 92 0 = 31946728836904885453803292 := by
  decide +kernel

theorem alpha_part_92_1 : alphaPart 92 1 = 38416096308933677856810296 := by
  decide +kernel

theorem alpha_part_92_2 : alphaPart 92 2 = 38173227102177035848595272 := by
  decide +kernel

theorem alpha_part_92_3 : alphaPart 92 3 = 45748648980536100041349172 := by
  decide +kernel

theorem alpha_part_92_4 : alphaPart 92 4 = 56925122472390506798103304 := by
  decide +kernel

theorem alpha_part_92_5 : alphaPart 92 5 = 36134711650397606479150804 := by
  decide +kernel

theorem alpha_part_92_6 : alphaPart 92 6 = 36658050170434406235325616 := by
  decide +kernel

theorem alpha_part_92_7 : alphaPart 92 7 = 31512695836096681737226192 := by
  decide +kernel

theorem alpha_row_92 : alphaRow 92 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_92_0, alpha_part_92_1, alpha_part_92_2, alpha_part_92_3, alpha_part_92_4, alpha_part_92_5, alpha_part_92_6, alpha_part_92_7, alphaBound, Nat.zero_add]

theorem alpha_part_93_0 : alphaPart 93 0 = 87728718911036133919515868 := by
  decide +kernel

theorem alpha_part_93_1 : alphaPart 93 1 = 110472327267034795488389816 := by
  decide +kernel

theorem alpha_part_93_2 : alphaPart 93 2 = 85064081671493799455294964 := by
  decide +kernel

theorem alpha_part_93_3 : alphaPart 93 3 = 89058911113485116691925656 := by
  decide +kernel

theorem alpha_part_93_4 : alphaPart 93 4 = 91293613905903062714297412 := by
  decide +kernel

theorem alpha_part_93_5 : alphaPart 93 5 = 95670798781935582881589172 := by
  decide +kernel

theorem alpha_part_93_6 : alphaPart 93 6 = 73084590569479388458178288 := by
  decide +kernel

theorem alpha_part_93_7 : alphaPart 93 7 = 116992400812334394029483020 := by
  decide +kernel

theorem alpha_row_93 : alphaRow 93 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_93_0, alpha_part_93_1, alpha_part_93_2, alpha_part_93_3, alpha_part_93_4, alpha_part_93_5, alpha_part_93_6, alpha_part_93_7, alphaBound, Nat.zero_add]

theorem alpha_part_94_0 : alphaPart 94 0 = 38764374075391677735973544 := by
  decide +kernel

theorem alpha_part_94_1 : alphaPart 94 1 = 43916400409305693882244136 := by
  decide +kernel

theorem alpha_part_94_2 : alphaPart 94 2 = 39624934326121798195502340 := by
  decide +kernel

theorem alpha_part_94_3 : alphaPart 94 3 = 55599553863619522657041076 := by
  decide +kernel

theorem alpha_part_94_4 : alphaPart 94 4 = 41877725584302655359476376 := by
  decide +kernel

theorem alpha_part_94_5 : alphaPart 94 5 = 44832723217728153295004880 := by
  decide +kernel

theorem alpha_part_94_6 : alphaPart 94 6 = 27481431410524575051077808 := by
  decide +kernel

theorem alpha_part_94_7 : alphaPart 94 7 = 44137385485479069880323828 := by
  decide +kernel

theorem alpha_row_94 : alphaRow 94 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_94_0, alpha_part_94_1, alpha_part_94_2, alpha_part_94_3, alpha_part_94_4, alpha_part_94_5, alpha_part_94_6, alpha_part_94_7, alphaBound, Nat.zero_add]

theorem alpha_part_95_0 : alphaPart 95 0 = 72115452996086285222325888 := by
  decide +kernel

theorem alpha_part_95_1 : alphaPart 95 1 = 108477556818219018854301228 := by
  decide +kernel

theorem alpha_part_95_2 : alphaPart 95 2 = 80280280519561268104939164 := by
  decide +kernel

theorem alpha_part_95_3 : alphaPart 95 3 = 87833585243076309878505228 := by
  decide +kernel

theorem alpha_part_95_4 : alphaPart 95 4 = 108022498123451384417248784 := by
  decide +kernel

theorem alpha_part_95_5 : alphaPart 95 5 = 87990348574203537195141264 := by
  decide +kernel

theorem alpha_part_95_6 : alphaPart 95 6 = 97634888720038312742094312 := by
  decide +kernel

theorem alpha_part_95_7 : alphaPart 95 7 = 92512784859823427922226284 := by
  decide +kernel

theorem alpha_row_95 : alphaRow 95 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_95_0, alpha_part_95_1, alpha_part_95_2, alpha_part_95_3, alpha_part_95_4, alpha_part_95_5, alpha_part_95_6, alpha_part_95_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
