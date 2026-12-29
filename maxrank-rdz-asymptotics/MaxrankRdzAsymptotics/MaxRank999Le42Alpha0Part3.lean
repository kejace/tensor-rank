module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_12_0 : alphaPart 12 0 = 6022930609586223803041884 := by decide +kernel
theorem alpha_part_12_1 : alphaPart 12 1 = 6737423914419186914519061 := by decide +kernel
theorem alpha_part_12_2 : alphaPart 12 2 = 8257308688202592375198050 := by decide +kernel
theorem alpha_part_12_3 : alphaPart 12 3 = 7279451905892668745112527 := by decide +kernel
theorem alpha_part_12_4 : alphaPart 12 4 = 7231230135738717853985106 := by decide +kernel
theorem alpha_part_12_5 : alphaPart 12 5 = 8063826587783278227687973 := by decide +kernel
theorem alpha_part_12_6 : alphaPart 12 6 = 7849510658982492797615432 := by decide +kernel
theorem alpha_part_12_7 : alphaPart 12 7 = 6791728118198908712225542 := by decide +kernel
theorem alpha_part_12_8 : alphaPart 12 8 = 5602054017733155923879639 := by decide +kernel
theorem alpha_part_12_9 : alphaPart 12 9 = 5745334470282177542995697 := by decide +kernel
theorem alpha_part_12_10 : alphaPart 12 10 = 7740785390922053617536100 := by decide +kernel
theorem alpha_part_12_11 : alphaPart 12 11 = 5709250634737508887601839 := by decide +kernel
theorem alpha_part_12_12 : alphaPart 12 12 = 7377426008680965776396489 := by decide +kernel
theorem alpha_part_12_13 : alphaPart 12 13 = 7390194307298600708484083 := by decide +kernel
theorem alpha_part_12_14 : alphaPart 12 14 = 7037081947926421587286394 := by decide +kernel
theorem alpha_part_12_15 : alphaPart 12 15 = 8380762371425123085750760 := by decide +kernel
theorem alpha_part_12_16 : alphaPart 12 16 = 10018419182093661536389803 := by decide +kernel
theorem alpha_part_12_17 : alphaPart 12 17 = 6860309511143805057658455 := by decide +kernel
theorem alpha_part_12_18 : alphaPart 12 18 = 7525903698364376234409561 := by decide +kernel
theorem alpha_part_12_19 : alphaPart 12 19 = 6173058686033593297567536 := by decide +kernel
theorem alpha_part_12_20 : alphaPart 12 20 = 8025762681161375705697534 := by decide +kernel
theorem alpha_part_12_21 : alphaPart 12 21 = 5702332000733712641257641 := by decide +kernel
theorem alpha_part_12_22 : alphaPart 12 22 = 7592350173629348812495425 := by decide +kernel
theorem alpha_part_12_23 : alphaPart 12 23 = 7589866392400958702536060 := by decide +kernel
theorem alpha_part_12_24 : alphaPart 12 24 = 6128547183474893960857252 := by decide +kernel
theorem alpha_part_12_25 : alphaPart 12 25 = 5937370353968818491624491 := by decide +kernel
theorem alpha_part_12_26 : alphaPart 12 26 = 8231575093258173471216260 := by decide +kernel

theorem alpha_row_12 : alphaRow 12 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_12_0, alpha_part_12_1, alpha_part_12_2, alpha_part_12_3, alpha_part_12_4, alpha_part_12_5, alpha_part_12_6, alpha_part_12_7, alpha_part_12_8, alpha_part_12_9, alpha_part_12_10, alpha_part_12_11, alpha_part_12_12, alpha_part_12_13, alpha_part_12_14, alpha_part_12_15, alpha_part_12_16, alpha_part_12_17, alpha_part_12_18, alpha_part_12_19, alpha_part_12_20, alpha_part_12_21, alpha_part_12_22, alpha_part_12_23, alpha_part_12_24, alpha_part_12_25, alpha_part_12_26]
  decide +kernel

theorem alpha_part_13_0 : alphaPart 13 0 = 9324234748612343235231184 := by decide +kernel
theorem alpha_part_13_1 : alphaPart 13 1 = 7870829154856578805106674 := by decide +kernel
theorem alpha_part_13_2 : alphaPart 13 2 = 8696527602996903242809485 := by decide +kernel
theorem alpha_part_13_3 : alphaPart 13 3 = 8718755731321106697171216 := by decide +kernel
theorem alpha_part_13_4 : alphaPart 13 4 = 7208147363317640399947237 := by decide +kernel
theorem alpha_part_13_5 : alphaPart 13 5 = 7832741105588277820957941 := by decide +kernel
theorem alpha_part_13_6 : alphaPart 13 6 = 7621626169538404375451742 := by decide +kernel
theorem alpha_part_13_7 : alphaPart 13 7 = 6602844982272948011473485 := by decide +kernel
theorem alpha_part_13_8 : alphaPart 13 8 = 9111224921287090540368918 := by decide +kernel
theorem alpha_part_13_9 : alphaPart 13 9 = 7430011094476742073725061 := by decide +kernel
theorem alpha_part_13_10 : alphaPart 13 10 = 8246313919313808668981122 := by decide +kernel
theorem alpha_part_13_11 : alphaPart 13 11 = 8978691230919088156257323 := by decide +kernel
theorem alpha_part_13_12 : alphaPart 13 12 = 9253463898564609281306640 := by decide +kernel
theorem alpha_part_13_13 : alphaPart 13 13 = 7651432994633998415746352 := by decide +kernel
theorem alpha_part_13_14 : alphaPart 13 14 = 8252798418765556206391626 := by decide +kernel
theorem alpha_part_13_15 : alphaPart 13 15 = 8687536751318423070678893 := by decide +kernel
theorem alpha_part_13_16 : alphaPart 13 16 = 8558654228252452673106014 := by decide +kernel
theorem alpha_part_13_17 : alphaPart 13 17 = 9491730468077010567439406 := by decide +kernel
theorem alpha_part_13_18 : alphaPart 13 18 = 8425583038604256763095976 := by decide +kernel
theorem alpha_part_13_19 : alphaPart 13 19 = 7324853720046707455902655 := by decide +kernel
theorem alpha_part_13_20 : alphaPart 13 20 = 7906027097046427489107191 := by decide +kernel
theorem alpha_part_13_21 : alphaPart 13 21 = 9492107003627778639900222 := by decide +kernel
theorem alpha_part_13_22 : alphaPart 13 22 = 7720092042474641364329657 := by decide +kernel
theorem alpha_part_13_23 : alphaPart 13 23 = 8086693058550938096337099 := by decide +kernel
theorem alpha_part_13_24 : alphaPart 13 24 = 9198476518380774598255665 := by decide +kernel
theorem alpha_part_13_25 : alphaPart 13 25 = 9916521365476317733239865 := by decide +kernel
theorem alpha_part_13_26 : alphaPart 13 26 = 10374283598691487767422368 := by decide +kernel

theorem alpha_row_13 : alphaRow 13 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_13_0, alpha_part_13_1, alpha_part_13_2, alpha_part_13_3, alpha_part_13_4, alpha_part_13_5, alpha_part_13_6, alpha_part_13_7, alpha_part_13_8, alpha_part_13_9, alpha_part_13_10, alpha_part_13_11, alpha_part_13_12, alpha_part_13_13, alpha_part_13_14, alpha_part_13_15, alpha_part_13_16, alpha_part_13_17, alpha_part_13_18, alpha_part_13_19, alpha_part_13_20, alpha_part_13_21, alpha_part_13_22, alpha_part_13_23, alpha_part_13_24, alpha_part_13_25, alpha_part_13_26]
  decide +kernel

theorem alpha_part_14_0 : alphaPart 14 0 = 8900726761738709720011362 := by decide +kernel
theorem alpha_part_14_1 : alphaPart 14 1 = 8641454739562145932261088 := by decide +kernel
theorem alpha_part_14_2 : alphaPart 14 2 = 7223969615842785870039375 := by decide +kernel
theorem alpha_part_14_3 : alphaPart 14 3 = 7951633800127127225937847 := by decide +kernel
theorem alpha_part_14_4 : alphaPart 14 4 = 5665753388598990147577433 := by decide +kernel
theorem alpha_part_14_5 : alphaPart 14 5 = 6039606172750954946019767 := by decide +kernel
theorem alpha_part_14_6 : alphaPart 14 6 = 6769686265889514213003274 := by decide +kernel
theorem alpha_part_14_7 : alphaPart 14 7 = 6389927019824053347264719 := by decide +kernel
theorem alpha_part_14_8 : alphaPart 14 8 = 7824504812462469846470610 := by decide +kernel
theorem alpha_part_14_9 : alphaPart 14 9 = 7713489298270773303442717 := by decide +kernel
theorem alpha_part_14_10 : alphaPart 14 10 = 6572467024579999144867836 := by decide +kernel
theorem alpha_part_14_11 : alphaPart 14 11 = 5987739805247462273711642 := by decide +kernel
theorem alpha_part_14_12 : alphaPart 14 12 = 7263260850472284417560112 := by decide +kernel
theorem alpha_part_14_13 : alphaPart 14 13 = 7469707826197739572230118 := by decide +kernel
theorem alpha_part_14_14 : alphaPart 14 14 = 6307345912705117989613361 := by decide +kernel
theorem alpha_part_14_15 : alphaPart 14 15 = 8433287664787193105939137 := by decide +kernel
theorem alpha_part_14_16 : alphaPart 14 16 = 4507764985945639090317570 := by decide +kernel
theorem alpha_part_14_17 : alphaPart 14 17 = 8162321348976544347978888 := by decide +kernel
theorem alpha_part_14_18 : alphaPart 14 18 = 7070198969634836646640539 := by decide +kernel
theorem alpha_part_14_19 : alphaPart 14 19 = 7397755812692428090068277 := by decide +kernel
theorem alpha_part_14_20 : alphaPart 14 20 = 6062209387535699437461829 := by decide +kernel
theorem alpha_part_14_21 : alphaPart 14 21 = 6551328035147391775946653 := by decide +kernel
theorem alpha_part_14_22 : alphaPart 14 22 = 6958635652302561642883021 := by decide +kernel
theorem alpha_part_14_23 : alphaPart 14 23 = 8028471020995524925522639 := by decide +kernel
theorem alpha_part_14_24 : alphaPart 14 24 = 7514477231992423979060759 := by decide +kernel
theorem alpha_part_14_25 : alphaPart 14 25 = 7395425924234419202272340 := by decide +kernel
theorem alpha_part_14_26 : alphaPart 14 26 = 4412789204237743011798948 := by decide +kernel

theorem alpha_row_14 : alphaRow 14 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_14_0, alpha_part_14_1, alpha_part_14_2, alpha_part_14_3, alpha_part_14_4, alpha_part_14_5, alpha_part_14_6, alpha_part_14_7, alpha_part_14_8, alpha_part_14_9, alpha_part_14_10, alpha_part_14_11, alpha_part_14_12, alpha_part_14_13, alpha_part_14_14, alpha_part_14_15, alpha_part_14_16, alpha_part_14_17, alpha_part_14_18, alpha_part_14_19, alpha_part_14_20, alpha_part_14_21, alpha_part_14_22, alpha_part_14_23, alpha_part_14_24, alpha_part_14_25, alpha_part_14_26]
  decide +kernel

theorem alpha_part_15_0 : alphaPart 15 0 = 7590147751235913941861313 := by decide +kernel
theorem alpha_part_15_1 : alphaPart 15 1 = 7470363927032426574329563 := by decide +kernel
theorem alpha_part_15_2 : alphaPart 15 2 = 6135966962029189077263428 := by decide +kernel
theorem alpha_part_15_3 : alphaPart 15 3 = 7720753166950589537868181 := by decide +kernel
theorem alpha_part_15_4 : alphaPart 15 4 = 7733868524529725151620413 := by decide +kernel
theorem alpha_part_15_5 : alphaPart 15 5 = 7780768005961718699167158 := by decide +kernel
theorem alpha_part_15_6 : alphaPart 15 6 = 6510875564272142081307776 := by decide +kernel
theorem alpha_part_15_7 : alphaPart 15 7 = 7468144109688729429290351 := by decide +kernel
theorem alpha_part_15_8 : alphaPart 15 8 = 7210870306989072726297733 := by decide +kernel
theorem alpha_part_15_9 : alphaPart 15 9 = 8071068277812982690184743 := by decide +kernel
theorem alpha_part_15_10 : alphaPart 15 10 = 6844141386854644750476007 := by decide +kernel
theorem alpha_part_15_11 : alphaPart 15 11 = 8130500117851985546407922 := by decide +kernel
theorem alpha_part_15_12 : alphaPart 15 12 = 7300360791184625549699186 := by decide +kernel
theorem alpha_part_15_13 : alphaPart 15 13 = 7056101629204225611578109 := by decide +kernel
theorem alpha_part_15_14 : alphaPart 15 14 = 3756558555336048525974367 := by decide +kernel
theorem alpha_part_15_15 : alphaPart 15 15 = 7759808183520669206258587 := by decide +kernel
theorem alpha_part_15_16 : alphaPart 15 16 = 5569836480024736441925057 := by decide +kernel
theorem alpha_part_15_17 : alphaPart 15 17 = 8717633133569729895963645 := by decide +kernel
theorem alpha_part_15_18 : alphaPart 15 18 = 8039959638821034487607043 := by decide +kernel
theorem alpha_part_15_19 : alphaPart 15 19 = 6523533383790654211322908 := by decide +kernel
theorem alpha_part_15_20 : alphaPart 15 20 = 6720640032377964003024009 := by decide +kernel
theorem alpha_part_15_21 : alphaPart 15 21 = 6932483604126948097065853 := by decide +kernel
theorem alpha_part_15_22 : alphaPart 15 22 = 7068944570273170099810648 := by decide +kernel
theorem alpha_part_15_23 : alphaPart 15 23 = 7074793239356642539866058 := by decide +kernel
theorem alpha_part_15_24 : alphaPart 15 24 = 6631073073382504886752832 := by decide +kernel
theorem alpha_part_15_25 : alphaPart 15 25 = 6450231766672462133888290 := by decide +kernel
theorem alpha_part_15_26 : alphaPart 15 26 = 6398383937144464758035304 := by decide +kernel

theorem alpha_row_15 : alphaRow 15 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_15_0, alpha_part_15_1, alpha_part_15_2, alpha_part_15_3, alpha_part_15_4, alpha_part_15_5, alpha_part_15_6, alpha_part_15_7, alpha_part_15_8, alpha_part_15_9, alpha_part_15_10, alpha_part_15_11, alpha_part_15_12, alpha_part_15_13, alpha_part_15_14, alpha_part_15_15, alpha_part_15_16, alpha_part_15_17, alpha_part_15_18, alpha_part_15_19, alpha_part_15_20, alpha_part_15_21, alpha_part_15_22, alpha_part_15_23, alpha_part_15_24, alpha_part_15_25, alpha_part_15_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
