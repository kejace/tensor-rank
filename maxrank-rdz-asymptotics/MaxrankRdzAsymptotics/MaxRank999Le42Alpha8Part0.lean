module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_128_0 : alphaPart 128 0 = 5735125183154942749235202 := by decide +kernel
theorem alpha_part_128_1 : alphaPart 128 1 = 8712522771702247542151374 := by decide +kernel
theorem alpha_part_128_2 : alphaPart 128 2 = 5933095814992764747793028 := by decide +kernel
theorem alpha_part_128_3 : alphaPart 128 3 = 7755564192068196143523156 := by decide +kernel
theorem alpha_part_128_4 : alphaPart 128 4 = 8015682696157405132597235 := by decide +kernel
theorem alpha_part_128_5 : alphaPart 128 5 = 6909082178123370658567658 := by decide +kernel
theorem alpha_part_128_6 : alphaPart 128 6 = 5455019908258838401614044 := by decide +kernel
theorem alpha_part_128_7 : alphaPart 128 7 = 5192280437497972768579333 := by decide +kernel
theorem alpha_part_128_8 : alphaPart 128 8 = 7850364840835601491366731 := by decide +kernel
theorem alpha_part_128_9 : alphaPart 128 9 = 8350294669641361990305743 := by decide +kernel
theorem alpha_part_128_10 : alphaPart 128 10 = 5072325803263388819643634 := by decide +kernel
theorem alpha_part_128_11 : alphaPart 128 11 = 4172531604085309594233522 := by decide +kernel
theorem alpha_part_128_12 : alphaPart 128 12 = 7507643428629562810626111 := by decide +kernel
theorem alpha_part_128_13 : alphaPart 128 13 = 7954244226765063742993417 := by decide +kernel
theorem alpha_part_128_14 : alphaPart 128 14 = 7358042212878944384784824 := by decide +kernel
theorem alpha_part_128_15 : alphaPart 128 15 = 9754659496965715205096708 := by decide +kernel
theorem alpha_part_128_16 : alphaPart 128 16 = 6770007965930513550015367 := by decide +kernel
theorem alpha_part_128_17 : alphaPart 128 17 = 6336041103933535185343806 := by decide +kernel
theorem alpha_part_128_18 : alphaPart 128 18 = 5083273377761101523094423 := by decide +kernel
theorem alpha_part_128_19 : alphaPart 128 19 = 6808824603337804935645035 := by decide +kernel
theorem alpha_part_128_20 : alphaPart 128 20 = 7077574491141986350156837 := by decide +kernel
theorem alpha_part_128_21 : alphaPart 128 21 = 6592289922595238023500482 := by decide +kernel
theorem alpha_part_128_22 : alphaPart 128 22 = 6953085569141509099975824 := by decide +kernel
theorem alpha_part_128_23 : alphaPart 128 23 = 5905025269711257136874258 := by decide +kernel
theorem alpha_part_128_24 : alphaPart 128 24 = 6655585883319856470590570 := by decide +kernel
theorem alpha_part_128_25 : alphaPart 128 25 = 5767877611370907983544848 := by decide +kernel
theorem alpha_part_128_26 : alphaPart 128 26 = 7521029147668420728208977 := by decide +kernel

theorem alpha_row_128 : alphaRow 128 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_128_0, alpha_part_128_1, alpha_part_128_2, alpha_part_128_3, alpha_part_128_4, alpha_part_128_5, alpha_part_128_6, alpha_part_128_7, alpha_part_128_8, alpha_part_128_9, alpha_part_128_10, alpha_part_128_11, alpha_part_128_12, alpha_part_128_13, alpha_part_128_14, alpha_part_128_15, alpha_part_128_16, alpha_part_128_17, alpha_part_128_18, alpha_part_128_19, alpha_part_128_20, alpha_part_128_21, alpha_part_128_22, alpha_part_128_23, alpha_part_128_24, alpha_part_128_25, alpha_part_128_26]
  decide +kernel

theorem alpha_part_129_0 : alphaPart 129 0 = 7018914876596637879388571 := by decide +kernel
theorem alpha_part_129_1 : alphaPart 129 1 = 8685351040737546665095849 := by decide +kernel
theorem alpha_part_129_2 : alphaPart 129 2 = 8433083693495321065395224 := by decide +kernel
theorem alpha_part_129_3 : alphaPart 129 3 = 7459576966441656309568400 := by decide +kernel
theorem alpha_part_129_4 : alphaPart 129 4 = 6924368218595930401365231 := by decide +kernel
theorem alpha_part_129_5 : alphaPart 129 5 = 7453261684738796451555783 := by decide +kernel
theorem alpha_part_129_6 : alphaPart 129 6 = 7061482355320569778952731 := by decide +kernel
theorem alpha_part_129_7 : alphaPart 129 7 = 6489035059866594815166607 := by decide +kernel
theorem alpha_part_129_8 : alphaPart 129 8 = 5085576595361617116251508 := by decide +kernel
theorem alpha_part_129_9 : alphaPart 129 9 = 8592101947850711805482068 := by decide +kernel
theorem alpha_part_129_10 : alphaPart 129 10 = 6893404954435292420879900 := by decide +kernel
theorem alpha_part_129_11 : alphaPart 129 11 = 7815430923197922533615018 := by decide +kernel
theorem alpha_part_129_12 : alphaPart 129 12 = 8159462935364215218000569 := by decide +kernel
theorem alpha_part_129_13 : alphaPart 129 13 = 5478816849254879811547682 := by decide +kernel
theorem alpha_part_129_14 : alphaPart 129 14 = 7278267600841640466414712 := by decide +kernel
theorem alpha_part_129_15 : alphaPart 129 15 = 8014071306988196063422013 := by decide +kernel
theorem alpha_part_129_16 : alphaPart 129 16 = 7657115492552063485934826 := by decide +kernel
theorem alpha_part_129_17 : alphaPart 129 17 = 7805202488480573103410310 := by decide +kernel
theorem alpha_part_129_18 : alphaPart 129 18 = 8740577556314193324243392 := by decide +kernel
theorem alpha_part_129_19 : alphaPart 129 19 = 6475682323422075100722947 := by decide +kernel
theorem alpha_part_129_20 : alphaPart 129 20 = 7478067298639893719858971 := by decide +kernel
theorem alpha_part_129_21 : alphaPart 129 21 = 6850265387899353603898446 := by decide +kernel
theorem alpha_part_129_22 : alphaPart 129 22 = 6123429992782819158876491 := by decide +kernel
theorem alpha_part_129_23 : alphaPart 129 23 = 7775483043271710606392451 := by decide +kernel
theorem alpha_part_129_24 : alphaPart 129 24 = 6982380722994783043802100 := by decide +kernel
theorem alpha_part_129_25 : alphaPart 129 25 = 7685839293784357954832387 := by decide +kernel
theorem alpha_part_129_26 : alphaPart 129 26 = 7146606156282510195249783 := by decide +kernel

theorem alpha_row_129 : alphaRow 129 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_129_0, alpha_part_129_1, alpha_part_129_2, alpha_part_129_3, alpha_part_129_4, alpha_part_129_5, alpha_part_129_6, alpha_part_129_7, alpha_part_129_8, alpha_part_129_9, alpha_part_129_10, alpha_part_129_11, alpha_part_129_12, alpha_part_129_13, alpha_part_129_14, alpha_part_129_15, alpha_part_129_16, alpha_part_129_17, alpha_part_129_18, alpha_part_129_19, alpha_part_129_20, alpha_part_129_21, alpha_part_129_22, alpha_part_129_23, alpha_part_129_24, alpha_part_129_25, alpha_part_129_26]
  decide +kernel

theorem alpha_part_130_0 : alphaPart 130 0 = 7713106113361964416718288 := by decide +kernel
theorem alpha_part_130_1 : alphaPart 130 1 = 7210252268458720391025215 := by decide +kernel
theorem alpha_part_130_2 : alphaPart 130 2 = 9240352504279785493231379 := by decide +kernel
theorem alpha_part_130_3 : alphaPart 130 3 = 7458048229139009419190985 := by decide +kernel
theorem alpha_part_130_4 : alphaPart 130 4 = 9807056605501559874640308 := by decide +kernel
theorem alpha_part_130_5 : alphaPart 130 5 = 9168122855059645018659840 := by decide +kernel
theorem alpha_part_130_6 : alphaPart 130 6 = 7676611988896635397935126 := by decide +kernel
theorem alpha_part_130_7 : alphaPart 130 7 = 8632800978354487096817206 := by decide +kernel
theorem alpha_part_130_8 : alphaPart 130 8 = 9735578176225417543133427 := by decide +kernel
theorem alpha_part_130_9 : alphaPart 130 9 = 7188488621751947216401961 := by decide +kernel
theorem alpha_part_130_10 : alphaPart 130 10 = 7825892647968772153938985 := by decide +kernel
theorem alpha_part_130_11 : alphaPart 130 11 = 8217882777924053839724835 := by decide +kernel
theorem alpha_part_130_12 : alphaPart 130 12 = 13002162031014494518539254 := by decide +kernel
theorem alpha_part_130_13 : alphaPart 130 13 = 8459129158090082155553001 := by decide +kernel
theorem alpha_part_130_14 : alphaPart 130 14 = 7923329373950715348654917 := by decide +kernel
theorem alpha_part_130_15 : alphaPart 130 15 = 7805349982115015218197475 := by decide +kernel
theorem alpha_part_130_16 : alphaPart 130 16 = 8345369956740600113034638 := by decide +kernel
theorem alpha_part_130_17 : alphaPart 130 17 = 7697196284577158622817752 := by decide +kernel
theorem alpha_part_130_18 : alphaPart 130 18 = 6682811024914504525985964 := by decide +kernel
theorem alpha_part_130_19 : alphaPart 130 19 = 9726025529851932301964526 := by decide +kernel
theorem alpha_part_130_20 : alphaPart 130 20 = 8009896267402649546610903 := by decide +kernel
theorem alpha_part_130_21 : alphaPart 130 21 = 8396458410777877244228483 := by decide +kernel
theorem alpha_part_130_22 : alphaPart 130 22 = 7992901777795847056772094 := by decide +kernel
theorem alpha_part_130_23 : alphaPart 130 23 = 7221375789756681287127467 := by decide +kernel
theorem alpha_part_130_24 : alphaPart 130 24 = 7765807080498077482288724 := by decide +kernel
theorem alpha_part_130_25 : alphaPart 130 25 = 7732427700860142189797042 := by decide +kernel
theorem alpha_part_130_26 : alphaPart 130 26 = 7668026762593897416141901 := by decide +kernel

theorem alpha_row_130 : alphaRow 130 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_130_0, alpha_part_130_1, alpha_part_130_2, alpha_part_130_3, alpha_part_130_4, alpha_part_130_5, alpha_part_130_6, alpha_part_130_7, alpha_part_130_8, alpha_part_130_9, alpha_part_130_10, alpha_part_130_11, alpha_part_130_12, alpha_part_130_13, alpha_part_130_14, alpha_part_130_15, alpha_part_130_16, alpha_part_130_17, alpha_part_130_18, alpha_part_130_19, alpha_part_130_20, alpha_part_130_21, alpha_part_130_22, alpha_part_130_23, alpha_part_130_24, alpha_part_130_25, alpha_part_130_26]
  decide +kernel

theorem alpha_part_131_0 : alphaPart 131 0 = 6146735603687434235463739 := by decide +kernel
theorem alpha_part_131_1 : alphaPart 131 1 = 9002604941656069833430923 := by decide +kernel
theorem alpha_part_131_2 : alphaPart 131 2 = 6453232771552163361747970 := by decide +kernel
theorem alpha_part_131_3 : alphaPart 131 3 = 6548930306540782326740116 := by decide +kernel
theorem alpha_part_131_4 : alphaPart 131 4 = 6595214290075298926316093 := by decide +kernel
theorem alpha_part_131_5 : alphaPart 131 5 = 8281417753057814641303262 := by decide +kernel
theorem alpha_part_131_6 : alphaPart 131 6 = 7644729204835836029340558 := by decide +kernel
theorem alpha_part_131_7 : alphaPart 131 7 = 7776589708849065501350541 := by decide +kernel
theorem alpha_part_131_8 : alphaPart 131 8 = 6217909453536809116299623 := by decide +kernel
theorem alpha_part_131_9 : alphaPart 131 9 = 8873415887299729883625753 := by decide +kernel
theorem alpha_part_131_10 : alphaPart 131 10 = 6803887192619683117379538 := by decide +kernel
theorem alpha_part_131_11 : alphaPart 131 11 = 9239132274488283684903317 := by decide +kernel
theorem alpha_part_131_12 : alphaPart 131 12 = 6689583761061460456603999 := by decide +kernel
theorem alpha_part_131_13 : alphaPart 131 13 = 7637854131011857843941257 := by decide +kernel
theorem alpha_part_131_14 : alphaPart 131 14 = 6738440579971328811398454 := by decide +kernel
theorem alpha_part_131_15 : alphaPart 131 15 = 5316507898976803031891450 := by decide +kernel
theorem alpha_part_131_16 : alphaPart 131 16 = 8971975097174828538528422 := by decide +kernel
theorem alpha_part_131_17 : alphaPart 131 17 = 7695159429941865838153879 := by decide +kernel
theorem alpha_part_131_18 : alphaPart 131 18 = 6866022217541915975679943 := by decide +kernel
theorem alpha_part_131_19 : alphaPart 131 19 = 8265544276506946997081856 := by decide +kernel
theorem alpha_part_131_20 : alphaPart 131 20 = 5034930024017833349012297 := by decide +kernel
theorem alpha_part_131_21 : alphaPart 131 21 = 7079773219014458575698913 := by decide +kernel
theorem alpha_part_131_22 : alphaPart 131 22 = 7613874223165252600259678 := by decide +kernel
theorem alpha_part_131_23 : alphaPart 131 23 = 6825135376192560434516586 := by decide +kernel
theorem alpha_part_131_24 : alphaPart 131 24 = 6614180127401887448317064 := by decide +kernel
theorem alpha_part_131_25 : alphaPart 131 25 = 6792088853288228053275652 := by decide +kernel
theorem alpha_part_131_26 : alphaPart 131 26 = 8975674043327919112657942 := by decide +kernel

theorem alpha_row_131 : alphaRow 131 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_131_0, alpha_part_131_1, alpha_part_131_2, alpha_part_131_3, alpha_part_131_4, alpha_part_131_5, alpha_part_131_6, alpha_part_131_7, alpha_part_131_8, alpha_part_131_9, alpha_part_131_10, alpha_part_131_11, alpha_part_131_12, alpha_part_131_13, alpha_part_131_14, alpha_part_131_15, alpha_part_131_16, alpha_part_131_17, alpha_part_131_18, alpha_part_131_19, alpha_part_131_20, alpha_part_131_21, alpha_part_131_22, alpha_part_131_23, alpha_part_131_24, alpha_part_131_25, alpha_part_131_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
