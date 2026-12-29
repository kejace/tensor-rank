module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_24_0 : alphaPart 24 0 = 8473343557076758012859925 := by decide +kernel
theorem alpha_part_24_1 : alphaPart 24 1 = 8186789275825404153540658 := by decide +kernel
theorem alpha_part_24_2 : alphaPart 24 2 = 7990569413870726918580943 := by decide +kernel
theorem alpha_part_24_3 : alphaPart 24 3 = 7188824348076523571418933 := by decide +kernel
theorem alpha_part_24_4 : alphaPart 24 4 = 7747940929617733185092838 := by decide +kernel
theorem alpha_part_24_5 : alphaPart 24 5 = 5874703404423296683543393 := by decide +kernel
theorem alpha_part_24_6 : alphaPart 24 6 = 6255557176347432032987805 := by decide +kernel
theorem alpha_part_24_7 : alphaPart 24 7 = 7795671095084001873535656 := by decide +kernel
theorem alpha_part_24_8 : alphaPart 24 8 = 7238155898734590803385681 := by decide +kernel
theorem alpha_part_24_9 : alphaPart 24 9 = 7086656167903808272154127 := by decide +kernel
theorem alpha_part_24_10 : alphaPart 24 10 = 6982053308693186646127173 := by decide +kernel
theorem alpha_part_24_11 : alphaPart 24 11 = 6705305721586907541570467 := by decide +kernel
theorem alpha_part_24_12 : alphaPart 24 12 = 7953901475504696981785673 := by decide +kernel
theorem alpha_part_24_13 : alphaPart 24 13 = 6717893621923809743554436 := by decide +kernel
theorem alpha_part_24_14 : alphaPart 24 14 = 8866287676782231435490885 := by decide +kernel
theorem alpha_part_24_15 : alphaPart 24 15 = 8136786421544555199229879 := by decide +kernel
theorem alpha_part_24_16 : alphaPart 24 16 = 7235543285108731165239715 := by decide +kernel
theorem alpha_part_24_17 : alphaPart 24 17 = 6572879123816499367655296 := by decide +kernel
theorem alpha_part_24_18 : alphaPart 24 18 = 8008213143527052622576006 := by decide +kernel
theorem alpha_part_24_19 : alphaPart 24 19 = 7493882793057886305648225 := by decide +kernel
theorem alpha_part_24_20 : alphaPart 24 20 = 6680824900229385266330488 := by decide +kernel
theorem alpha_part_24_21 : alphaPart 24 21 = 8911902640658328482515532 := by decide +kernel
theorem alpha_part_24_22 : alphaPart 24 22 = 6410491713398340200087325 := by decide +kernel
theorem alpha_part_24_23 : alphaPart 24 23 = 7783561982779171337493337 := by decide +kernel
theorem alpha_part_24_24 : alphaPart 24 24 = 7559129274727013136739088 := by decide +kernel
theorem alpha_part_24_25 : alphaPart 24 25 = 7929433585958043660972941 := by decide +kernel
theorem alpha_part_24_26 : alphaPart 24 26 = 5531081567921785616566022 := by decide +kernel

theorem alpha_row_24 : alphaRow 24 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_24_0, alpha_part_24_1, alpha_part_24_2, alpha_part_24_3, alpha_part_24_4, alpha_part_24_5, alpha_part_24_6, alpha_part_24_7, alpha_part_24_8, alpha_part_24_9, alpha_part_24_10, alpha_part_24_11, alpha_part_24_12, alpha_part_24_13, alpha_part_24_14, alpha_part_24_15, alpha_part_24_16, alpha_part_24_17, alpha_part_24_18, alpha_part_24_19, alpha_part_24_20, alpha_part_24_21, alpha_part_24_22, alpha_part_24_23, alpha_part_24_24, alpha_part_24_25, alpha_part_24_26]
  decide +kernel

theorem alpha_part_25_0 : alphaPart 25 0 = 8428335190842087330054497 := by decide +kernel
theorem alpha_part_25_1 : alphaPart 25 1 = 8549556566429993464124080 := by decide +kernel
theorem alpha_part_25_2 : alphaPart 25 2 = 9292219902295759500168349 := by decide +kernel
theorem alpha_part_25_3 : alphaPart 25 3 = 8238550585038415086331980 := by decide +kernel
theorem alpha_part_25_4 : alphaPart 25 4 = 6439778559616002313305146 := by decide +kernel
theorem alpha_part_25_5 : alphaPart 25 5 = 10489390454350144743656009 := by decide +kernel
theorem alpha_part_25_6 : alphaPart 25 6 = 9146693402624819994533905 := by decide +kernel
theorem alpha_part_25_7 : alphaPart 25 7 = 8221151959924934796653857 := by decide +kernel
theorem alpha_part_25_8 : alphaPart 25 8 = 6415267887933326533183954 := by decide +kernel
theorem alpha_part_25_9 : alphaPart 25 9 = 9594987847697963552690166 := by decide +kernel
theorem alpha_part_25_10 : alphaPart 25 10 = 7247035546721186462278066 := by decide +kernel
theorem alpha_part_25_11 : alphaPart 25 11 = 7560920928881102450256280 := by decide +kernel
theorem alpha_part_25_12 : alphaPart 25 12 = 9022335178242303133154580 := by decide +kernel
theorem alpha_part_25_13 : alphaPart 25 13 = 8435442978987949136563022 := by decide +kernel
theorem alpha_part_25_14 : alphaPart 25 14 = 8107909193882446801817839 := by decide +kernel
theorem alpha_part_25_15 : alphaPart 25 15 = 8290948612865472007885197 := by decide +kernel
theorem alpha_part_25_16 : alphaPart 25 16 = 10144221231448007637009084 := by decide +kernel
theorem alpha_part_25_17 : alphaPart 25 17 = 8345373197330322535963433 := by decide +kernel
theorem alpha_part_25_18 : alphaPart 25 18 = 8461672674422021196762962 := by decide +kernel
theorem alpha_part_25_19 : alphaPart 25 19 = 8133417614061907870766580 := by decide +kernel
theorem alpha_part_25_20 : alphaPart 25 20 = 8054658529529839719053868 := by decide +kernel
theorem alpha_part_25_21 : alphaPart 25 21 = 9180027344378040979139551 := by decide +kernel
theorem alpha_part_25_22 : alphaPart 25 22 = 8850485647502980715915857 := by decide +kernel
theorem alpha_part_25_23 : alphaPart 25 23 = 9277057416771694761476370 := by decide +kernel
theorem alpha_part_25_24 : alphaPart 25 24 = 7559007135504254967979681 := by decide +kernel
theorem alpha_part_25_25 : alphaPart 25 25 = 8238634688519121847497281 := by decide +kernel
theorem alpha_part_25_26 : alphaPart 25 26 = 7690413641904424605122397 := by decide +kernel

theorem alpha_row_25 : alphaRow 25 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_25_0, alpha_part_25_1, alpha_part_25_2, alpha_part_25_3, alpha_part_25_4, alpha_part_25_5, alpha_part_25_6, alpha_part_25_7, alpha_part_25_8, alpha_part_25_9, alpha_part_25_10, alpha_part_25_11, alpha_part_25_12, alpha_part_25_13, alpha_part_25_14, alpha_part_25_15, alpha_part_25_16, alpha_part_25_17, alpha_part_25_18, alpha_part_25_19, alpha_part_25_20, alpha_part_25_21, alpha_part_25_22, alpha_part_25_23, alpha_part_25_24, alpha_part_25_25, alpha_part_25_26]
  decide +kernel

theorem alpha_part_26_0 : alphaPart 26 0 = 7264532649943579262738557 := by decide +kernel
theorem alpha_part_26_1 : alphaPart 26 1 = 9071575597300691682946471 := by decide +kernel
theorem alpha_part_26_2 : alphaPart 26 2 = 7207035405369629423297006 := by decide +kernel
theorem alpha_part_26_3 : alphaPart 26 3 = 9300058428627168243438898 := by decide +kernel
theorem alpha_part_26_4 : alphaPart 26 4 = 6475115636636940919520675 := by decide +kernel
theorem alpha_part_26_5 : alphaPart 26 5 = 7108312209264680008913854 := by decide +kernel
theorem alpha_part_26_6 : alphaPart 26 6 = 6712276937523810498714734 := by decide +kernel
theorem alpha_part_26_7 : alphaPart 26 7 = 7944150833302235964374145 := by decide +kernel
theorem alpha_part_26_8 : alphaPart 26 8 = 7939438981229372407906684 := by decide +kernel
theorem alpha_part_26_9 : alphaPart 26 9 = 6898059838827454551993027 := by decide +kernel
theorem alpha_part_26_10 : alphaPart 26 10 = 6325862716780422763289932 := by decide +kernel
theorem alpha_part_26_11 : alphaPart 26 11 = 8123470646282018790929663 := by decide +kernel
theorem alpha_part_26_12 : alphaPart 26 12 = 7012357150070384343370831 := by decide +kernel
theorem alpha_part_26_13 : alphaPart 26 13 = 7481584387252422675553725 := by decide +kernel
theorem alpha_part_26_14 : alphaPart 26 14 = 7428922274134987722023753 := by decide +kernel
theorem alpha_part_26_15 : alphaPart 26 15 = 8086495909355168123259150 := by decide +kernel
theorem alpha_part_26_16 : alphaPart 26 16 = 6926099265412943564341975 := by decide +kernel
theorem alpha_part_26_17 : alphaPart 26 17 = 8605597084239654945523170 := by decide +kernel
theorem alpha_part_26_18 : alphaPart 26 18 = 8321939456127116528057462 := by decide +kernel
theorem alpha_part_26_19 : alphaPart 26 19 = 8726499600628654106402268 := by decide +kernel
theorem alpha_part_26_20 : alphaPart 26 20 = 5660142615786248536724183 := by decide +kernel
theorem alpha_part_26_21 : alphaPart 26 21 = 9354854749265612224818996 := by decide +kernel
theorem alpha_part_26_22 : alphaPart 26 22 = 6206316412489709108937434 := by decide +kernel
theorem alpha_part_26_23 : alphaPart 26 23 = 10125465986564787783434858 := by decide +kernel
theorem alpha_part_26_24 : alphaPart 26 24 = 7889165520946084802188647 := by decide +kernel
theorem alpha_part_26_25 : alphaPart 26 25 = 6682945392104993429917198 := by decide +kernel
theorem alpha_part_26_26 : alphaPart 26 26 = 8030310804466950926108754 := by decide +kernel

theorem alpha_row_26 : alphaRow 26 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_26_0, alpha_part_26_1, alpha_part_26_2, alpha_part_26_3, alpha_part_26_4, alpha_part_26_5, alpha_part_26_6, alpha_part_26_7, alpha_part_26_8, alpha_part_26_9, alpha_part_26_10, alpha_part_26_11, alpha_part_26_12, alpha_part_26_13, alpha_part_26_14, alpha_part_26_15, alpha_part_26_16, alpha_part_26_17, alpha_part_26_18, alpha_part_26_19, alpha_part_26_20, alpha_part_26_21, alpha_part_26_22, alpha_part_26_23, alpha_part_26_24, alpha_part_26_25, alpha_part_26_26]
  decide +kernel

theorem alpha_part_27_0 : alphaPart 27 0 = 11351570022680767927314237 := by decide +kernel
theorem alpha_part_27_1 : alphaPart 27 1 = 8146442369173451670424256 := by decide +kernel
theorem alpha_part_27_2 : alphaPart 27 2 = 9966071770370837259949815 := by decide +kernel
theorem alpha_part_27_3 : alphaPart 27 3 = 9887722421467360683273038 := by decide +kernel
theorem alpha_part_27_4 : alphaPart 27 4 = 8914780855986737016133462 := by decide +kernel
theorem alpha_part_27_5 : alphaPart 27 5 = 7294957173519578553939946 := by decide +kernel
theorem alpha_part_27_6 : alphaPart 27 6 = 7089149874699611534537416 := by decide +kernel
theorem alpha_part_27_7 : alphaPart 27 7 = 7753536863285390996202274 := by decide +kernel
theorem alpha_part_27_8 : alphaPart 27 8 = 6917945763790952222931903 := by decide +kernel
theorem alpha_part_27_9 : alphaPart 27 9 = 7756514083269630805721847 := by decide +kernel
theorem alpha_part_27_10 : alphaPart 27 10 = 8150391950582658589653127 := by decide +kernel
theorem alpha_part_27_11 : alphaPart 27 11 = 8825122866524355014374299 := by decide +kernel
theorem alpha_part_27_12 : alphaPart 27 12 = 7973591200640946416385700 := by decide +kernel
theorem alpha_part_27_13 : alphaPart 27 13 = 8524573200627297006744582 := by decide +kernel
theorem alpha_part_27_14 : alphaPart 27 14 = 7862925688895153299815663 := by decide +kernel
theorem alpha_part_27_15 : alphaPart 27 15 = 7899639072004195392001900 := by decide +kernel
theorem alpha_part_27_16 : alphaPart 27 16 = 8201589127155066810265463 := by decide +kernel
theorem alpha_part_27_17 : alphaPart 27 17 = 10886244118423144534744942 := by decide +kernel
theorem alpha_part_27_18 : alphaPart 27 18 = 9126878471481000828598655 := by decide +kernel
theorem alpha_part_27_19 : alphaPart 27 19 = 9374123628981345268806168 := by decide +kernel
theorem alpha_part_27_20 : alphaPart 27 20 = 11616657019431482122048574 := by decide +kernel
theorem alpha_part_27_21 : alphaPart 27 21 = 8262940114254843215537144 := by decide +kernel
theorem alpha_part_27_22 : alphaPart 27 22 = 7543811142157385640079401 := by decide +kernel
theorem alpha_part_27_23 : alphaPart 27 23 = 6825304474695680397048496 := by decide +kernel
theorem alpha_part_27_24 : alphaPart 27 24 = 8214320935729751133657144 := by decide +kernel
theorem alpha_part_27_25 : alphaPart 27 25 = 10178089845194447036993867 := by decide +kernel
theorem alpha_part_27_26 : alphaPart 27 26 = 7450772464984977251506101 := by decide +kernel

theorem alpha_row_27 : alphaRow 27 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_27_0, alpha_part_27_1, alpha_part_27_2, alpha_part_27_3, alpha_part_27_4, alpha_part_27_5, alpha_part_27_6, alpha_part_27_7, alpha_part_27_8, alpha_part_27_9, alpha_part_27_10, alpha_part_27_11, alpha_part_27_12, alpha_part_27_13, alpha_part_27_14, alpha_part_27_15, alpha_part_27_16, alpha_part_27_17, alpha_part_27_18, alpha_part_27_19, alpha_part_27_20, alpha_part_27_21, alpha_part_27_22, alpha_part_27_23, alpha_part_27_24, alpha_part_27_25, alpha_part_27_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
