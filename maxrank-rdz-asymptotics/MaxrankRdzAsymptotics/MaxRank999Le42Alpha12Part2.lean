module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_200_0 : alphaPart 200 0 = 7868776468041754272848094 := by decide +kernel
theorem alpha_part_200_1 : alphaPart 200 1 = 8357224491077335021471743 := by decide +kernel
theorem alpha_part_200_2 : alphaPart 200 2 = 7297439361729707194674301 := by decide +kernel
theorem alpha_part_200_3 : alphaPart 200 3 = 5363172295552222065413137 := by decide +kernel
theorem alpha_part_200_4 : alphaPart 200 4 = 8362090943850873953718873 := by decide +kernel
theorem alpha_part_200_5 : alphaPart 200 5 = 7241576225223697351174269 := by decide +kernel
theorem alpha_part_200_6 : alphaPart 200 6 = 10014012821932329229396489 := by decide +kernel
theorem alpha_part_200_7 : alphaPart 200 7 = 7803468323962885712031852 := by decide +kernel
theorem alpha_part_200_8 : alphaPart 200 8 = 9100043480774044417767939 := by decide +kernel
theorem alpha_part_200_9 : alphaPart 200 9 = 7378842633636938076379533 := by decide +kernel
theorem alpha_part_200_10 : alphaPart 200 10 = 9634985961816466494713538 := by decide +kernel
theorem alpha_part_200_11 : alphaPart 200 11 = 8087720358788925349968944 := by decide +kernel
theorem alpha_part_200_12 : alphaPart 200 12 = 5578340416605646848596511 := by decide +kernel
theorem alpha_part_200_13 : alphaPart 200 13 = 7934675230317343465941687 := by decide +kernel
theorem alpha_part_200_14 : alphaPart 200 14 = 6081847768240999986859302 := by decide +kernel
theorem alpha_part_200_15 : alphaPart 200 15 = 6508214737505081116139012 := by decide +kernel
theorem alpha_part_200_16 : alphaPart 200 16 = 7067670644052817207348637 := by decide +kernel
theorem alpha_part_200_17 : alphaPart 200 17 = 8577594242628412913595087 := by decide +kernel
theorem alpha_part_200_18 : alphaPart 200 18 = 5773740806052179205461282 := by decide +kernel
theorem alpha_part_200_19 : alphaPart 200 19 = 7965085519190527884820428 := by decide +kernel
theorem alpha_part_200_20 : alphaPart 200 20 = 8545277339840694007209946 := by decide +kernel
theorem alpha_part_200_21 : alphaPart 200 21 = 7369235117749512628120373 := by decide +kernel
theorem alpha_part_200_22 : alphaPart 200 22 = 6227423044561765714824135 := by decide +kernel
theorem alpha_part_200_23 : alphaPart 200 23 = 6952391292229545069224454 := by decide +kernel
theorem alpha_part_200_24 : alphaPart 200 24 = 8774817093508827912610857 := by decide +kernel
theorem alpha_part_200_25 : alphaPart 200 25 = 6579605229529604207879831 := by decide +kernel
theorem alpha_part_200_26 : alphaPart 200 26 = 7266768865240760171276612 := by decide +kernel

theorem alpha_row_200 : alphaRow 200 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_200_0, alpha_part_200_1, alpha_part_200_2, alpha_part_200_3, alpha_part_200_4, alpha_part_200_5, alpha_part_200_6, alpha_part_200_7, alpha_part_200_8, alpha_part_200_9, alpha_part_200_10, alpha_part_200_11, alpha_part_200_12, alpha_part_200_13, alpha_part_200_14, alpha_part_200_15, alpha_part_200_16, alpha_part_200_17, alpha_part_200_18, alpha_part_200_19, alpha_part_200_20, alpha_part_200_21, alpha_part_200_22, alpha_part_200_23, alpha_part_200_24, alpha_part_200_25, alpha_part_200_26]
  decide +kernel

theorem alpha_part_201_0 : alphaPart 201 0 = 11418965058509035383346884 := by decide +kernel
theorem alpha_part_201_1 : alphaPart 201 1 = 9942410573238964203070539 := by decide +kernel
theorem alpha_part_201_2 : alphaPart 201 2 = 9097054878297167088869970 := by decide +kernel
theorem alpha_part_201_3 : alphaPart 201 3 = 9439803490810607790880574 := by decide +kernel
theorem alpha_part_201_4 : alphaPart 201 4 = 10134595198130677815738760 := by decide +kernel
theorem alpha_part_201_5 : alphaPart 201 5 = 12502275945853481886190746 := by decide +kernel
theorem alpha_part_201_6 : alphaPart 201 6 = 12729007831274705465699130 := by decide +kernel
theorem alpha_part_201_7 : alphaPart 201 7 = 7347705006929900642439283 := by decide +kernel
theorem alpha_part_201_8 : alphaPart 201 8 = 13353742870288666118451458 := by decide +kernel
theorem alpha_part_201_9 : alphaPart 201 9 = 11615191084680701757899592 := by decide +kernel
theorem alpha_part_201_10 : alphaPart 201 10 = 10407590317465388549044842 := by decide +kernel
theorem alpha_part_201_11 : alphaPart 201 11 = 9924615502772833815469800 := by decide +kernel
theorem alpha_part_201_12 : alphaPart 201 12 = 10794276522987421922777761 := by decide +kernel
theorem alpha_part_201_13 : alphaPart 201 13 = 10064790046276256951647963 := by decide +kernel
theorem alpha_part_201_14 : alphaPart 201 14 = 10334733526575536517397271 := by decide +kernel
theorem alpha_part_201_15 : alphaPart 201 15 = 9507895841703790001707789 := by decide +kernel
theorem alpha_part_201_16 : alphaPart 201 16 = 9287867301117840671248033 := by decide +kernel
theorem alpha_part_201_17 : alphaPart 201 17 = 12295033711390708944202868 := by decide +kernel
theorem alpha_part_201_18 : alphaPart 201 18 = 9993886408253741003477269 := by decide +kernel
theorem alpha_part_201_19 : alphaPart 201 19 = 11377082396309836944137477 := by decide +kernel
theorem alpha_part_201_20 : alphaPart 201 20 = 9799633064489652958720281 := by decide +kernel
theorem alpha_part_201_21 : alphaPart 201 21 = 10448706647056652207792925 := by decide +kernel
theorem alpha_part_201_22 : alphaPart 201 22 = 8579538090936590981575675 := by decide +kernel
theorem alpha_part_201_23 : alphaPart 201 23 = 9640090368448692032982658 := by decide +kernel
theorem alpha_part_201_24 : alphaPart 201 24 = 11061939530699284474376547 := by decide +kernel
theorem alpha_part_201_25 : alphaPart 201 25 = 9999314037668046923884522 := by decide +kernel
theorem alpha_part_201_26 : alphaPart 201 26 = 11242328370196463876608984 := by decide +kernel

theorem alpha_row_201 : alphaRow 201 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_201_0, alpha_part_201_1, alpha_part_201_2, alpha_part_201_3, alpha_part_201_4, alpha_part_201_5, alpha_part_201_6, alpha_part_201_7, alpha_part_201_8, alpha_part_201_9, alpha_part_201_10, alpha_part_201_11, alpha_part_201_12, alpha_part_201_13, alpha_part_201_14, alpha_part_201_15, alpha_part_201_16, alpha_part_201_17, alpha_part_201_18, alpha_part_201_19, alpha_part_201_20, alpha_part_201_21, alpha_part_201_22, alpha_part_201_23, alpha_part_201_24, alpha_part_201_25, alpha_part_201_26]
  decide +kernel

theorem alpha_part_202_0 : alphaPart 202 0 = 7803783981230561123897861 := by decide +kernel
theorem alpha_part_202_1 : alphaPart 202 1 = 9218159726518182469119716 := by decide +kernel
theorem alpha_part_202_2 : alphaPart 202 2 = 7343253408412390590819186 := by decide +kernel
theorem alpha_part_202_3 : alphaPart 202 3 = 6152432881594467863712921 := by decide +kernel
theorem alpha_part_202_4 : alphaPart 202 4 = 8701787316790516360245400 := by decide +kernel
theorem alpha_part_202_5 : alphaPart 202 5 = 7868023702953919444516307 := by decide +kernel
theorem alpha_part_202_6 : alphaPart 202 6 = 9105638054634901778886697 := by decide +kernel
theorem alpha_part_202_7 : alphaPart 202 7 = 7092491248945756337630381 := by decide +kernel
theorem alpha_part_202_8 : alphaPart 202 8 = 8688651534585244636477738 := by decide +kernel
theorem alpha_part_202_9 : alphaPart 202 9 = 8710694677088476272619227 := by decide +kernel
theorem alpha_part_202_10 : alphaPart 202 10 = 8721743875068993651985330 := by decide +kernel
theorem alpha_part_202_11 : alphaPart 202 11 = 8707530983638167806980374 := by decide +kernel
theorem alpha_part_202_12 : alphaPart 202 12 = 6970248513068076538097486 := by decide +kernel
theorem alpha_part_202_13 : alphaPart 202 13 = 7129041125286305440792153 := by decide +kernel
theorem alpha_part_202_14 : alphaPart 202 14 = 7531412571394971366683347 := by decide +kernel
theorem alpha_part_202_15 : alphaPart 202 15 = 7601872322692260957419489 := by decide +kernel
theorem alpha_part_202_16 : alphaPart 202 16 = 8699234170161156570036223 := by decide +kernel
theorem alpha_part_202_17 : alphaPart 202 17 = 7766578726895701728885189 := by decide +kernel
theorem alpha_part_202_18 : alphaPart 202 18 = 6279437796043486289503850 := by decide +kernel
theorem alpha_part_202_19 : alphaPart 202 19 = 6772256732345178350263102 := by decide +kernel
theorem alpha_part_202_20 : alphaPart 202 20 = 6474971674057933443954220 := by decide +kernel
theorem alpha_part_202_21 : alphaPart 202 21 = 7761731671252406467126379 := by decide +kernel
theorem alpha_part_202_22 : alphaPart 202 22 = 7656831046340493809735124 := by decide +kernel
theorem alpha_part_202_23 : alphaPart 202 23 = 9706351443180759141035853 := by decide +kernel
theorem alpha_part_202_24 : alphaPart 202 24 = 7191501330827866856004617 := by decide +kernel
theorem alpha_part_202_25 : alphaPart 202 25 = 8079544818958335760604033 := by decide +kernel
theorem alpha_part_202_26 : alphaPart 202 26 = 5862050377320857583627267 := by decide +kernel

theorem alpha_row_202 : alphaRow 202 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_202_0, alpha_part_202_1, alpha_part_202_2, alpha_part_202_3, alpha_part_202_4, alpha_part_202_5, alpha_part_202_6, alpha_part_202_7, alpha_part_202_8, alpha_part_202_9, alpha_part_202_10, alpha_part_202_11, alpha_part_202_12, alpha_part_202_13, alpha_part_202_14, alpha_part_202_15, alpha_part_202_16, alpha_part_202_17, alpha_part_202_18, alpha_part_202_19, alpha_part_202_20, alpha_part_202_21, alpha_part_202_22, alpha_part_202_23, alpha_part_202_24, alpha_part_202_25, alpha_part_202_26]
  decide +kernel

theorem alpha_part_203_0 : alphaPart 203 0 = 8654015548457083042468894 := by decide +kernel
theorem alpha_part_203_1 : alphaPart 203 1 = 7522277961069643427922052 := by decide +kernel
theorem alpha_part_203_2 : alphaPart 203 2 = 8397739153764754582339168 := by decide +kernel
theorem alpha_part_203_3 : alphaPart 203 3 = 10558465228390318592541097 := by decide +kernel
theorem alpha_part_203_4 : alphaPart 203 4 = 9388354551146187441491877 := by decide +kernel
theorem alpha_part_203_5 : alphaPart 203 5 = 7872663309579185727880238 := by decide +kernel
theorem alpha_part_203_6 : alphaPart 203 6 = 8755435481996430059226055 := by decide +kernel
theorem alpha_part_203_7 : alphaPart 203 7 = 8664919909819049130763171 := by decide +kernel
theorem alpha_part_203_8 : alphaPart 203 8 = 9837787966567292184414421 := by decide +kernel
theorem alpha_part_203_9 : alphaPart 203 9 = 7353776461699055372397994 := by decide +kernel
theorem alpha_part_203_10 : alphaPart 203 10 = 6334085430499225859972031 := by decide +kernel
theorem alpha_part_203_11 : alphaPart 203 11 = 7809915517968829311764979 := by decide +kernel
theorem alpha_part_203_12 : alphaPart 203 12 = 6566258049643955873932407 := by decide +kernel
theorem alpha_part_203_13 : alphaPart 203 13 = 9930725534569944117551929 := by decide +kernel
theorem alpha_part_203_14 : alphaPart 203 14 = 8722072636013695025207868 := by decide +kernel
theorem alpha_part_203_15 : alphaPart 203 15 = 9261224861976688829117875 := by decide +kernel
theorem alpha_part_203_16 : alphaPart 203 16 = 12270309694467449313089951 := by decide +kernel
theorem alpha_part_203_17 : alphaPart 203 17 = 8189633798698232903608492 := by decide +kernel
theorem alpha_part_203_18 : alphaPart 203 18 = 8935596874766529320269514 := by decide +kernel
theorem alpha_part_203_19 : alphaPart 203 19 = 8988244159376323333376562 := by decide +kernel
theorem alpha_part_203_20 : alphaPart 203 20 = 9677555037796539883228915 := by decide +kernel
theorem alpha_part_203_21 : alphaPart 203 21 = 8874888232396562113475605 := by decide +kernel
theorem alpha_part_203_22 : alphaPart 203 22 = 10882483121711899320933431 := by decide +kernel
theorem alpha_part_203_23 : alphaPart 203 23 = 9025645023225352739551881 := by decide +kernel
theorem alpha_part_203_24 : alphaPart 203 24 = 7009301388807112977233715 := by decide +kernel
theorem alpha_part_203_25 : alphaPart 203 25 = 7439284196504543714181334 := by decide +kernel
theorem alpha_part_203_26 : alphaPart 203 26 = 8533519045050295172344124 := by decide +kernel

theorem alpha_row_203 : alphaRow 203 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_203_0, alpha_part_203_1, alpha_part_203_2, alpha_part_203_3, alpha_part_203_4, alpha_part_203_5, alpha_part_203_6, alpha_part_203_7, alpha_part_203_8, alpha_part_203_9, alpha_part_203_10, alpha_part_203_11, alpha_part_203_12, alpha_part_203_13, alpha_part_203_14, alpha_part_203_15, alpha_part_203_16, alpha_part_203_17, alpha_part_203_18, alpha_part_203_19, alpha_part_203_20, alpha_part_203_21, alpha_part_203_22, alpha_part_203_23, alpha_part_203_24, alpha_part_203_25, alpha_part_203_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
