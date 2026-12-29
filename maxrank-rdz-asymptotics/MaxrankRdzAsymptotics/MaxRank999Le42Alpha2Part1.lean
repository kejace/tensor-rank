module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_36_0 : alphaPart 36 0 = 6196632061675497428957486 := by decide +kernel
theorem alpha_part_36_1 : alphaPart 36 1 = 7451418090102817811436503 := by decide +kernel
theorem alpha_part_36_2 : alphaPart 36 2 = 5773885034651770915542365 := by decide +kernel
theorem alpha_part_36_3 : alphaPart 36 3 = 5886668064546113903290179 := by decide +kernel
theorem alpha_part_36_4 : alphaPart 36 4 = 6929809751959683830056273 := by decide +kernel
theorem alpha_part_36_5 : alphaPart 36 5 = 6126189513951176602482394 := by decide +kernel
theorem alpha_part_36_6 : alphaPart 36 6 = 7444102548519184193007080 := by decide +kernel
theorem alpha_part_36_7 : alphaPart 36 7 = 6390043720868830831447321 := by decide +kernel
theorem alpha_part_36_8 : alphaPart 36 8 = 6312519490812385160913747 := by decide +kernel
theorem alpha_part_36_9 : alphaPart 36 9 = 7739446791982155053889029 := by decide +kernel
theorem alpha_part_36_10 : alphaPart 36 10 = 6907238565172023080904665 := by decide +kernel
theorem alpha_part_36_11 : alphaPart 36 11 = 7018605184421318292371993 := by decide +kernel
theorem alpha_part_36_12 : alphaPart 36 12 = 6249380079118709095473363 := by decide +kernel
theorem alpha_part_36_13 : alphaPart 36 13 = 7354007230544703063656442 := by decide +kernel
theorem alpha_part_36_14 : alphaPart 36 14 = 5052722416675556719312266 := by decide +kernel
theorem alpha_part_36_15 : alphaPart 36 15 = 5680755985068878732446772 := by decide +kernel
theorem alpha_part_36_16 : alphaPart 36 16 = 4791486674424034030497254 := by decide +kernel
theorem alpha_part_36_17 : alphaPart 36 17 = 5876955148572121863879655 := by decide +kernel
theorem alpha_part_36_18 : alphaPart 36 18 = 4991552285413114279561435 := by decide +kernel
theorem alpha_part_36_19 : alphaPart 36 19 = 5811515585673545667355875 := by decide +kernel
theorem alpha_part_36_20 : alphaPart 36 20 = 6510359927887574595681757 := by decide +kernel
theorem alpha_part_36_21 : alphaPart 36 21 = 6650741095750532283463488 := by decide +kernel
theorem alpha_part_36_22 : alphaPart 36 22 = 7381190955890180866427144 := by decide +kernel
theorem alpha_part_36_23 : alphaPart 36 23 = 6488605592341721828895777 := by decide +kernel
theorem alpha_part_36_24 : alphaPart 36 24 = 5676821007948779707953868 := by decide +kernel
theorem alpha_part_36_25 : alphaPart 36 25 = 6694619139471137076228852 := by decide +kernel
theorem alpha_part_36_26 : alphaPart 36 26 = 9256095701191465407604259 := by decide +kernel

theorem alpha_row_36 : alphaRow 36 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_36_0, alpha_part_36_1, alpha_part_36_2, alpha_part_36_3, alpha_part_36_4, alpha_part_36_5, alpha_part_36_6, alpha_part_36_7, alpha_part_36_8, alpha_part_36_9, alpha_part_36_10, alpha_part_36_11, alpha_part_36_12, alpha_part_36_13, alpha_part_36_14, alpha_part_36_15, alpha_part_36_16, alpha_part_36_17, alpha_part_36_18, alpha_part_36_19, alpha_part_36_20, alpha_part_36_21, alpha_part_36_22, alpha_part_36_23, alpha_part_36_24, alpha_part_36_25, alpha_part_36_26]
  decide +kernel

theorem alpha_part_37_0 : alphaPart 37 0 = 6834960800837996992873857 := by decide +kernel
theorem alpha_part_37_1 : alphaPart 37 1 = 7432964116691530067279132 := by decide +kernel
theorem alpha_part_37_2 : alphaPart 37 2 = 6157230027395593439702751 := by decide +kernel
theorem alpha_part_37_3 : alphaPart 37 3 = 7189708545849297270001211 := by decide +kernel
theorem alpha_part_37_4 : alphaPart 37 4 = 6440708083682856043448647 := by decide +kernel
theorem alpha_part_37_5 : alphaPart 37 5 = 5256361783168037592390084 := by decide +kernel
theorem alpha_part_37_6 : alphaPart 37 6 = 7416696227815479796395490 := by decide +kernel
theorem alpha_part_37_7 : alphaPart 37 7 = 7814714378005613991047927 := by decide +kernel
theorem alpha_part_37_8 : alphaPart 37 8 = 8432418808061711344812033 := by decide +kernel
theorem alpha_part_37_9 : alphaPart 37 9 = 5932518226255910230001855 := by decide +kernel
theorem alpha_part_37_10 : alphaPart 37 10 = 6195567210704143849958466 := by decide +kernel
theorem alpha_part_37_11 : alphaPart 37 11 = 8972725812000550311029655 := by decide +kernel
theorem alpha_part_37_12 : alphaPart 37 12 = 5214497708743899832186232 := by decide +kernel
theorem alpha_part_37_13 : alphaPart 37 13 = 8873653739098961041863855 := by decide +kernel
theorem alpha_part_37_14 : alphaPart 37 14 = 6726599874854598974469073 := by decide +kernel
theorem alpha_part_37_15 : alphaPart 37 15 = 7393155058964589855332341 := by decide +kernel
theorem alpha_part_37_16 : alphaPart 37 16 = 8303171301730989255955175 := by decide +kernel
theorem alpha_part_37_17 : alphaPart 37 17 = 5050048002613715153632559 := by decide +kernel
theorem alpha_part_37_18 : alphaPart 37 18 = 6874876674256848252678801 := by decide +kernel
theorem alpha_part_37_19 : alphaPart 37 19 = 6536454420267749170475849 := by decide +kernel
theorem alpha_part_37_20 : alphaPart 37 20 = 5832670485875923856797648 := by decide +kernel
theorem alpha_part_37_21 : alphaPart 37 21 = 6139637659292783995039400 := by decide +kernel
theorem alpha_part_37_22 : alphaPart 37 22 = 7323224318048145936690422 := by decide +kernel
theorem alpha_part_37_23 : alphaPart 37 23 = 5074123186806446205112655 := by decide +kernel
theorem alpha_part_37_24 : alphaPart 37 24 = 7252409546896615581764959 := by decide +kernel
theorem alpha_part_37_25 : alphaPart 37 25 = 8311922417463825998903511 := by decide +kernel
theorem alpha_part_37_26 : alphaPart 37 26 = 7028304494624269280973186 := by decide +kernel

theorem alpha_row_37 : alphaRow 37 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_37_0, alpha_part_37_1, alpha_part_37_2, alpha_part_37_3, alpha_part_37_4, alpha_part_37_5, alpha_part_37_6, alpha_part_37_7, alpha_part_37_8, alpha_part_37_9, alpha_part_37_10, alpha_part_37_11, alpha_part_37_12, alpha_part_37_13, alpha_part_37_14, alpha_part_37_15, alpha_part_37_16, alpha_part_37_17, alpha_part_37_18, alpha_part_37_19, alpha_part_37_20, alpha_part_37_21, alpha_part_37_22, alpha_part_37_23, alpha_part_37_24, alpha_part_37_25, alpha_part_37_26]
  decide +kernel

theorem alpha_part_38_0 : alphaPart 38 0 = 4446651355095469671577528 := by decide +kernel
theorem alpha_part_38_1 : alphaPart 38 1 = 7649755212885515490388716 := by decide +kernel
theorem alpha_part_38_2 : alphaPart 38 2 = 6057439045299936026313330 := by decide +kernel
theorem alpha_part_38_3 : alphaPart 38 3 = 6867481788571357087160149 := by decide +kernel
theorem alpha_part_38_4 : alphaPart 38 4 = 6407903909573992267691039 := by decide +kernel
theorem alpha_part_38_5 : alphaPart 38 5 = 5888334816729724037975716 := by decide +kernel
theorem alpha_part_38_6 : alphaPart 38 6 = 5253833689011720494675697 := by decide +kernel
theorem alpha_part_38_7 : alphaPart 38 7 = 6133792909751819503940670 := by decide +kernel
theorem alpha_part_38_8 : alphaPart 38 8 = 5763888649049940945180926 := by decide +kernel
theorem alpha_part_38_9 : alphaPart 38 9 = 6467550339070204771231135 := by decide +kernel
theorem alpha_part_38_10 : alphaPart 38 10 = 6867589419809528570980795 := by decide +kernel
theorem alpha_part_38_11 : alphaPart 38 11 = 5021915614785120917185214 := by decide +kernel
theorem alpha_part_38_12 : alphaPart 38 12 = 5772565347168020430895957 := by decide +kernel
theorem alpha_part_38_13 : alphaPart 38 13 = 7312523797302402739879518 := by decide +kernel
theorem alpha_part_38_14 : alphaPart 38 14 = 6394735905971508694054296 := by decide +kernel
theorem alpha_part_38_15 : alphaPart 38 15 = 6103615018038774104108436 := by decide +kernel
theorem alpha_part_38_16 : alphaPart 38 16 = 6439619911852421167116494 := by decide +kernel
theorem alpha_part_38_17 : alphaPart 38 17 = 6597716737946682365676957 := by decide +kernel
theorem alpha_part_38_18 : alphaPart 38 18 = 5809804874450905399306477 := by decide +kernel
theorem alpha_part_38_19 : alphaPart 38 19 = 6782260606992517854874835 := by decide +kernel
theorem alpha_part_38_20 : alphaPart 38 20 = 6274471952968641397629238 := by decide +kernel
theorem alpha_part_38_21 : alphaPart 38 21 = 4449571377470008472609486 := by decide +kernel
theorem alpha_part_38_22 : alphaPart 38 22 = 6590314810039305448872703 := by decide +kernel
theorem alpha_part_38_23 : alphaPart 38 23 = 6889191012630557378036444 := by decide +kernel
theorem alpha_part_38_24 : alphaPart 38 24 = 6046751457008330434009509 := by decide +kernel
theorem alpha_part_38_25 : alphaPart 38 25 = 4578757340188815494183762 := by decide +kernel
theorem alpha_part_38_26 : alphaPart 38 26 = 5690632982047213292746657 := by decide +kernel

theorem alpha_row_38 : alphaRow 38 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_38_0, alpha_part_38_1, alpha_part_38_2, alpha_part_38_3, alpha_part_38_4, alpha_part_38_5, alpha_part_38_6, alpha_part_38_7, alpha_part_38_8, alpha_part_38_9, alpha_part_38_10, alpha_part_38_11, alpha_part_38_12, alpha_part_38_13, alpha_part_38_14, alpha_part_38_15, alpha_part_38_16, alpha_part_38_17, alpha_part_38_18, alpha_part_38_19, alpha_part_38_20, alpha_part_38_21, alpha_part_38_22, alpha_part_38_23, alpha_part_38_24, alpha_part_38_25, alpha_part_38_26]
  decide +kernel

theorem alpha_part_39_0 : alphaPart 39 0 = 8177241069347531554869980 := by decide +kernel
theorem alpha_part_39_1 : alphaPart 39 1 = 8464500196489720735596701 := by decide +kernel
theorem alpha_part_39_2 : alphaPart 39 2 = 5967099596756837896757877 := by decide +kernel
theorem alpha_part_39_3 : alphaPart 39 3 = 8488141352784929949768648 := by decide +kernel
theorem alpha_part_39_4 : alphaPart 39 4 = 7510535665779822141170978 := by decide +kernel
theorem alpha_part_39_5 : alphaPart 39 5 = 8089935635143846965408675 := by decide +kernel
theorem alpha_part_39_6 : alphaPart 39 6 = 5356045106681135637482009 := by decide +kernel
theorem alpha_part_39_7 : alphaPart 39 7 = 7726228009317781784001550 := by decide +kernel
theorem alpha_part_39_8 : alphaPart 39 8 = 6838568903687062936942182 := by decide +kernel
theorem alpha_part_39_9 : alphaPart 39 9 = 7649153579369751561001482 := by decide +kernel
theorem alpha_part_39_10 : alphaPart 39 10 = 7358641099407923482515464 := by decide +kernel
theorem alpha_part_39_11 : alphaPart 39 11 = 7262842743533577042973395 := by decide +kernel
theorem alpha_part_39_12 : alphaPart 39 12 = 6703646783891182506572831 := by decide +kernel
theorem alpha_part_39_13 : alphaPart 39 13 = 8379227903850601967289395 := by decide +kernel
theorem alpha_part_39_14 : alphaPart 39 14 = 6672461951426937467224679 := by decide +kernel
theorem alpha_part_39_15 : alphaPart 39 15 = 7862443686389158092060899 := by decide +kernel
theorem alpha_part_39_16 : alphaPart 39 16 = 8408925619484265821103175 := by decide +kernel
theorem alpha_part_39_17 : alphaPart 39 17 = 7977234724142224444183872 := by decide +kernel
theorem alpha_part_39_18 : alphaPart 39 18 = 7437129594563799959663046 := by decide +kernel
theorem alpha_part_39_19 : alphaPart 39 19 = 6460632242509197493486802 := by decide +kernel
theorem alpha_part_39_20 : alphaPart 39 20 = 9571705158266981685296200 := by decide +kernel
theorem alpha_part_39_21 : alphaPart 39 21 = 8407601711867895310085970 := by decide +kernel
theorem alpha_part_39_22 : alphaPart 39 22 = 5424286125529868698702083 := by decide +kernel
theorem alpha_part_39_23 : alphaPart 39 23 = 6167840170969242325789459 := by decide +kernel
theorem alpha_part_39_24 : alphaPart 39 24 = 6669907540273119747477104 := by decide +kernel
theorem alpha_part_39_25 : alphaPart 39 25 = 6639550135666130324049322 := by decide +kernel
theorem alpha_part_39_26 : alphaPart 39 26 = 5921981987281265052985047 := by decide +kernel

theorem alpha_row_39 : alphaRow 39 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_39_0, alpha_part_39_1, alpha_part_39_2, alpha_part_39_3, alpha_part_39_4, alpha_part_39_5, alpha_part_39_6, alpha_part_39_7, alpha_part_39_8, alpha_part_39_9, alpha_part_39_10, alpha_part_39_11, alpha_part_39_12, alpha_part_39_13, alpha_part_39_14, alpha_part_39_15, alpha_part_39_16, alpha_part_39_17, alpha_part_39_18, alpha_part_39_19, alpha_part_39_20, alpha_part_39_21, alpha_part_39_22, alpha_part_39_23, alpha_part_39_24, alpha_part_39_25, alpha_part_39_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
