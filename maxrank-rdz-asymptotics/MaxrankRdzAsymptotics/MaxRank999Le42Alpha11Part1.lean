module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_180_0 : alphaPart 180 0 = 7543369404794897808751251 := by decide +kernel
theorem alpha_part_180_1 : alphaPart 180 1 = 10119709284337453151077627 := by decide +kernel
theorem alpha_part_180_2 : alphaPart 180 2 = 10227258781683808511720630 := by decide +kernel
theorem alpha_part_180_3 : alphaPart 180 3 = 7763305221130287359487588 := by decide +kernel
theorem alpha_part_180_4 : alphaPart 180 4 = 11479766065218808360581982 := by decide +kernel
theorem alpha_part_180_5 : alphaPart 180 5 = 7863699358478141106934333 := by decide +kernel
theorem alpha_part_180_6 : alphaPart 180 6 = 7115928661708722875334125 := by decide +kernel
theorem alpha_part_180_7 : alphaPart 180 7 = 8929614216395398045457470 := by decide +kernel
theorem alpha_part_180_8 : alphaPart 180 8 = 7917324276695358351273612 := by decide +kernel
theorem alpha_part_180_9 : alphaPart 180 9 = 9597007649472880901421354 := by decide +kernel
theorem alpha_part_180_10 : alphaPart 180 10 = 8785175477228307943384231 := by decide +kernel
theorem alpha_part_180_11 : alphaPart 180 11 = 9092157133485256428904206 := by decide +kernel
theorem alpha_part_180_12 : alphaPart 180 12 = 10252618250783886466991016 := by decide +kernel
theorem alpha_part_180_13 : alphaPart 180 13 = 6572417044334390622145875 := by decide +kernel
theorem alpha_part_180_14 : alphaPart 180 14 = 6550492339147945892360781 := by decide +kernel
theorem alpha_part_180_15 : alphaPart 180 15 = 5796679484341943495969715 := by decide +kernel
theorem alpha_part_180_16 : alphaPart 180 16 = 9882963364563262620043893 := by decide +kernel
theorem alpha_part_180_17 : alphaPart 180 17 = 9221582802850304701859423 := by decide +kernel
theorem alpha_part_180_18 : alphaPart 180 18 = 7146394798913426949433800 := by decide +kernel
theorem alpha_part_180_19 : alphaPart 180 19 = 8997060275895387689826338 := by decide +kernel
theorem alpha_part_180_20 : alphaPart 180 20 = 8041117474154076627956258 := by decide +kernel
theorem alpha_part_180_21 : alphaPart 180 21 = 7034354529725172355756992 := by decide +kernel
theorem alpha_part_180_22 : alphaPart 180 22 = 9779196434994535108996463 := by decide +kernel
theorem alpha_part_180_23 : alphaPart 180 23 = 8567991364053605577377995 := by decide +kernel
theorem alpha_part_180_24 : alphaPart 180 24 = 10307553326297307003482097 := by decide +kernel
theorem alpha_part_180_25 : alphaPart 180 25 = 9721233650093909982628554 := by decide +kernel
theorem alpha_part_180_26 : alphaPart 180 26 = 10035373063164890975881163 := by decide +kernel

theorem alpha_row_180 : alphaRow 180 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_180_0, alpha_part_180_1, alpha_part_180_2, alpha_part_180_3, alpha_part_180_4, alpha_part_180_5, alpha_part_180_6, alpha_part_180_7, alpha_part_180_8, alpha_part_180_9, alpha_part_180_10, alpha_part_180_11, alpha_part_180_12, alpha_part_180_13, alpha_part_180_14, alpha_part_180_15, alpha_part_180_16, alpha_part_180_17, alpha_part_180_18, alpha_part_180_19, alpha_part_180_20, alpha_part_180_21, alpha_part_180_22, alpha_part_180_23, alpha_part_180_24, alpha_part_180_25, alpha_part_180_26]
  decide +kernel

theorem alpha_part_181_0 : alphaPart 181 0 = 7532226896638336202845358 := by decide +kernel
theorem alpha_part_181_1 : alphaPart 181 1 = 7233234358595063767964190 := by decide +kernel
theorem alpha_part_181_2 : alphaPart 181 2 = 6605634626331372568418251 := by decide +kernel
theorem alpha_part_181_3 : alphaPart 181 3 = 7048348473159869483796278 := by decide +kernel
theorem alpha_part_181_4 : alphaPart 181 4 = 7582138335273111454839471 := by decide +kernel
theorem alpha_part_181_5 : alphaPart 181 5 = 6931315786981410482975296 := by decide +kernel
theorem alpha_part_181_6 : alphaPart 181 6 = 7338429965234077983798746 := by decide +kernel
theorem alpha_part_181_7 : alphaPart 181 7 = 9072073639815034526842585 := by decide +kernel
theorem alpha_part_181_8 : alphaPart 181 8 = 8339893100757488495486400 := by decide +kernel
theorem alpha_part_181_9 : alphaPart 181 9 = 7084339501320282644389854 := by decide +kernel
theorem alpha_part_181_10 : alphaPart 181 10 = 6980452105163767106402717 := by decide +kernel
theorem alpha_part_181_11 : alphaPart 181 11 = 9582420474898976372371050 := by decide +kernel
theorem alpha_part_181_12 : alphaPart 181 12 = 7929832361707274766074381 := by decide +kernel
theorem alpha_part_181_13 : alphaPart 181 13 = 7843785229092424904787884 := by decide +kernel
theorem alpha_part_181_14 : alphaPart 181 14 = 7577414902809675589465295 := by decide +kernel
theorem alpha_part_181_15 : alphaPart 181 15 = 6816996897611600983331682 := by decide +kernel
theorem alpha_part_181_16 : alphaPart 181 16 = 8607654422086903834891358 := by decide +kernel
theorem alpha_part_181_17 : alphaPart 181 17 = 6563335260685012026663163 := by decide +kernel
theorem alpha_part_181_18 : alphaPart 181 18 = 8365797894863523961545382 := by decide +kernel
theorem alpha_part_181_19 : alphaPart 181 19 = 7445738388080422136532213 := by decide +kernel
theorem alpha_part_181_20 : alphaPart 181 20 = 7685119040590476318856527 := by decide +kernel
theorem alpha_part_181_21 : alphaPart 181 21 = 7584057200597628099874634 := by decide +kernel
theorem alpha_part_181_22 : alphaPart 181 22 = 5747036885126827793639293 := by decide +kernel
theorem alpha_part_181_23 : alphaPart 181 23 = 7417914633226674318278753 := by decide +kernel
theorem alpha_part_181_24 : alphaPart 181 24 = 7550384385069501847047003 := by decide +kernel
theorem alpha_part_181_25 : alphaPart 181 25 = 6182919130317257701746958 := by decide +kernel
theorem alpha_part_181_26 : alphaPart 181 26 = 8197990079577096672818974 := by decide +kernel

theorem alpha_row_181 : alphaRow 181 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_181_0, alpha_part_181_1, alpha_part_181_2, alpha_part_181_3, alpha_part_181_4, alpha_part_181_5, alpha_part_181_6, alpha_part_181_7, alpha_part_181_8, alpha_part_181_9, alpha_part_181_10, alpha_part_181_11, alpha_part_181_12, alpha_part_181_13, alpha_part_181_14, alpha_part_181_15, alpha_part_181_16, alpha_part_181_17, alpha_part_181_18, alpha_part_181_19, alpha_part_181_20, alpha_part_181_21, alpha_part_181_22, alpha_part_181_23, alpha_part_181_24, alpha_part_181_25, alpha_part_181_26]
  decide +kernel

theorem alpha_part_182_0 : alphaPart 182 0 = 6675221133115850869735847 := by decide +kernel
theorem alpha_part_182_1 : alphaPart 182 1 = 7718884136736739552955896 := by decide +kernel
theorem alpha_part_182_2 : alphaPart 182 2 = 8054074842464423466664589 := by decide +kernel
theorem alpha_part_182_3 : alphaPart 182 3 = 8128294767445361279968141 := by decide +kernel
theorem alpha_part_182_4 : alphaPart 182 4 = 8907646038116761360141950 := by decide +kernel
theorem alpha_part_182_5 : alphaPart 182 5 = 8646781936949482998074078 := by decide +kernel
theorem alpha_part_182_6 : alphaPart 182 6 = 8345825574977139254903832 := by decide +kernel
theorem alpha_part_182_7 : alphaPart 182 7 = 7859646646795116474132451 := by decide +kernel
theorem alpha_part_182_8 : alphaPart 182 8 = 9957566936033529460522975 := by decide +kernel
theorem alpha_part_182_9 : alphaPart 182 9 = 8346432686166494021909376 := by decide +kernel
theorem alpha_part_182_10 : alphaPart 182 10 = 9797110370164074417504769 := by decide +kernel
theorem alpha_part_182_11 : alphaPart 182 11 = 7634370418748159791796516 := by decide +kernel
theorem alpha_part_182_12 : alphaPart 182 12 = 9076008118105801253834141 := by decide +kernel
theorem alpha_part_182_13 : alphaPart 182 13 = 9869291312067812197289924 := by decide +kernel
theorem alpha_part_182_14 : alphaPart 182 14 = 6840264942218217416342755 := by decide +kernel
theorem alpha_part_182_15 : alphaPart 182 15 = 8090425013669856975139508 := by decide +kernel
theorem alpha_part_182_16 : alphaPart 182 16 = 10664218953929974262157070 := by decide +kernel
theorem alpha_part_182_17 : alphaPart 182 17 = 8414700687957421836959219 := by decide +kernel
theorem alpha_part_182_18 : alphaPart 182 18 = 7013591347948105120983283 := by decide +kernel
theorem alpha_part_182_19 : alphaPart 182 19 = 8437844871810323276414498 := by decide +kernel
theorem alpha_part_182_20 : alphaPart 182 20 = 8063066471244575142826071 := by decide +kernel
theorem alpha_part_182_21 : alphaPart 182 21 = 7084341252296144626888396 := by decide +kernel
theorem alpha_part_182_22 : alphaPart 182 22 = 7889588140053513983452766 := by decide +kernel
theorem alpha_part_182_23 : alphaPart 182 23 = 8460732648401947582677956 := by decide +kernel
theorem alpha_part_182_24 : alphaPart 182 24 = 9153112689320795837786170 := by decide +kernel
theorem alpha_part_182_25 : alphaPart 182 25 = 7546733188932697267863368 := by decide +kernel
theorem alpha_part_182_26 : alphaPart 182 26 = 7836879574112341072289517 := by decide +kernel

theorem alpha_row_182 : alphaRow 182 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_182_0, alpha_part_182_1, alpha_part_182_2, alpha_part_182_3, alpha_part_182_4, alpha_part_182_5, alpha_part_182_6, alpha_part_182_7, alpha_part_182_8, alpha_part_182_9, alpha_part_182_10, alpha_part_182_11, alpha_part_182_12, alpha_part_182_13, alpha_part_182_14, alpha_part_182_15, alpha_part_182_16, alpha_part_182_17, alpha_part_182_18, alpha_part_182_19, alpha_part_182_20, alpha_part_182_21, alpha_part_182_22, alpha_part_182_23, alpha_part_182_24, alpha_part_182_25, alpha_part_182_26]
  decide +kernel

theorem alpha_part_183_0 : alphaPart 183 0 = 9602564237626351953649688 := by decide +kernel
theorem alpha_part_183_1 : alphaPart 183 1 = 9046489982047877989588399 := by decide +kernel
theorem alpha_part_183_2 : alphaPart 183 2 = 8817841366010124445752814 := by decide +kernel
theorem alpha_part_183_3 : alphaPart 183 3 = 7676838698073471968864985 := by decide +kernel
theorem alpha_part_183_4 : alphaPart 183 4 = 8412673940708005467255918 := by decide +kernel
theorem alpha_part_183_5 : alphaPart 183 5 = 8901671945177402504897155 := by decide +kernel
theorem alpha_part_183_6 : alphaPart 183 6 = 9115497948994946440639588 := by decide +kernel
theorem alpha_part_183_7 : alphaPart 183 7 = 10168087817591018020951752 := by decide +kernel
theorem alpha_part_183_8 : alphaPart 183 8 = 10528047544930329564710984 := by decide +kernel
theorem alpha_part_183_9 : alphaPart 183 9 = 7446542657286706612108868 := by decide +kernel
theorem alpha_part_183_10 : alphaPart 183 10 = 9875068338398422783758145 := by decide +kernel
theorem alpha_part_183_11 : alphaPart 183 11 = 10424254045219085022809160 := by decide +kernel
theorem alpha_part_183_12 : alphaPart 183 12 = 12508833190720372716643618 := by decide +kernel
theorem alpha_part_183_13 : alphaPart 183 13 = 10656741189230921571981403 := by decide +kernel
theorem alpha_part_183_14 : alphaPart 183 14 = 11402144231535698938904182 := by decide +kernel
theorem alpha_part_183_15 : alphaPart 183 15 = 8236639664230636872069275 := by decide +kernel
theorem alpha_part_183_16 : alphaPart 183 16 = 10837700523713534900575728 := by decide +kernel
theorem alpha_part_183_17 : alphaPart 183 17 = 10733766473215904542174099 := by decide +kernel
theorem alpha_part_183_18 : alphaPart 183 18 = 11984138345881584131639479 := by decide +kernel
theorem alpha_part_183_19 : alphaPart 183 19 = 8089764885563034607570391 := by decide +kernel
theorem alpha_part_183_20 : alphaPart 183 20 = 9067635093702372432760110 := by decide +kernel
theorem alpha_part_183_21 : alphaPart 183 21 = 8779425400773337244554402 := by decide +kernel
theorem alpha_part_183_22 : alphaPart 183 22 = 7999010198585785444381070 := by decide +kernel
theorem alpha_part_183_23 : alphaPart 183 23 = 10256516424589855322671815 := by decide +kernel
theorem alpha_part_183_24 : alphaPart 183 24 = 8196306606188125973426028 := by decide +kernel
theorem alpha_part_183_25 : alphaPart 183 25 = 9343887428975689824461614 := by decide +kernel
theorem alpha_part_183_26 : alphaPart 183 26 = 8704656560426563828803880 := by decide +kernel

theorem alpha_row_183 : alphaRow 183 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_183_0, alpha_part_183_1, alpha_part_183_2, alpha_part_183_3, alpha_part_183_4, alpha_part_183_5, alpha_part_183_6, alpha_part_183_7, alpha_part_183_8, alpha_part_183_9, alpha_part_183_10, alpha_part_183_11, alpha_part_183_12, alpha_part_183_13, alpha_part_183_14, alpha_part_183_15, alpha_part_183_16, alpha_part_183_17, alpha_part_183_18, alpha_part_183_19, alpha_part_183_20, alpha_part_183_21, alpha_part_183_22, alpha_part_183_23, alpha_part_183_24, alpha_part_183_25, alpha_part_183_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
