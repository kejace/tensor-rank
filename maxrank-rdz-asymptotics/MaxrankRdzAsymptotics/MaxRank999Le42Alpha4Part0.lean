module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_64_0 : alphaPart 64 0 = 9309810668221880717889354 := by decide +kernel
theorem alpha_part_64_1 : alphaPart 64 1 = 6583419343952437263856498 := by decide +kernel
theorem alpha_part_64_2 : alphaPart 64 2 = 7064971596727686929137923 := by decide +kernel
theorem alpha_part_64_3 : alphaPart 64 3 = 7434355663057963230798132 := by decide +kernel
theorem alpha_part_64_4 : alphaPart 64 4 = 7715235150426274432784943 := by decide +kernel
theorem alpha_part_64_5 : alphaPart 64 5 = 9209175130887009295923217 := by decide +kernel
theorem alpha_part_64_6 : alphaPart 64 6 = 7785516395113310298986672 := by decide +kernel
theorem alpha_part_64_7 : alphaPart 64 7 = 6660897975975208278691009 := by decide +kernel
theorem alpha_part_64_8 : alphaPart 64 8 = 6417029716028591395296749 := by decide +kernel
theorem alpha_part_64_9 : alphaPart 64 9 = 8565100321979488537730192 := by decide +kernel
theorem alpha_part_64_10 : alphaPart 64 10 = 7585118635621854908751792 := by decide +kernel
theorem alpha_part_64_11 : alphaPart 64 11 = 8228863781822673345123381 := by decide +kernel
theorem alpha_part_64_12 : alphaPart 64 12 = 7689923506194157002044973 := by decide +kernel
theorem alpha_part_64_13 : alphaPart 64 13 = 8363529484022144788479985 := by decide +kernel
theorem alpha_part_64_14 : alphaPart 64 14 = 7111323167047823571903073 := by decide +kernel
theorem alpha_part_64_15 : alphaPart 64 15 = 7726379819054335799818225 := by decide +kernel
theorem alpha_part_64_16 : alphaPart 64 16 = 7712831454351451680564239 := by decide +kernel
theorem alpha_part_64_17 : alphaPart 64 17 = 8998894765988193386980931 := by decide +kernel
theorem alpha_part_64_18 : alphaPart 64 18 = 8222233308107048404288432 := by decide +kernel
theorem alpha_part_64_19 : alphaPart 64 19 = 8411729644972387389276755 := by decide +kernel
theorem alpha_part_64_20 : alphaPart 64 20 = 8977065644976899827356944 := by decide +kernel
theorem alpha_part_64_21 : alphaPart 64 21 = 8040165003455358844770105 := by decide +kernel
theorem alpha_part_64_22 : alphaPart 64 22 = 6644062061351773590691250 := by decide +kernel
theorem alpha_part_64_23 : alphaPart 64 23 = 7743027612417438531189332 := by decide +kernel
theorem alpha_part_64_24 : alphaPart 64 24 = 7639586276597177817093228 := by decide +kernel
theorem alpha_part_64_25 : alphaPart 64 25 = 9024751269224030545993698 := by decide +kernel
theorem alpha_part_64_26 : alphaPart 64 26 = 6584505221530061786009372 := by decide +kernel

theorem alpha_row_64 : alphaRow 64 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_64_0, alpha_part_64_1, alpha_part_64_2, alpha_part_64_3, alpha_part_64_4, alpha_part_64_5, alpha_part_64_6, alpha_part_64_7, alpha_part_64_8, alpha_part_64_9, alpha_part_64_10, alpha_part_64_11, alpha_part_64_12, alpha_part_64_13, alpha_part_64_14, alpha_part_64_15, alpha_part_64_16, alpha_part_64_17, alpha_part_64_18, alpha_part_64_19, alpha_part_64_20, alpha_part_64_21, alpha_part_64_22, alpha_part_64_23, alpha_part_64_24, alpha_part_64_25, alpha_part_64_26]
  decide +kernel

theorem alpha_part_65_0 : alphaPart 65 0 = 6529741562280016098078475 := by decide +kernel
theorem alpha_part_65_1 : alphaPart 65 1 = 6520552800749521043517595 := by decide +kernel
theorem alpha_part_65_2 : alphaPart 65 2 = 8149587153070813801931829 := by decide +kernel
theorem alpha_part_65_3 : alphaPart 65 3 = 8462060889522065007338220 := by decide +kernel
theorem alpha_part_65_4 : alphaPart 65 4 = 6665019294869970046330879 := by decide +kernel
theorem alpha_part_65_5 : alphaPart 65 5 = 7677362632112828850839589 := by decide +kernel
theorem alpha_part_65_6 : alphaPart 65 6 = 8300228423120901589373942 := by decide +kernel
theorem alpha_part_65_7 : alphaPart 65 7 = 8206598476047650589214568 := by decide +kernel
theorem alpha_part_65_8 : alphaPart 65 8 = 8223370358887559514740428 := by decide +kernel
theorem alpha_part_65_9 : alphaPart 65 9 = 7108258690724442987723530 := by decide +kernel
theorem alpha_part_65_10 : alphaPart 65 10 = 6324964304182473723984355 := by decide +kernel
theorem alpha_part_65_11 : alphaPart 65 11 = 6582386949086881527302111 := by decide +kernel
theorem alpha_part_65_12 : alphaPart 65 12 = 7930158548271452810740754 := by decide +kernel
theorem alpha_part_65_13 : alphaPart 65 13 = 9169389115678203156216716 := by decide +kernel
theorem alpha_part_65_14 : alphaPart 65 14 = 7473142206118582120199350 := by decide +kernel
theorem alpha_part_65_15 : alphaPart 65 15 = 9458851456911261111392428 := by decide +kernel
theorem alpha_part_65_16 : alphaPart 65 16 = 6027000587935701947531549 := by decide +kernel
theorem alpha_part_65_17 : alphaPart 65 17 = 9023348091145084572947978 := by decide +kernel
theorem alpha_part_65_18 : alphaPart 65 18 = 6597267463637949443110541 := by decide +kernel
theorem alpha_part_65_19 : alphaPart 65 19 = 6399329934521673447942068 := by decide +kernel
theorem alpha_part_65_20 : alphaPart 65 20 = 6517631544116845409396112 := by decide +kernel
theorem alpha_part_65_21 : alphaPart 65 21 = 6880843425074405752696610 := by decide +kernel
theorem alpha_part_65_22 : alphaPart 65 22 = 7033909521160024753407085 := by decide +kernel
theorem alpha_part_65_23 : alphaPart 65 23 = 7479987305993720060354480 := by decide +kernel
theorem alpha_part_65_24 : alphaPart 65 24 = 8535269276139248559409245 := by decide +kernel
theorem alpha_part_65_25 : alphaPart 65 25 = 7186913033898745639782790 := by decide +kernel
theorem alpha_part_65_26 : alphaPart 65 26 = 9178811122248036978317976 := by decide +kernel

theorem alpha_row_65 : alphaRow 65 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_65_0, alpha_part_65_1, alpha_part_65_2, alpha_part_65_3, alpha_part_65_4, alpha_part_65_5, alpha_part_65_6, alpha_part_65_7, alpha_part_65_8, alpha_part_65_9, alpha_part_65_10, alpha_part_65_11, alpha_part_65_12, alpha_part_65_13, alpha_part_65_14, alpha_part_65_15, alpha_part_65_16, alpha_part_65_17, alpha_part_65_18, alpha_part_65_19, alpha_part_65_20, alpha_part_65_21, alpha_part_65_22, alpha_part_65_23, alpha_part_65_24, alpha_part_65_25, alpha_part_65_26]
  decide +kernel

theorem alpha_part_66_0 : alphaPart 66 0 = 7150227414271542446822988 := by decide +kernel
theorem alpha_part_66_1 : alphaPart 66 1 = 7502893032137191837769528 := by decide +kernel
theorem alpha_part_66_2 : alphaPart 66 2 = 9022141121554968791131907 := by decide +kernel
theorem alpha_part_66_3 : alphaPart 66 3 = 7308568101462514940807706 := by decide +kernel
theorem alpha_part_66_4 : alphaPart 66 4 = 8226846816068705219594162 := by decide +kernel
theorem alpha_part_66_5 : alphaPart 66 5 = 6626912282156365243385600 := by decide +kernel
theorem alpha_part_66_6 : alphaPart 66 6 = 6124887450816925370905000 := by decide +kernel
theorem alpha_part_66_7 : alphaPart 66 7 = 7040550187444941241132876 := by decide +kernel
theorem alpha_part_66_8 : alphaPart 66 8 = 8164376528966416960174268 := by decide +kernel
theorem alpha_part_66_9 : alphaPart 66 9 = 5961377476884635713237414 := by decide +kernel
theorem alpha_part_66_10 : alphaPart 66 10 = 7243372705099255776533876 := by decide +kernel
theorem alpha_part_66_11 : alphaPart 66 11 = 7671563632922349880172253 := by decide +kernel
theorem alpha_part_66_12 : alphaPart 66 12 = 5969657246618312600767207 := by decide +kernel
theorem alpha_part_66_13 : alphaPart 66 13 = 7285935253111366131672307 := by decide +kernel
theorem alpha_part_66_14 : alphaPart 66 14 = 6653264821324246907734203 := by decide +kernel
theorem alpha_part_66_15 : alphaPart 66 15 = 5796107038072444278571532 := by decide +kernel
theorem alpha_part_66_16 : alphaPart 66 16 = 7493504022086893014772689 := by decide +kernel
theorem alpha_part_66_17 : alphaPart 66 17 = 8324493687104678431612462 := by decide +kernel
theorem alpha_part_66_18 : alphaPart 66 18 = 6925740382448318430329526 := by decide +kernel
theorem alpha_part_66_19 : alphaPart 66 19 = 5590685984793886673544284 := by decide +kernel
theorem alpha_part_66_20 : alphaPart 66 20 = 6767113276321914762706023 := by decide +kernel
theorem alpha_part_66_21 : alphaPart 66 21 = 7643640783797660381725703 := by decide +kernel
theorem alpha_part_66_22 : alphaPart 66 22 = 6990942148389873875794985 := by decide +kernel
theorem alpha_part_66_23 : alphaPart 66 23 = 6470303464403443509000817 := by decide +kernel
theorem alpha_part_66_24 : alphaPart 66 24 = 4822219047186467967084751 := by decide +kernel
theorem alpha_part_66_25 : alphaPart 66 25 = 7257200239840038157563946 := by decide +kernel
theorem alpha_part_66_26 : alphaPart 66 26 = 9034259138501751672491686 := by decide +kernel

theorem alpha_row_66 : alphaRow 66 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_66_0, alpha_part_66_1, alpha_part_66_2, alpha_part_66_3, alpha_part_66_4, alpha_part_66_5, alpha_part_66_6, alpha_part_66_7, alpha_part_66_8, alpha_part_66_9, alpha_part_66_10, alpha_part_66_11, alpha_part_66_12, alpha_part_66_13, alpha_part_66_14, alpha_part_66_15, alpha_part_66_16, alpha_part_66_17, alpha_part_66_18, alpha_part_66_19, alpha_part_66_20, alpha_part_66_21, alpha_part_66_22, alpha_part_66_23, alpha_part_66_24, alpha_part_66_25, alpha_part_66_26]
  decide +kernel

theorem alpha_part_67_0 : alphaPart 67 0 = 8400624304946946886819864 := by decide +kernel
theorem alpha_part_67_1 : alphaPart 67 1 = 8206472875928279678087108 := by decide +kernel
theorem alpha_part_67_2 : alphaPart 67 2 = 6861002207992796362114764 := by decide +kernel
theorem alpha_part_67_3 : alphaPart 67 3 = 7739089667191768254986007 := by decide +kernel
theorem alpha_part_67_4 : alphaPart 67 4 = 6639048206994981675997357 := by decide +kernel
theorem alpha_part_67_5 : alphaPart 67 5 = 6242155484725104428071867 := by decide +kernel
theorem alpha_part_67_6 : alphaPart 67 6 = 9245310203477973342842171 := by decide +kernel
theorem alpha_part_67_7 : alphaPart 67 7 = 9980000238914937442934861 := by decide +kernel
theorem alpha_part_67_8 : alphaPart 67 8 = 9420139784342897846561924 := by decide +kernel
theorem alpha_part_67_9 : alphaPart 67 9 = 7838543470138803246908699 := by decide +kernel
theorem alpha_part_67_10 : alphaPart 67 10 = 7602153711228846899045944 := by decide +kernel
theorem alpha_part_67_11 : alphaPart 67 11 = 8841246507455086055580864 := by decide +kernel
theorem alpha_part_67_12 : alphaPart 67 12 = 6927758863826406616709687 := by decide +kernel
theorem alpha_part_67_13 : alphaPart 67 13 = 7096427420038640588927113 := by decide +kernel
theorem alpha_part_67_14 : alphaPart 67 14 = 7124947569940187531117453 := by decide +kernel
theorem alpha_part_67_15 : alphaPart 67 15 = 6255857623186310717937597 := by decide +kernel
theorem alpha_part_67_16 : alphaPart 67 16 = 8278254428429701410200850 := by decide +kernel
theorem alpha_part_67_17 : alphaPart 67 17 = 6901071877151499120623048 := by decide +kernel
theorem alpha_part_67_18 : alphaPart 67 18 = 7122323822114823654706343 := by decide +kernel
theorem alpha_part_67_19 : alphaPart 67 19 = 7399975185196029547685063 := by decide +kernel
theorem alpha_part_67_20 : alphaPart 67 20 = 5611682110182539349348621 := by decide +kernel
theorem alpha_part_67_21 : alphaPart 67 21 = 5801630975009914827500021 := by decide +kernel
theorem alpha_part_67_22 : alphaPart 67 22 = 6659265408593413291726557 := by decide +kernel
theorem alpha_part_67_23 : alphaPart 67 23 = 8581760115931604115602800 := by decide +kernel
theorem alpha_part_67_24 : alphaPart 67 24 = 6907657544527287626863971 := by decide +kernel
theorem alpha_part_67_25 : alphaPart 67 25 = 6507599967336476233134693 := by decide +kernel
theorem alpha_part_67_26 : alphaPart 67 26 = 9526031628586600818843151 := by decide +kernel

theorem alpha_row_67 : alphaRow 67 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_67_0, alpha_part_67_1, alpha_part_67_2, alpha_part_67_3, alpha_part_67_4, alpha_part_67_5, alpha_part_67_6, alpha_part_67_7, alpha_part_67_8, alpha_part_67_9, alpha_part_67_10, alpha_part_67_11, alpha_part_67_12, alpha_part_67_13, alpha_part_67_14, alpha_part_67_15, alpha_part_67_16, alpha_part_67_17, alpha_part_67_18, alpha_part_67_19, alpha_part_67_20, alpha_part_67_21, alpha_part_67_22, alpha_part_67_23, alpha_part_67_24, alpha_part_67_25, alpha_part_67_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
