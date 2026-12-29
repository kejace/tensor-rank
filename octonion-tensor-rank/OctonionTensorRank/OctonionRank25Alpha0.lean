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

theorem alpha_part_0_0 : alphaPart 0 0 = 251070224275119085184481968 := by
  decide +kernel

theorem alpha_part_0_1 : alphaPart 0 1 = 213681956870664810652535859 := by
  decide +kernel

theorem alpha_part_0_2 : alphaPart 0 2 = 209776159115305605669825409 := by
  decide +kernel

theorem alpha_part_0_3 : alphaPart 0 3 = 197305597453925428702851796 := by
  decide +kernel

theorem alpha_part_0_4 : alphaPart 0 4 = 352076686257441841461523085 := by
  decide +kernel

theorem alpha_part_0_5 : alphaPart 0 5 = 209580705963110782826017402 := by
  decide +kernel

theorem alpha_part_0_6 : alphaPart 0 6 = 229746657490845226343410093 := by
  decide +kernel

theorem alpha_part_0_7 : alphaPart 0 7 = 215370038202869409629773368 := by
  decide +kernel

theorem alpha_row_0 : alphaRow 0 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_0_0, alpha_part_0_1, alpha_part_0_2, alpha_part_0_3, alpha_part_0_4, alpha_part_0_5, alpha_part_0_6, alpha_part_0_7, alphaBound, Nat.zero_add]

theorem alpha_part_1_0 : alphaPart 1 0 = 206696003190243909458804638 := by
  decide +kernel

theorem alpha_part_1_1 : alphaPart 1 1 = 246041955651439441816355564 := by
  decide +kernel

theorem alpha_part_1_2 : alphaPart 1 2 = 138452751651037835632644956 := by
  decide +kernel

theorem alpha_part_1_3 : alphaPart 1 3 = 264994151197388926270090446 := by
  decide +kernel

theorem alpha_part_1_4 : alphaPart 1 4 = 237767391931709991619499554 := by
  decide +kernel

theorem alpha_part_1_5 : alphaPart 1 5 = 256552520070156001697267874 := by
  decide +kernel

theorem alpha_part_1_6 : alphaPart 1 6 = 209176175413052521148450506 := by
  decide +kernel

theorem alpha_part_1_7 : alphaPart 1 7 = 265436419292167376148232648 := by
  decide +kernel

theorem alpha_row_1 : alphaRow 1 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_1_0, alpha_part_1_1, alpha_part_1_2, alpha_part_1_3, alpha_part_1_4, alpha_part_1_5, alpha_part_1_6, alpha_part_1_7, alphaBound, Nat.zero_add]

theorem alpha_part_2_0 : alphaPart 2 0 = 490270186987581005625018934 := by
  decide +kernel

theorem alpha_part_2_1 : alphaPart 2 1 = 443365491388285177760449176 := by
  decide +kernel

theorem alpha_part_2_2 : alphaPart 2 2 = 313954356053575648445153858 := by
  decide +kernel

theorem alpha_part_2_3 : alphaPart 2 3 = 372576609530308067589729382 := by
  decide +kernel

theorem alpha_part_2_4 : alphaPart 2 4 = 605782840952875293523418906 := by
  decide +kernel

theorem alpha_part_2_5 : alphaPart 2 5 = 348238796372245497869077252 := by
  decide +kernel

theorem alpha_part_2_6 : alphaPart 2 6 = 361477613709193876376753762 := by
  decide +kernel

theorem alpha_part_2_7 : alphaPart 2 7 = 349160381164833437736572178 := by
  decide +kernel

theorem alpha_row_2 : alphaRow 2 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_2_0, alpha_part_2_1, alpha_part_2_2, alpha_part_2_3, alpha_part_2_4, alpha_part_2_5, alpha_part_2_6, alpha_part_2_7, alphaBound, Nat.zero_add]

theorem alpha_part_3_0 : alphaPart 3 0 = 371521935134233262076625904 := by
  decide +kernel

theorem alpha_part_3_1 : alphaPart 3 1 = 487709926609139790031965148 := by
  decide +kernel

theorem alpha_part_3_2 : alphaPart 3 2 = 247252957428379527953621940 := by
  decide +kernel

theorem alpha_part_3_3 : alphaPart 3 3 = 421339693411354224856682752 := by
  decide +kernel

theorem alpha_part_3_4 : alphaPart 3 4 = 458109352830031270274917840 := by
  decide +kernel

theorem alpha_part_3_5 : alphaPart 3 5 = 457354615703112934053474472 := by
  decide +kernel

theorem alpha_part_3_6 : alphaPart 3 6 = 371375194899835457965109084 := by
  decide +kernel

theorem alpha_part_3_7 : alphaPart 3 7 = 410671448037120183299659684 := by
  decide +kernel

theorem alpha_row_3 : alphaRow 3 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_3_0, alpha_part_3_1, alpha_part_3_2, alpha_part_3_3, alpha_part_3_4, alpha_part_3_5, alpha_part_3_6, alpha_part_3_7, alphaBound, Nat.zero_add]

theorem alpha_part_4_0 : alphaPart 4 0 = 79901644997559484444973716 := by
  decide +kernel

theorem alpha_part_4_1 : alphaPart 4 1 = 89524729702695745264149752 := by
  decide +kernel

theorem alpha_part_4_2 : alphaPart 4 2 = 53366719235903230871197924 := by
  decide +kernel

theorem alpha_part_4_3 : alphaPart 4 3 = 105867556248637207625582376 := by
  decide +kernel

theorem alpha_part_4_4 : alphaPart 4 4 = 88803444849833337407675000 := by
  decide +kernel

theorem alpha_part_4_5 : alphaPart 4 5 = 81648680361863255344759620 := by
  decide +kernel

theorem alpha_part_4_6 : alphaPart 4 6 = 91021331296110748793164756 := by
  decide +kernel

theorem alpha_part_4_7 : alphaPart 4 7 = 79203866964883469376698740 := by
  decide +kernel

theorem alpha_row_4 : alphaRow 4 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_4_0, alpha_part_4_1, alpha_part_4_2, alpha_part_4_3, alpha_part_4_4, alpha_part_4_5, alpha_part_4_6, alpha_part_4_7, alphaBound, Nat.zero_add]

theorem alpha_part_5_0 : alphaPart 5 0 = 103821475023053057517182676 := by
  decide +kernel

theorem alpha_part_5_1 : alphaPart 5 1 = 116168822872637269059867292 := by
  decide +kernel

theorem alpha_part_5_2 : alphaPart 5 2 = 141844350161847450914124752 := by
  decide +kernel

theorem alpha_part_5_3 : alphaPart 5 3 = 139849537478324869401941484 := by
  decide +kernel

theorem alpha_part_5_4 : alphaPart 5 4 = 100898845819376678915581576 := by
  decide +kernel

theorem alpha_part_5_5 : alphaPart 5 5 = 126392050602714152983217528 := by
  decide +kernel

theorem alpha_part_5_6 : alphaPart 5 6 = 123422305241483908945201652 := by
  decide +kernel

theorem alpha_part_5_7 : alphaPart 5 7 = 105151031646799702655150296 := by
  decide +kernel

theorem alpha_row_5 : alphaRow 5 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_5_0, alpha_part_5_1, alpha_part_5_2, alpha_part_5_3, alpha_part_5_4, alpha_part_5_5, alpha_part_5_6, alpha_part_5_7, alphaBound, Nat.zero_add]

theorem alpha_part_6_0 : alphaPart 6 0 = 22670071254599889557405208 := by
  decide +kernel

theorem alpha_part_6_1 : alphaPart 6 1 = 19986502013015214000117980 := by
  decide +kernel

theorem alpha_part_6_2 : alphaPart 6 2 = 27992063235457915826445228 := by
  decide +kernel

theorem alpha_part_6_3 : alphaPart 6 3 = 27303822130344900927545508 := by
  decide +kernel

theorem alpha_part_6_4 : alphaPart 6 4 = 24704533626794445386294260 := by
  decide +kernel

theorem alpha_part_6_5 : alphaPart 6 5 = 25806431325017866278637312 := by
  decide +kernel

theorem alpha_part_6_6 : alphaPart 6 6 = 36040871370076881068962684 := by
  decide +kernel

theorem alpha_part_6_7 : alphaPart 6 7 = 30555495101437516429849136 := by
  decide +kernel

theorem alpha_row_6 : alphaRow 6 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_6_0, alpha_part_6_1, alpha_part_6_2, alpha_part_6_3, alpha_part_6_4, alpha_part_6_5, alpha_part_6_6, alpha_part_6_7, alphaBound, Nat.zero_add]

theorem alpha_part_7_0 : alphaPart 7 0 = 57877621714454675381300828 := by
  decide +kernel

theorem alpha_part_7_1 : alphaPart 7 1 = 70755340390220510750530036 := by
  decide +kernel

theorem alpha_part_7_2 : alphaPart 7 2 = 53748873365444005141836364 := by
  decide +kernel

theorem alpha_part_7_3 : alphaPart 7 3 = 58590144493105654072649464 := by
  decide +kernel

theorem alpha_part_7_4 : alphaPart 7 4 = 65628474680667000289763180 := by
  decide +kernel

theorem alpha_part_7_5 : alphaPart 7 5 = 63673552900705144087819680 := by
  decide +kernel

theorem alpha_part_7_6 : alphaPart 7 6 = 86001673828088503184508712 := by
  decide +kernel

theorem alpha_part_7_7 : alphaPart 7 7 = 66766257214438329308488248 := by
  decide +kernel

theorem alpha_row_7 : alphaRow 7 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_7_0, alpha_part_7_1, alpha_part_7_2, alpha_part_7_3, alpha_part_7_4, alpha_part_7_5, alpha_part_7_6, alpha_part_7_7, alphaBound, Nat.zero_add]

theorem alpha_part_8_0 : alphaPart 8 0 = 161205441217327587166033272 := by
  decide +kernel

theorem alpha_part_8_1 : alphaPart 8 1 = 139581061983969445967972736 := by
  decide +kernel

theorem alpha_part_8_2 : alphaPart 8 2 = 176091540864518160879454808 := by
  decide +kernel

theorem alpha_part_8_3 : alphaPart 8 3 = 139456740456206016377964484 := by
  decide +kernel

theorem alpha_part_8_4 : alphaPart 8 4 = 177236806115383305794539412 := by
  decide +kernel

theorem alpha_part_8_5 : alphaPart 8 5 = 205737143609823934061232992 := by
  decide +kernel

theorem alpha_part_8_6 : alphaPart 8 6 = 157332787140193633658513164 := by
  decide +kernel

theorem alpha_part_8_7 : alphaPart 8 7 = 129606017821392485167598052 := by
  decide +kernel

theorem alpha_row_8 : alphaRow 8 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_8_0, alpha_part_8_1, alpha_part_8_2, alpha_part_8_3, alpha_part_8_4, alpha_part_8_5, alpha_part_8_6, alpha_part_8_7, alphaBound, Nat.zero_add]

theorem alpha_part_9_0 : alphaPart 9 0 = 160163790961755077231806788 := by
  decide +kernel

theorem alpha_part_9_1 : alphaPart 9 1 = 121539785136746136585287984 := by
  decide +kernel

theorem alpha_part_9_2 : alphaPart 9 2 = 176186276744856585151417088 := by
  decide +kernel

theorem alpha_part_9_3 : alphaPart 9 3 = 140154459383510289823611092 := by
  decide +kernel

theorem alpha_part_9_4 : alphaPart 9 4 = 120479371665789497771035800 := by
  decide +kernel

theorem alpha_part_9_5 : alphaPart 9 5 = 153074791313598035832838332 := by
  decide +kernel

theorem alpha_part_9_6 : alphaPart 9 6 = 141273738142803718035925268 := by
  decide +kernel

theorem alpha_part_9_7 : alphaPart 9 7 = 178540660916533964310028228 := by
  decide +kernel

theorem alpha_row_9 : alphaRow 9 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_9_0, alpha_part_9_1, alpha_part_9_2, alpha_part_9_3, alpha_part_9_4, alpha_part_9_5, alpha_part_9_6, alpha_part_9_7, alphaBound, Nat.zero_add]

theorem alpha_part_10_0 : alphaPart 10 0 = 70963023964586405690857780 := by
  decide +kernel

theorem alpha_part_10_1 : alphaPart 10 1 = 68627324286816625828082360 := by
  decide +kernel

theorem alpha_part_10_2 : alphaPart 10 2 = 77526324861273365052975080 := by
  decide +kernel

theorem alpha_part_10_3 : alphaPart 10 3 = 59289804520024628657382288 := by
  decide +kernel

theorem alpha_part_10_4 : alphaPart 10 4 = 90268514616722788382570980 := by
  decide +kernel

theorem alpha_part_10_5 : alphaPart 10 5 = 73510797801811194110676360 := by
  decide +kernel

theorem alpha_part_10_6 : alphaPart 10 6 = 71836164225752504321878800 := by
  decide +kernel

theorem alpha_part_10_7 : alphaPart 10 7 = 64256844280252467486484112 := by
  decide +kernel

theorem alpha_row_10 : alphaRow 10 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_10_0, alpha_part_10_1, alpha_part_10_2, alpha_part_10_3, alpha_part_10_4, alpha_part_10_5, alpha_part_10_6, alpha_part_10_7, alphaBound, Nat.zero_add]

theorem alpha_part_11_0 : alphaPart 11 0 = 91711723648838689198547416 := by
  decide +kernel

theorem alpha_part_11_1 : alphaPart 11 1 = 53343725013903994325352504 := by
  decide +kernel

theorem alpha_part_11_2 : alphaPart 11 2 = 69781956196343148735750452 := by
  decide +kernel

theorem alpha_part_11_3 : alphaPart 11 3 = 74561798498150085273194224 := by
  decide +kernel

theorem alpha_part_11_4 : alphaPart 11 4 = 63498858331581372024708736 := by
  decide +kernel

theorem alpha_part_11_5 : alphaPart 11 5 = 59302662394250828407139744 := by
  decide +kernel

theorem alpha_part_11_6 : alphaPart 11 6 = 60523412956437804502258700 := by
  decide +kernel

theorem alpha_part_11_7 : alphaPart 11 7 = 83100831695689706860770232 := by
  decide +kernel

theorem alpha_row_11 : alphaRow 11 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_11_0, alpha_part_11_1, alpha_part_11_2, alpha_part_11_3, alpha_part_11_4, alpha_part_11_5, alpha_part_11_6, alpha_part_11_7, alphaBound, Nat.zero_add]

theorem alpha_part_12_0 : alphaPart 12 0 = 319583442136020835453999252 := by
  decide +kernel

theorem alpha_part_12_1 : alphaPart 12 1 = 305117792032994864230596876 := by
  decide +kernel

theorem alpha_part_12_2 : alphaPart 12 2 = 184525311641613064117640104 := by
  decide +kernel

theorem alpha_part_12_3 : alphaPart 12 3 = 280483495755794028585313628 := by
  decide +kernel

theorem alpha_part_12_4 : alphaPart 12 4 = 337731054020100031430312784 := by
  decide +kernel

theorem alpha_part_12_5 : alphaPart 12 5 = 255086001108761479578102072 := by
  decide +kernel

theorem alpha_part_12_6 : alphaPart 12 6 = 237624608209694004845981628 := by
  decide +kernel

theorem alpha_part_12_7 : alphaPart 12 7 = 331309465830159840646301084 := by
  decide +kernel

theorem alpha_row_12 : alphaRow 12 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_12_0, alpha_part_12_1, alpha_part_12_2, alpha_part_12_3, alpha_part_12_4, alpha_part_12_5, alpha_part_12_6, alpha_part_12_7, alphaBound, Nat.zero_add]

theorem alpha_part_13_0 : alphaPart 13 0 = 176071738848188681838185620 := by
  decide +kernel

theorem alpha_part_13_1 : alphaPart 13 1 = 163528650855953101123053332 := by
  decide +kernel

theorem alpha_part_13_2 : alphaPart 13 2 = 100711631989893639337628160 := by
  decide +kernel

theorem alpha_part_13_3 : alphaPart 13 3 = 159386789189532464125923812 := by
  decide +kernel

theorem alpha_part_13_4 : alphaPart 13 4 = 188232850328096148292004008 := by
  decide +kernel

theorem alpha_part_13_5 : alphaPart 13 5 = 133684699153908571807281240 := by
  decide +kernel

theorem alpha_part_13_6 : alphaPart 13 6 = 127232865281673444316137392 := by
  decide +kernel

theorem alpha_part_13_7 : alphaPart 13 7 = 189883365403654221081159228 := by
  decide +kernel

theorem alpha_row_13 : alphaRow 13 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_13_0, alpha_part_13_1, alpha_part_13_2, alpha_part_13_3, alpha_part_13_4, alpha_part_13_5, alpha_part_13_6, alpha_part_13_7, alphaBound, Nat.zero_add]

theorem alpha_part_14_0 : alphaPart 14 0 = 274289281934196193887575584 := by
  decide +kernel

theorem alpha_part_14_1 : alphaPart 14 1 = 214517015506768666300569780 := by
  decide +kernel

theorem alpha_part_14_2 : alphaPart 14 2 = 240385446101801776018200600 := by
  decide +kernel

theorem alpha_part_14_3 : alphaPart 14 3 = 298081418401416842342521504 := by
  decide +kernel

theorem alpha_part_14_4 : alphaPart 14 4 = 271570194418613138107628584 := by
  decide +kernel

theorem alpha_part_14_5 : alphaPart 14 5 = 261255633463124295029378196 := by
  decide +kernel

theorem alpha_part_14_6 : alphaPart 14 6 = 294907882401642239516253984 := by
  decide +kernel

theorem alpha_part_14_7 : alphaPart 14 7 = 335987807828643105309800652 := by
  decide +kernel

theorem alpha_row_14 : alphaRow 14 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_14_0, alpha_part_14_1, alpha_part_14_2, alpha_part_14_3, alpha_part_14_4, alpha_part_14_5, alpha_part_14_6, alpha_part_14_7, alphaBound, Nat.zero_add]

theorem alpha_part_15_0 : alphaPart 15 0 = 146106773686867274831798624 := by
  decide +kernel

theorem alpha_part_15_1 : alphaPart 15 1 = 121284177182718108450093344 := by
  decide +kernel

theorem alpha_part_15_2 : alphaPart 15 2 = 145229858728479373616360404 := by
  decide +kernel

theorem alpha_part_15_3 : alphaPart 15 3 = 154241453836593305126017820 := by
  decide +kernel

theorem alpha_part_15_4 : alphaPart 15 4 = 163050813636533222234443860 := by
  decide +kernel

theorem alpha_part_15_5 : alphaPart 15 5 = 143334736974792245124173560 := by
  decide +kernel

theorem alpha_part_15_6 : alphaPart 15 6 = 154745204739507759073961192 := by
  decide +kernel

theorem alpha_part_15_7 : alphaPart 15 7 = 173766038850110552955555944 := by
  decide +kernel

theorem alpha_row_15 : alphaRow 15 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_15_0, alpha_part_15_1, alpha_part_15_2, alpha_part_15_3, alpha_part_15_4, alpha_part_15_5, alpha_part_15_6, alpha_part_15_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
