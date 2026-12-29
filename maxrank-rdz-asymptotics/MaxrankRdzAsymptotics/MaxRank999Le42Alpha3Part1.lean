module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_52_0 : alphaPart 52 0 = 7282206145256998372211706 := by decide +kernel
theorem alpha_part_52_1 : alphaPart 52 1 = 6107652352817602506701498 := by decide +kernel
theorem alpha_part_52_2 : alphaPart 52 2 = 8237779361072710501818057 := by decide +kernel
theorem alpha_part_52_3 : alphaPart 52 3 = 7466854136902740953773729 := by decide +kernel
theorem alpha_part_52_4 : alphaPart 52 4 = 6846389117055415301361599 := by decide +kernel
theorem alpha_part_52_5 : alphaPart 52 5 = 8885317620912991742544471 := by decide +kernel
theorem alpha_part_52_6 : alphaPart 52 6 = 7549157400882475182438551 := by decide +kernel
theorem alpha_part_52_7 : alphaPart 52 7 = 6046303445662824571013076 := by decide +kernel
theorem alpha_part_52_8 : alphaPart 52 8 = 7675439115787975225441579 := by decide +kernel
theorem alpha_part_52_9 : alphaPart 52 9 = 7722505142806861236878216 := by decide +kernel
theorem alpha_part_52_10 : alphaPart 52 10 = 7983965507242296059271603 := by decide +kernel
theorem alpha_part_52_11 : alphaPart 52 11 = 8056599931663441653023006 := by decide +kernel
theorem alpha_part_52_12 : alphaPart 52 12 = 6628678784746480901558535 := by decide +kernel
theorem alpha_part_52_13 : alphaPart 52 13 = 8354690311581292921967216 := by decide +kernel
theorem alpha_part_52_14 : alphaPart 52 14 = 9141778909153679575658919 := by decide +kernel
theorem alpha_part_52_15 : alphaPart 52 15 = 7033243042516694286900406 := by decide +kernel
theorem alpha_part_52_16 : alphaPart 52 16 = 7808627903087840610899272 := by decide +kernel
theorem alpha_part_52_17 : alphaPart 52 17 = 6838525615375376181519033 := by decide +kernel
theorem alpha_part_52_18 : alphaPart 52 18 = 7334173943442822489294233 := by decide +kernel
theorem alpha_part_52_19 : alphaPart 52 19 = 7974385183682705828053778 := by decide +kernel
theorem alpha_part_52_20 : alphaPart 52 20 = 6548156921054328762528101 := by decide +kernel
theorem alpha_part_52_21 : alphaPart 52 21 = 7782451318423628898797262 := by decide +kernel
theorem alpha_part_52_22 : alphaPart 52 22 = 6645913767765644411370163 := by decide +kernel
theorem alpha_part_52_23 : alphaPart 52 23 = 7718702733481018465933080 := by decide +kernel
theorem alpha_part_52_24 : alphaPart 52 24 = 6181080412747801375909994 := by decide +kernel
theorem alpha_part_52_25 : alphaPart 52 25 = 8653706674528451549280576 := by decide +kernel
theorem alpha_part_52_26 : alphaPart 52 26 = 10719857941351937930508623 := by decide +kernel

theorem alpha_row_52 : alphaRow 52 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_52_0, alpha_part_52_1, alpha_part_52_2, alpha_part_52_3, alpha_part_52_4, alpha_part_52_5, alpha_part_52_6, alpha_part_52_7, alpha_part_52_8, alpha_part_52_9, alpha_part_52_10, alpha_part_52_11, alpha_part_52_12, alpha_part_52_13, alpha_part_52_14, alpha_part_52_15, alpha_part_52_16, alpha_part_52_17, alpha_part_52_18, alpha_part_52_19, alpha_part_52_20, alpha_part_52_21, alpha_part_52_22, alpha_part_52_23, alpha_part_52_24, alpha_part_52_25, alpha_part_52_26]
  decide +kernel

theorem alpha_part_53_0 : alphaPart 53 0 = 6173228041366563814926647 := by decide +kernel
theorem alpha_part_53_1 : alphaPart 53 1 = 5511592903983514198889540 := by decide +kernel
theorem alpha_part_53_2 : alphaPart 53 2 = 7049929292939267234744097 := by decide +kernel
theorem alpha_part_53_3 : alphaPart 53 3 = 6278307375903606225502277 := by decide +kernel
theorem alpha_part_53_4 : alphaPart 53 4 = 5330688232699187072034597 := by decide +kernel
theorem alpha_part_53_5 : alphaPart 53 5 = 7408958741890312273093004 := by decide +kernel
theorem alpha_part_53_6 : alphaPart 53 6 = 5025370211570088624104840 := by decide +kernel
theorem alpha_part_53_7 : alphaPart 53 7 = 7090196501311698229351342 := by decide +kernel
theorem alpha_part_53_8 : alphaPart 53 8 = 6335631769640613788545297 := by decide +kernel
theorem alpha_part_53_9 : alphaPart 53 9 = 7887596600679422221325584 := by decide +kernel
theorem alpha_part_53_10 : alphaPart 53 10 = 5894361685681693897977702 := by decide +kernel
theorem alpha_part_53_11 : alphaPart 53 11 = 7191487412425686599473600 := by decide +kernel
theorem alpha_part_53_12 : alphaPart 53 12 = 6338342279636662789846926 := by decide +kernel
theorem alpha_part_53_13 : alphaPart 53 13 = 5679638940244086740245857 := by decide +kernel
theorem alpha_part_53_14 : alphaPart 53 14 = 7137947412778228895672310 := by decide +kernel
theorem alpha_part_53_15 : alphaPart 53 15 = 5449724458194378635718002 := by decide +kernel
theorem alpha_part_53_16 : alphaPart 53 16 = 7434565393909592349997653 := by decide +kernel
theorem alpha_part_53_17 : alphaPart 53 17 = 6744611205105307771412289 := by decide +kernel
theorem alpha_part_53_18 : alphaPart 53 18 = 8118208063139958788995288 := by decide +kernel
theorem alpha_part_53_19 : alphaPart 53 19 = 6814516065660717081647896 := by decide +kernel
theorem alpha_part_53_20 : alphaPart 53 20 = 6217862112793260252651631 := by decide +kernel
theorem alpha_part_53_21 : alphaPart 53 21 = 6740719084990385352004014 := by decide +kernel
theorem alpha_part_53_22 : alphaPart 53 22 = 6261052555981464780527003 := by decide +kernel
theorem alpha_part_53_23 : alphaPart 53 23 = 6662222343829271801136717 := by decide +kernel
theorem alpha_part_53_24 : alphaPart 53 24 = 6347683566267118764989968 := by decide +kernel
theorem alpha_part_53_25 : alphaPart 53 25 = 5136912177473272315574255 := by decide +kernel
theorem alpha_part_53_26 : alphaPart 53 26 = 6739496245774653547570878 := by decide +kernel

theorem alpha_row_53 : alphaRow 53 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_53_0, alpha_part_53_1, alpha_part_53_2, alpha_part_53_3, alpha_part_53_4, alpha_part_53_5, alpha_part_53_6, alpha_part_53_7, alpha_part_53_8, alpha_part_53_9, alpha_part_53_10, alpha_part_53_11, alpha_part_53_12, alpha_part_53_13, alpha_part_53_14, alpha_part_53_15, alpha_part_53_16, alpha_part_53_17, alpha_part_53_18, alpha_part_53_19, alpha_part_53_20, alpha_part_53_21, alpha_part_53_22, alpha_part_53_23, alpha_part_53_24, alpha_part_53_25, alpha_part_53_26]
  decide +kernel

theorem alpha_part_54_0 : alphaPart 54 0 = 7121918378158096161541657 := by decide +kernel
theorem alpha_part_54_1 : alphaPart 54 1 = 6676157696284031837807091 := by decide +kernel
theorem alpha_part_54_2 : alphaPart 54 2 = 5845189686568255250134028 := by decide +kernel
theorem alpha_part_54_3 : alphaPart 54 3 = 6269800612506093154542479 := by decide +kernel
theorem alpha_part_54_4 : alphaPart 54 4 = 7002303566326367180815549 := by decide +kernel
theorem alpha_part_54_5 : alphaPart 54 5 = 7908416905421293883398233 := by decide +kernel
theorem alpha_part_54_6 : alphaPart 54 6 = 7844881840791830142078746 := by decide +kernel
theorem alpha_part_54_7 : alphaPart 54 7 = 6848345207633407312053894 := by decide +kernel
theorem alpha_part_54_8 : alphaPart 54 8 = 7679147009467475124934583 := by decide +kernel
theorem alpha_part_54_9 : alphaPart 54 9 = 7708306075907429060273754 := by decide +kernel
theorem alpha_part_54_10 : alphaPart 54 10 = 6915495192783026827178390 := by decide +kernel
theorem alpha_part_54_11 : alphaPart 54 11 = 6438972495431716842818684 := by decide +kernel
theorem alpha_part_54_12 : alphaPart 54 12 = 7333950428334241954021299 := by decide +kernel
theorem alpha_part_54_13 : alphaPart 54 13 = 6245388794072797119125719 := by decide +kernel
theorem alpha_part_54_14 : alphaPart 54 14 = 7128620347874040772718527 := by decide +kernel
theorem alpha_part_54_15 : alphaPart 54 15 = 6245237838879888911852141 := by decide +kernel
theorem alpha_part_54_16 : alphaPart 54 16 = 5268495725037769330242634 := by decide +kernel
theorem alpha_part_54_17 : alphaPart 54 17 = 6194388413923990449126100 := by decide +kernel
theorem alpha_part_54_18 : alphaPart 54 18 = 7870414385523600091060355 := by decide +kernel
theorem alpha_part_54_19 : alphaPart 54 19 = 6249526741150598540275804 := by decide +kernel
theorem alpha_part_54_20 : alphaPart 54 20 = 7635705852088681266720264 := by decide +kernel
theorem alpha_part_54_21 : alphaPart 54 21 = 7335593436891994369307904 := by decide +kernel
theorem alpha_part_54_22 : alphaPart 54 22 = 5646684416585834290281315 := by decide +kernel
theorem alpha_part_54_23 : alphaPart 54 23 = 5925677965434154054069234 := by decide +kernel
theorem alpha_part_54_24 : alphaPart 54 24 = 7754870676933874492087175 := by decide +kernel
theorem alpha_part_54_25 : alphaPart 54 25 = 6780914667558268395214772 := by decide +kernel
theorem alpha_part_54_26 : alphaPart 54 26 = 8265933615574397623895216 := by decide +kernel

theorem alpha_row_54 : alphaRow 54 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_54_0, alpha_part_54_1, alpha_part_54_2, alpha_part_54_3, alpha_part_54_4, alpha_part_54_5, alpha_part_54_6, alpha_part_54_7, alpha_part_54_8, alpha_part_54_9, alpha_part_54_10, alpha_part_54_11, alpha_part_54_12, alpha_part_54_13, alpha_part_54_14, alpha_part_54_15, alpha_part_54_16, alpha_part_54_17, alpha_part_54_18, alpha_part_54_19, alpha_part_54_20, alpha_part_54_21, alpha_part_54_22, alpha_part_54_23, alpha_part_54_24, alpha_part_54_25, alpha_part_54_26]
  decide +kernel

theorem alpha_part_55_0 : alphaPart 55 0 = 7500149581557212715743046 := by decide +kernel
theorem alpha_part_55_1 : alphaPart 55 1 = 7867521850269972080505314 := by decide +kernel
theorem alpha_part_55_2 : alphaPart 55 2 = 9160992753635917890999882 := by decide +kernel
theorem alpha_part_55_3 : alphaPart 55 3 = 6617933380590982296447267 := by decide +kernel
theorem alpha_part_55_4 : alphaPart 55 4 = 9067755075323074649453994 := by decide +kernel
theorem alpha_part_55_5 : alphaPart 55 5 = 9606243793953258915996863 := by decide +kernel
theorem alpha_part_55_6 : alphaPart 55 6 = 10814251749269909554657707 := by decide +kernel
theorem alpha_part_55_7 : alphaPart 55 7 = 6466747612151837201230736 := by decide +kernel
theorem alpha_part_55_8 : alphaPart 55 8 = 10993849901247976254709245 := by decide +kernel
theorem alpha_part_55_9 : alphaPart 55 9 = 8588577512479609393498926 := by decide +kernel
theorem alpha_part_55_10 : alphaPart 55 10 = 9805152109624796051400399 := by decide +kernel
theorem alpha_part_55_11 : alphaPart 55 11 = 6220601522453767099255471 := by decide +kernel
theorem alpha_part_55_12 : alphaPart 55 12 = 7134912344492334412384685 := by decide +kernel
theorem alpha_part_55_13 : alphaPart 55 13 = 8258902852175313656552710 := by decide +kernel
theorem alpha_part_55_14 : alphaPart 55 14 = 8623947965946552579122865 := by decide +kernel
theorem alpha_part_55_15 : alphaPart 55 15 = 8118780715887042301917254 := by decide +kernel
theorem alpha_part_55_16 : alphaPart 55 16 = 7697226565765888018685871 := by decide +kernel
theorem alpha_part_55_17 : alphaPart 55 17 = 9307189915904317749211654 := by decide +kernel
theorem alpha_part_55_18 : alphaPart 55 18 = 7587816406303470113027334 := by decide +kernel
theorem alpha_part_55_19 : alphaPart 55 19 = 9911126577455612618407718 := by decide +kernel
theorem alpha_part_55_20 : alphaPart 55 20 = 7624503989774959965214223 := by decide +kernel
theorem alpha_part_55_21 : alphaPart 55 21 = 6587163444749808676204792 := by decide +kernel
theorem alpha_part_55_22 : alphaPart 55 22 = 11212922162316103772730270 := by decide +kernel
theorem alpha_part_55_23 : alphaPart 55 23 = 9473301142552721306663611 := by decide +kernel
theorem alpha_part_55_24 : alphaPart 55 24 = 8958910317099454469507233 := by decide +kernel
theorem alpha_part_55_25 : alphaPart 55 25 = 7872152882202073634512782 := by decide +kernel
theorem alpha_part_55_26 : alphaPart 55 26 = 7656290948314093030550794 := by decide +kernel

theorem alpha_row_55 : alphaRow 55 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_55_0, alpha_part_55_1, alpha_part_55_2, alpha_part_55_3, alpha_part_55_4, alpha_part_55_5, alpha_part_55_6, alpha_part_55_7, alpha_part_55_8, alpha_part_55_9, alpha_part_55_10, alpha_part_55_11, alpha_part_55_12, alpha_part_55_13, alpha_part_55_14, alpha_part_55_15, alpha_part_55_16, alpha_part_55_17, alpha_part_55_18, alpha_part_55_19, alpha_part_55_20, alpha_part_55_21, alpha_part_55_22, alpha_part_55_23, alpha_part_55_24, alpha_part_55_25, alpha_part_55_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
