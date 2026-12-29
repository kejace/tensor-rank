module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_256_0 : alphaPart 256 0 = 10127464768131503902671642 := by decide +kernel
theorem alpha_part_256_1 : alphaPart 256 1 = 10765715818044893719338218 := by decide +kernel
theorem alpha_part_256_2 : alphaPart 256 2 = 7134369868389003692819603 := by decide +kernel
theorem alpha_part_256_3 : alphaPart 256 3 = 11103304857239998118568559 := by decide +kernel
theorem alpha_part_256_4 : alphaPart 256 4 = 7296135228183912605009658 := by decide +kernel
theorem alpha_part_256_5 : alphaPart 256 5 = 7812305569977703988100649 := by decide +kernel
theorem alpha_part_256_6 : alphaPart 256 6 = 10179077000482025805693036 := by decide +kernel
theorem alpha_part_256_7 : alphaPart 256 7 = 6651490904885189541255116 := by decide +kernel
theorem alpha_part_256_8 : alphaPart 256 8 = 8104311966406402365281163 := by decide +kernel
theorem alpha_part_256_9 : alphaPart 256 9 = 10336899355539070557283050 := by decide +kernel
theorem alpha_part_256_10 : alphaPart 256 10 = 8510902071670827589364893 := by decide +kernel
theorem alpha_part_256_11 : alphaPart 256 11 = 10921735301085890220106570 := by decide +kernel
theorem alpha_part_256_12 : alphaPart 256 12 = 7131437958419504517727857 := by decide +kernel
theorem alpha_part_256_13 : alphaPart 256 13 = 7237094887978194142767596 := by decide +kernel
theorem alpha_part_256_14 : alphaPart 256 14 = 8959058007455906435755669 := by decide +kernel
theorem alpha_part_256_15 : alphaPart 256 15 = 11527021368421094165641899 := by decide +kernel
theorem alpha_part_256_16 : alphaPart 256 16 = 8804459710345587128872621 := by decide +kernel
theorem alpha_part_256_17 : alphaPart 256 17 = 8111373094940049113511027 := by decide +kernel
theorem alpha_part_256_18 : alphaPart 256 18 = 11064041523201468173926301 := by decide +kernel
theorem alpha_part_256_19 : alphaPart 256 19 = 10175970551670206410510329 := by decide +kernel
theorem alpha_part_256_20 : alphaPart 256 20 = 7775394358191373533259124 := by decide +kernel
theorem alpha_part_256_21 : alphaPart 256 21 = 10212790137315162884766384 := by decide +kernel
theorem alpha_part_256_22 : alphaPart 256 22 = 6639238102980442694821608 := by decide +kernel
theorem alpha_part_256_23 : alphaPart 256 23 = 6857411732373395515277838 := by decide +kernel
theorem alpha_part_256_24 : alphaPart 256 24 = 7290159563890714623563117 := by decide +kernel
theorem alpha_part_256_25 : alphaPart 256 25 = 7153074070113294618677540 := by decide +kernel
theorem alpha_part_256_26 : alphaPart 256 26 = 8645078988338042040499194 := by decide +kernel

theorem alpha_row_256 : alphaRow 256 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_256_0, alpha_part_256_1, alpha_part_256_2, alpha_part_256_3, alpha_part_256_4, alpha_part_256_5, alpha_part_256_6, alpha_part_256_7, alpha_part_256_8, alpha_part_256_9, alpha_part_256_10, alpha_part_256_11, alpha_part_256_12, alpha_part_256_13, alpha_part_256_14, alpha_part_256_15, alpha_part_256_16, alpha_part_256_17, alpha_part_256_18, alpha_part_256_19, alpha_part_256_20, alpha_part_256_21, alpha_part_256_22, alpha_part_256_23, alpha_part_256_24, alpha_part_256_25, alpha_part_256_26]
  decide +kernel

theorem alpha_part_257_0 : alphaPart 257 0 = 6040958910088148727191660 := by decide +kernel
theorem alpha_part_257_1 : alphaPart 257 1 = 8517262757732411095491494 := by decide +kernel
theorem alpha_part_257_2 : alphaPart 257 2 = 8527205197892253350678469 := by decide +kernel
theorem alpha_part_257_3 : alphaPart 257 3 = 9202593977170928951993455 := by decide +kernel
theorem alpha_part_257_4 : alphaPart 257 4 = 8293582495180032023643142 := by decide +kernel
theorem alpha_part_257_5 : alphaPart 257 5 = 7703936718761869311584870 := by decide +kernel
theorem alpha_part_257_6 : alphaPart 257 6 = 8495552380829656524613765 := by decide +kernel
theorem alpha_part_257_7 : alphaPart 257 7 = 6575505196658496476209739 := by decide +kernel
theorem alpha_part_257_8 : alphaPart 257 8 = 6510094677992677396328559 := by decide +kernel
theorem alpha_part_257_9 : alphaPart 257 9 = 9494193603904562545841510 := by decide +kernel
theorem alpha_part_257_10 : alphaPart 257 10 = 8153761769731964277620026 := by decide +kernel
theorem alpha_part_257_11 : alphaPart 257 11 = 8283528511504058411794784 := by decide +kernel
theorem alpha_part_257_12 : alphaPart 257 12 = 7438229324671902976654840 := by decide +kernel
theorem alpha_part_257_13 : alphaPart 257 13 = 7830907411640764091233581 := by decide +kernel
theorem alpha_part_257_14 : alphaPart 257 14 = 3848627147187575882875949 := by decide +kernel
theorem alpha_part_257_15 : alphaPart 257 15 = 8772994163681280773889322 := by decide +kernel
theorem alpha_part_257_16 : alphaPart 257 16 = 7714760951930636953847371 := by decide +kernel
theorem alpha_part_257_17 : alphaPart 257 17 = 6626534685372904561109123 := by decide +kernel
theorem alpha_part_257_18 : alphaPart 257 18 = 8792303104690194432244995 := by decide +kernel
theorem alpha_part_257_19 : alphaPart 257 19 = 9518945437385782176981829 := by decide +kernel
theorem alpha_part_257_20 : alphaPart 257 20 = 8899754851382190920200525 := by decide +kernel
theorem alpha_part_257_21 : alphaPart 257 21 = 9250589508451208969430242 := by decide +kernel
theorem alpha_part_257_22 : alphaPart 257 22 = 8206668821158474210458359 := by decide +kernel
theorem alpha_part_257_23 : alphaPart 257 23 = 8415778343153395172714537 := by decide +kernel
theorem alpha_part_257_24 : alphaPart 257 24 = 8297323158024910088773793 := by decide +kernel
theorem alpha_part_257_25 : alphaPart 257 25 = 8286049933689073031899661 := by decide +kernel
theorem alpha_part_257_26 : alphaPart 257 26 = 8242296371539445516494402 := by decide +kernel

theorem alpha_row_257 : alphaRow 257 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_257_0, alpha_part_257_1, alpha_part_257_2, alpha_part_257_3, alpha_part_257_4, alpha_part_257_5, alpha_part_257_6, alpha_part_257_7, alpha_part_257_8, alpha_part_257_9, alpha_part_257_10, alpha_part_257_11, alpha_part_257_12, alpha_part_257_13, alpha_part_257_14, alpha_part_257_15, alpha_part_257_16, alpha_part_257_17, alpha_part_257_18, alpha_part_257_19, alpha_part_257_20, alpha_part_257_21, alpha_part_257_22, alpha_part_257_23, alpha_part_257_24, alpha_part_257_25, alpha_part_257_26]
  decide +kernel

theorem alpha_part_258_0 : alphaPart 258 0 = 8465464497979121221876861 := by decide +kernel
theorem alpha_part_258_1 : alphaPart 258 1 = 9733708329344045924528251 := by decide +kernel
theorem alpha_part_258_2 : alphaPart 258 2 = 9432497121432318924674280 := by decide +kernel
theorem alpha_part_258_3 : alphaPart 258 3 = 10545849572161076769805923 := by decide +kernel
theorem alpha_part_258_4 : alphaPart 258 4 = 8932404750954611986130716 := by decide +kernel
theorem alpha_part_258_5 : alphaPart 258 5 = 7641987934689761895412913 := by decide +kernel
theorem alpha_part_258_6 : alphaPart 258 6 = 9781336666297556678567946 := by decide +kernel
theorem alpha_part_258_7 : alphaPart 258 7 = 9454954874670377839363221 := by decide +kernel
theorem alpha_part_258_8 : alphaPart 258 8 = 8056080680952998413540336 := by decide +kernel
theorem alpha_part_258_9 : alphaPart 258 9 = 6890390189772650215389461 := by decide +kernel
theorem alpha_part_258_10 : alphaPart 258 10 = 8256013214244339881516049 := by decide +kernel
theorem alpha_part_258_11 : alphaPart 258 11 = 6295608200127930419340712 := by decide +kernel
theorem alpha_part_258_12 : alphaPart 258 12 = 6881929138663981612679626 := by decide +kernel
theorem alpha_part_258_13 : alphaPart 258 13 = 8590890645495851672102280 := by decide +kernel
theorem alpha_part_258_14 : alphaPart 258 14 = 6563512077255053783931846 := by decide +kernel
theorem alpha_part_258_15 : alphaPart 258 15 = 8558346489522149692319804 := by decide +kernel
theorem alpha_part_258_16 : alphaPart 258 16 = 9714168338867037403070546 := by decide +kernel
theorem alpha_part_258_17 : alphaPart 258 17 = 7993386093610862741818092 := by decide +kernel
theorem alpha_part_258_18 : alphaPart 258 18 = 7336141595186108849075895 := by decide +kernel
theorem alpha_part_258_19 : alphaPart 258 19 = 7893961465110378377434455 := by decide +kernel
theorem alpha_part_258_20 : alphaPart 258 20 = 7560569567040515382997414 := by decide +kernel
theorem alpha_part_258_21 : alphaPart 258 21 = 6159465253970937414787706 := by decide +kernel
theorem alpha_part_258_22 : alphaPart 258 22 = 7404032539490566168094598 := by decide +kernel
theorem alpha_part_258_23 : alphaPart 258 23 = 8045470461119722435071546 := by decide +kernel
theorem alpha_part_258_24 : alphaPart 258 24 = 8453401380255170799851336 := by decide +kernel
theorem alpha_part_258_25 : alphaPart 258 25 = 8511800839709788659213543 := by decide +kernel
theorem alpha_part_258_26 : alphaPart 258 26 = 12599325339112562212872607 := by decide +kernel

theorem alpha_row_258 : alphaRow 258 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_258_0, alpha_part_258_1, alpha_part_258_2, alpha_part_258_3, alpha_part_258_4, alpha_part_258_5, alpha_part_258_6, alpha_part_258_7, alpha_part_258_8, alpha_part_258_9, alpha_part_258_10, alpha_part_258_11, alpha_part_258_12, alpha_part_258_13, alpha_part_258_14, alpha_part_258_15, alpha_part_258_16, alpha_part_258_17, alpha_part_258_18, alpha_part_258_19, alpha_part_258_20, alpha_part_258_21, alpha_part_258_22, alpha_part_258_23, alpha_part_258_24, alpha_part_258_25, alpha_part_258_26]
  decide +kernel

theorem alpha_part_259_0 : alphaPart 259 0 = 6197128199310222390042140 := by decide +kernel
theorem alpha_part_259_1 : alphaPart 259 1 = 6550692201341594412493076 := by decide +kernel
theorem alpha_part_259_2 : alphaPart 259 2 = 8337275091892908238028033 := by decide +kernel
theorem alpha_part_259_3 : alphaPart 259 3 = 8824849396862412680435303 := by decide +kernel
theorem alpha_part_259_4 : alphaPart 259 4 = 7056154768656406438883341 := by decide +kernel
theorem alpha_part_259_5 : alphaPart 259 5 = 7171885248478273159616858 := by decide +kernel
theorem alpha_part_259_6 : alphaPart 259 6 = 6325502444011197602941797 := by decide +kernel
theorem alpha_part_259_7 : alphaPart 259 7 = 5331824033823719808690500 := by decide +kernel
theorem alpha_part_259_8 : alphaPart 259 8 = 7664464892769592883573819 := by decide +kernel
theorem alpha_part_259_9 : alphaPart 259 9 = 6241777287615265824799494 := by decide +kernel
theorem alpha_part_259_10 : alphaPart 259 10 = 5656584188937791850394343 := by decide +kernel
theorem alpha_part_259_11 : alphaPart 259 11 = 6270957759807009095736200 := by decide +kernel
theorem alpha_part_259_12 : alphaPart 259 12 = 7762996267399480854322625 := by decide +kernel
theorem alpha_part_259_13 : alphaPart 259 13 = 8291216929113217104188288 := by decide +kernel
theorem alpha_part_259_14 : alphaPart 259 14 = 7729474464250315811752202 := by decide +kernel
theorem alpha_part_259_15 : alphaPart 259 15 = 7180571950468595530746113 := by decide +kernel
theorem alpha_part_259_16 : alphaPart 259 16 = 9917760273594015749945266 := by decide +kernel
theorem alpha_part_259_17 : alphaPart 259 17 = 7828676049446301038887033 := by decide +kernel
theorem alpha_part_259_18 : alphaPart 259 18 = 6972653250176099314539712 := by decide +kernel
theorem alpha_part_259_19 : alphaPart 259 19 = 6689092558541492413203492 := by decide +kernel
theorem alpha_part_259_20 : alphaPart 259 20 = 7419387793296527234759372 := by decide +kernel
theorem alpha_part_259_21 : alphaPart 259 21 = 8004445703620692147903301 := by decide +kernel
theorem alpha_part_259_22 : alphaPart 259 22 = 7261260651227804255545934 := by decide +kernel
theorem alpha_part_259_23 : alphaPart 259 23 = 7656400587764821804631973 := by decide +kernel
theorem alpha_part_259_24 : alphaPart 259 24 = 7872644973522301597479778 := by decide +kernel
theorem alpha_part_259_25 : alphaPart 259 25 = 6263486023502366554356530 := by decide +kernel
theorem alpha_part_259_26 : alphaPart 259 26 = 7248238130190255572374903 := by decide +kernel

theorem alpha_row_259 : alphaRow 259 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_259_0, alpha_part_259_1, alpha_part_259_2, alpha_part_259_3, alpha_part_259_4, alpha_part_259_5, alpha_part_259_6, alpha_part_259_7, alpha_part_259_8, alpha_part_259_9, alpha_part_259_10, alpha_part_259_11, alpha_part_259_12, alpha_part_259_13, alpha_part_259_14, alpha_part_259_15, alpha_part_259_16, alpha_part_259_17, alpha_part_259_18, alpha_part_259_19, alpha_part_259_20, alpha_part_259_21, alpha_part_259_22, alpha_part_259_23, alpha_part_259_24, alpha_part_259_25, alpha_part_259_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
