module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_48_0 : alphaPart 48 0 = 6282640243002557389834236 := by decide +kernel
theorem alpha_part_48_1 : alphaPart 48 1 = 6786463012669835048437735 := by decide +kernel
theorem alpha_part_48_2 : alphaPart 48 2 = 6887332453755077720857916 := by decide +kernel
theorem alpha_part_48_3 : alphaPart 48 3 = 6874141495240692052802640 := by decide +kernel
theorem alpha_part_48_4 : alphaPart 48 4 = 7804418759124020882053651 := by decide +kernel
theorem alpha_part_48_5 : alphaPart 48 5 = 8819019767790532086941865 := by decide +kernel
theorem alpha_part_48_6 : alphaPart 48 6 = 5670178257958916692373466 := by decide +kernel
theorem alpha_part_48_7 : alphaPart 48 7 = 6453634893011254108895718 := by decide +kernel
theorem alpha_part_48_8 : alphaPart 48 8 = 6039617962637986102132881 := by decide +kernel
theorem alpha_part_48_9 : alphaPart 48 9 = 6530915494045853602666729 := by decide +kernel
theorem alpha_part_48_10 : alphaPart 48 10 = 8838453540962740413145187 := by decide +kernel
theorem alpha_part_48_11 : alphaPart 48 11 = 5975326061875069679255260 := by decide +kernel
theorem alpha_part_48_12 : alphaPart 48 12 = 6794907561378068938474718 := by decide +kernel
theorem alpha_part_48_13 : alphaPart 48 13 = 6449115002057139192772341 := by decide +kernel
theorem alpha_part_48_14 : alphaPart 48 14 = 6389327876339410224208086 := by decide +kernel
theorem alpha_part_48_15 : alphaPart 48 15 = 6284964069358136669225795 := by decide +kernel
theorem alpha_part_48_16 : alphaPart 48 16 = 6898058877644450625915821 := by decide +kernel
theorem alpha_part_48_17 : alphaPart 48 17 = 7085295929810730906436486 := by decide +kernel
theorem alpha_part_48_18 : alphaPart 48 18 = 6629484026679039098338443 := by decide +kernel
theorem alpha_part_48_19 : alphaPart 48 19 = 6626562551689165192214759 := by decide +kernel
theorem alpha_part_48_20 : alphaPart 48 20 = 4927357573633039813033911 := by decide +kernel
theorem alpha_part_48_21 : alphaPart 48 21 = 6806685660450618342967347 := by decide +kernel
theorem alpha_part_48_22 : alphaPart 48 22 = 7016094600287859150124804 := by decide +kernel
theorem alpha_part_48_23 : alphaPart 48 23 = 7901552468259145713167117 := by decide +kernel
theorem alpha_part_48_24 : alphaPart 48 24 = 7137878685598794117468387 := by decide +kernel
theorem alpha_part_48_25 : alphaPart 48 25 = 7044800488650941106909466 := by decide +kernel
theorem alpha_part_48_26 : alphaPart 48 26 = 6209826768601692586833743 := by decide +kernel

theorem alpha_row_48 : alphaRow 48 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_48_0, alpha_part_48_1, alpha_part_48_2, alpha_part_48_3, alpha_part_48_4, alpha_part_48_5, alpha_part_48_6, alpha_part_48_7, alpha_part_48_8, alpha_part_48_9, alpha_part_48_10, alpha_part_48_11, alpha_part_48_12, alpha_part_48_13, alpha_part_48_14, alpha_part_48_15, alpha_part_48_16, alpha_part_48_17, alpha_part_48_18, alpha_part_48_19, alpha_part_48_20, alpha_part_48_21, alpha_part_48_22, alpha_part_48_23, alpha_part_48_24, alpha_part_48_25, alpha_part_48_26]
  decide +kernel

theorem alpha_part_49_0 : alphaPart 49 0 = 9819500697652252968759197 := by decide +kernel
theorem alpha_part_49_1 : alphaPart 49 1 = 6506796069958675854107209 := by decide +kernel
theorem alpha_part_49_2 : alphaPart 49 2 = 6334146063851131294593176 := by decide +kernel
theorem alpha_part_49_3 : alphaPart 49 3 = 8312637256433449157974345 := by decide +kernel
theorem alpha_part_49_4 : alphaPart 49 4 = 8429462879209490034360896 := by decide +kernel
theorem alpha_part_49_5 : alphaPart 49 5 = 7590932848664224889361040 := by decide +kernel
theorem alpha_part_49_6 : alphaPart 49 6 = 8677413339833048425882163 := by decide +kernel
theorem alpha_part_49_7 : alphaPart 49 7 = 6838602648833715699044896 := by decide +kernel
theorem alpha_part_49_8 : alphaPart 49 8 = 6833454951347802496218206 := by decide +kernel
theorem alpha_part_49_9 : alphaPart 49 9 = 8904098285886294096364436 := by decide +kernel
theorem alpha_part_49_10 : alphaPart 49 10 = 10297607232259784047917972 := by decide +kernel
theorem alpha_part_49_11 : alphaPart 49 11 = 7336753682266456220155863 := by decide +kernel
theorem alpha_part_49_12 : alphaPart 49 12 = 9085969501611861231395856 := by decide +kernel
theorem alpha_part_49_13 : alphaPart 49 13 = 7012139985959682872434398 := by decide +kernel
theorem alpha_part_49_14 : alphaPart 49 14 = 7252467520010860937807018 := by decide +kernel
theorem alpha_part_49_15 : alphaPart 49 15 = 8309189697647017441732418 := by decide +kernel
theorem alpha_part_49_16 : alphaPart 49 16 = 8083091077093155551546141 := by decide +kernel
theorem alpha_part_49_17 : alphaPart 49 17 = 7996351028806690311030658 := by decide +kernel
theorem alpha_part_49_18 : alphaPart 49 18 = 6223115892351776728009287 := by decide +kernel
theorem alpha_part_49_19 : alphaPart 49 19 = 7948498316212843262324844 := by decide +kernel
theorem alpha_part_49_20 : alphaPart 49 20 = 6887069889393732125469334 := by decide +kernel
theorem alpha_part_49_21 : alphaPart 49 21 = 8966011291731883877611711 := by decide +kernel
theorem alpha_part_49_22 : alphaPart 49 22 = 7899541417874055520327632 := by decide +kernel
theorem alpha_part_49_23 : alphaPart 49 23 = 7665850652377038514995707 := by decide +kernel
theorem alpha_part_49_24 : alphaPart 49 24 = 8248155633473365543077525 := by decide +kernel
theorem alpha_part_49_25 : alphaPart 49 25 = 9500407617064904522298538 := by decide +kernel
theorem alpha_part_49_26 : alphaPart 49 26 = 8205269811584774570467098 := by decide +kernel

theorem alpha_row_49 : alphaRow 49 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_49_0, alpha_part_49_1, alpha_part_49_2, alpha_part_49_3, alpha_part_49_4, alpha_part_49_5, alpha_part_49_6, alpha_part_49_7, alpha_part_49_8, alpha_part_49_9, alpha_part_49_10, alpha_part_49_11, alpha_part_49_12, alpha_part_49_13, alpha_part_49_14, alpha_part_49_15, alpha_part_49_16, alpha_part_49_17, alpha_part_49_18, alpha_part_49_19, alpha_part_49_20, alpha_part_49_21, alpha_part_49_22, alpha_part_49_23, alpha_part_49_24, alpha_part_49_25, alpha_part_49_26]
  decide +kernel

theorem alpha_part_50_0 : alphaPart 50 0 = 7733075537711159485058229 := by decide +kernel
theorem alpha_part_50_1 : alphaPart 50 1 = 6088488636118594375143137 := by decide +kernel
theorem alpha_part_50_2 : alphaPart 50 2 = 6302455629697070633643847 := by decide +kernel
theorem alpha_part_50_3 : alphaPart 50 3 = 7086808077407156534720624 := by decide +kernel
theorem alpha_part_50_4 : alphaPart 50 4 = 6525647736065541379535961 := by decide +kernel
theorem alpha_part_50_5 : alphaPart 50 5 = 6857144416848512172709111 := by decide +kernel
theorem alpha_part_50_6 : alphaPart 50 6 = 7401120002706532929686833 := by decide +kernel
theorem alpha_part_50_7 : alphaPart 50 7 = 5327197446462133658269565 := by decide +kernel
theorem alpha_part_50_8 : alphaPart 50 8 = 5881630535626325079201753 := by decide +kernel
theorem alpha_part_50_9 : alphaPart 50 9 = 7993500654872727069278968 := by decide +kernel
theorem alpha_part_50_10 : alphaPart 50 10 = 6933454114294301818382449 := by decide +kernel
theorem alpha_part_50_11 : alphaPart 50 11 = 7022643042299257564551417 := by decide +kernel
theorem alpha_part_50_12 : alphaPart 50 12 = 7066421020972536913976272 := by decide +kernel
theorem alpha_part_50_13 : alphaPart 50 13 = 6095671858078722817352776 := by decide +kernel
theorem alpha_part_50_14 : alphaPart 50 14 = 5395554432896870117643725 := by decide +kernel
theorem alpha_part_50_15 : alphaPart 50 15 = 7127592305245410054025834 := by decide +kernel
theorem alpha_part_50_16 : alphaPart 50 16 = 5523134992537243711730067 := by decide +kernel
theorem alpha_part_50_17 : alphaPart 50 17 = 4788573006405556356342575 := by decide +kernel
theorem alpha_part_50_18 : alphaPart 50 18 = 5692505744778035336893275 := by decide +kernel
theorem alpha_part_50_19 : alphaPart 50 19 = 6140475393119621510228272 := by decide +kernel
theorem alpha_part_50_20 : alphaPart 50 20 = 5361074726101977907349236 := by decide +kernel
theorem alpha_part_50_21 : alphaPart 50 21 = 5732844039572178089269788 := by decide +kernel
theorem alpha_part_50_22 : alphaPart 50 22 = 5966764795869609424387554 := by decide +kernel
theorem alpha_part_50_23 : alphaPart 50 23 = 5526881451051324267219602 := by decide +kernel
theorem alpha_part_50_24 : alphaPart 50 24 = 6569328811201509685441346 := by decide +kernel
theorem alpha_part_50_25 : alphaPart 50 25 = 7165736210798808538940350 := by decide +kernel
theorem alpha_part_50_26 : alphaPart 50 26 = 7234162963050942618348054 := by decide +kernel

theorem alpha_row_50 : alphaRow 50 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_50_0, alpha_part_50_1, alpha_part_50_2, alpha_part_50_3, alpha_part_50_4, alpha_part_50_5, alpha_part_50_6, alpha_part_50_7, alpha_part_50_8, alpha_part_50_9, alpha_part_50_10, alpha_part_50_11, alpha_part_50_12, alpha_part_50_13, alpha_part_50_14, alpha_part_50_15, alpha_part_50_16, alpha_part_50_17, alpha_part_50_18, alpha_part_50_19, alpha_part_50_20, alpha_part_50_21, alpha_part_50_22, alpha_part_50_23, alpha_part_50_24, alpha_part_50_25, alpha_part_50_26]
  decide +kernel

theorem alpha_part_51_0 : alphaPart 51 0 = 8314460010489835590168894 := by decide +kernel
theorem alpha_part_51_1 : alphaPart 51 1 = 6681825819728759566660875 := by decide +kernel
theorem alpha_part_51_2 : alphaPart 51 2 = 5055621566548869483831217 := by decide +kernel
theorem alpha_part_51_3 : alphaPart 51 3 = 6917104768719370867224944 := by decide +kernel
theorem alpha_part_51_4 : alphaPart 51 4 = 5834801533399084293823492 := by decide +kernel
theorem alpha_part_51_5 : alphaPart 51 5 = 7281591669959099145429846 := by decide +kernel
theorem alpha_part_51_6 : alphaPart 51 6 = 5863552234374833422885268 := by decide +kernel
theorem alpha_part_51_7 : alphaPart 51 7 = 7301035447052885854277455 := by decide +kernel
theorem alpha_part_51_8 : alphaPart 51 8 = 6262408146545346249170272 := by decide +kernel
theorem alpha_part_51_9 : alphaPart 51 9 = 9505212526289284006131747 := by decide +kernel
theorem alpha_part_51_10 : alphaPart 51 10 = 7200412677484269260913282 := by decide +kernel
theorem alpha_part_51_11 : alphaPart 51 11 = 5703898883923684170001670 := by decide +kernel
theorem alpha_part_51_12 : alphaPart 51 12 = 7019390167401054229680044 := by decide +kernel
theorem alpha_part_51_13 : alphaPart 51 13 = 4913344015565493702187999 := by decide +kernel
theorem alpha_part_51_14 : alphaPart 51 14 = 5808776765926249871458559 := by decide +kernel
theorem alpha_part_51_15 : alphaPart 51 15 = 6754713510967641435471312 := by decide +kernel
theorem alpha_part_51_16 : alphaPart 51 16 = 6886758587052847672554046 := by decide +kernel
theorem alpha_part_51_17 : alphaPart 51 17 = 7610875431716754372862667 := by decide +kernel
theorem alpha_part_51_18 : alphaPart 51 18 = 6319045475415498173567661 := by decide +kernel
theorem alpha_part_51_19 : alphaPart 51 19 = 7468241202680249888081157 := by decide +kernel
theorem alpha_part_51_20 : alphaPart 51 20 = 6481986505406425295964580 := by decide +kernel
theorem alpha_part_51_21 : alphaPart 51 21 = 6943048089476370088856667 := by decide +kernel
theorem alpha_part_51_22 : alphaPart 51 22 = 7184306811773183676692860 := by decide +kernel
theorem alpha_part_51_23 : alphaPart 51 23 = 5720190845747996226586681 := by decide +kernel
theorem alpha_part_51_24 : alphaPart 51 24 = 8831129362577351127795663 := by decide +kernel
theorem alpha_part_51_25 : alphaPart 51 25 = 6926790286553849965103060 := by decide +kernel
theorem alpha_part_51_26 : alphaPart 51 26 = 6664610815498410656940365 := by decide +kernel

theorem alpha_row_51 : alphaRow 51 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_51_0, alpha_part_51_1, alpha_part_51_2, alpha_part_51_3, alpha_part_51_4, alpha_part_51_5, alpha_part_51_6, alpha_part_51_7, alpha_part_51_8, alpha_part_51_9, alpha_part_51_10, alpha_part_51_11, alpha_part_51_12, alpha_part_51_13, alpha_part_51_14, alpha_part_51_15, alpha_part_51_16, alpha_part_51_17, alpha_part_51_18, alpha_part_51_19, alpha_part_51_20, alpha_part_51_21, alpha_part_51_22, alpha_part_51_23, alpha_part_51_24, alpha_part_51_25, alpha_part_51_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
