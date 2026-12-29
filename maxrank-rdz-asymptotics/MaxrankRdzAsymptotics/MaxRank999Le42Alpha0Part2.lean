module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_8_0 : alphaPart 8 0 = 7488753291006772426815003 := by decide +kernel
theorem alpha_part_8_1 : alphaPart 8 1 = 9225810523749629541940613 := by decide +kernel
theorem alpha_part_8_2 : alphaPart 8 2 = 9300315910572409483204030 := by decide +kernel
theorem alpha_part_8_3 : alphaPart 8 3 = 8008675656001989423860027 := by decide +kernel
theorem alpha_part_8_4 : alphaPart 8 4 = 9725003968858637303840647 := by decide +kernel
theorem alpha_part_8_5 : alphaPart 8 5 = 8184814773715977767730780 := by decide +kernel
theorem alpha_part_8_6 : alphaPart 8 6 = 7415712597270022246076054 := by decide +kernel
theorem alpha_part_8_7 : alphaPart 8 7 = 8360391413416769774041004 := by decide +kernel
theorem alpha_part_8_8 : alphaPart 8 8 = 9648146623773077436298193 := by decide +kernel
theorem alpha_part_8_9 : alphaPart 8 9 = 8385329506572059896586221 := by decide +kernel
theorem alpha_part_8_10 : alphaPart 8 10 = 12913989184486636768353838 := by decide +kernel
theorem alpha_part_8_11 : alphaPart 8 11 = 9716184614447362522163814 := by decide +kernel
theorem alpha_part_8_12 : alphaPart 8 12 = 8944700852895537529882969 := by decide +kernel
theorem alpha_part_8_13 : alphaPart 8 13 = 8780195443507018947097366 := by decide +kernel
theorem alpha_part_8_14 : alphaPart 8 14 = 9382259851231400285940749 := by decide +kernel
theorem alpha_part_8_15 : alphaPart 8 15 = 9922211433236795792125745 := by decide +kernel
theorem alpha_part_8_16 : alphaPart 8 16 = 8698533133292809424981410 := by decide +kernel
theorem alpha_part_8_17 : alphaPart 8 17 = 10706517384118740304810528 := by decide +kernel
theorem alpha_part_8_18 : alphaPart 8 18 = 10641887781549399071923529 := by decide +kernel
theorem alpha_part_8_19 : alphaPart 8 19 = 7274283384206541712668025 := by decide +kernel
theorem alpha_part_8_20 : alphaPart 8 20 = 8367903199491296689793152 := by decide +kernel
theorem alpha_part_8_21 : alphaPart 8 21 = 8835894323210515623307546 := by decide +kernel
theorem alpha_part_8_22 : alphaPart 8 22 = 9003460507019354473234037 := by decide +kernel
theorem alpha_part_8_23 : alphaPart 8 23 = 10266938320643942718847387 := by decide +kernel
theorem alpha_part_8_24 : alphaPart 8 24 = 6235162728094065767779526 := by decide +kernel
theorem alpha_part_8_25 : alphaPart 8 25 = 10690300279289591159012630 := by decide +kernel
theorem alpha_part_8_26 : alphaPart 8 26 = 9633582321036126285260954 := by decide +kernel

theorem alpha_row_8 : alphaRow 8 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_8_0, alpha_part_8_1, alpha_part_8_2, alpha_part_8_3, alpha_part_8_4, alpha_part_8_5, alpha_part_8_6, alpha_part_8_7, alpha_part_8_8, alpha_part_8_9, alpha_part_8_10, alpha_part_8_11, alpha_part_8_12, alpha_part_8_13, alpha_part_8_14, alpha_part_8_15, alpha_part_8_16, alpha_part_8_17, alpha_part_8_18, alpha_part_8_19, alpha_part_8_20, alpha_part_8_21, alpha_part_8_22, alpha_part_8_23, alpha_part_8_24, alpha_part_8_25, alpha_part_8_26]
  decide +kernel

theorem alpha_part_9_0 : alphaPart 9 0 = 7824278621206340810852603 := by decide +kernel
theorem alpha_part_9_1 : alphaPart 9 1 = 9340615376467844324950283 := by decide +kernel
theorem alpha_part_9_2 : alphaPart 9 2 = 9219129776055920454150484 := by decide +kernel
theorem alpha_part_9_3 : alphaPart 9 3 = 9924288098296367650667282 := by decide +kernel
theorem alpha_part_9_4 : alphaPart 9 4 = 9857585483711522034066456 := by decide +kernel
theorem alpha_part_9_5 : alphaPart 9 5 = 8206936861787738319369138 := by decide +kernel
theorem alpha_part_9_6 : alphaPart 9 6 = 8185682189950976522770559 := by decide +kernel
theorem alpha_part_9_7 : alphaPart 9 7 = 8479337111815924437248963 := by decide +kernel
theorem alpha_part_9_8 : alphaPart 9 8 = 7394242507315693136001387 := by decide +kernel
theorem alpha_part_9_9 : alphaPart 9 9 = 7594291605022427756278580 := by decide +kernel
theorem alpha_part_9_10 : alphaPart 9 10 = 8496196405683355609778553 := by decide +kernel
theorem alpha_part_9_11 : alphaPart 9 11 = 9098739961222095410624594 := by decide +kernel
theorem alpha_part_9_12 : alphaPart 9 12 = 7650825399336894336972577 := by decide +kernel
theorem alpha_part_9_13 : alphaPart 9 13 = 7394540282631405929596303 := by decide +kernel
theorem alpha_part_9_14 : alphaPart 9 14 = 9345541875511304343318039 := by decide +kernel
theorem alpha_part_9_15 : alphaPart 9 15 = 6798827077829244003481653 := by decide +kernel
theorem alpha_part_9_16 : alphaPart 9 16 = 6997947009130966160162279 := by decide +kernel
theorem alpha_part_9_17 : alphaPart 9 17 = 6371457829360709841926660 := by decide +kernel
theorem alpha_part_9_18 : alphaPart 9 18 = 8446531304379066618126019 := by decide +kernel
theorem alpha_part_9_19 : alphaPart 9 19 = 7039581703482109247107810 := by decide +kernel
theorem alpha_part_9_20 : alphaPart 9 20 = 9516782140504979496987596 := by decide +kernel
theorem alpha_part_9_21 : alphaPart 9 21 = 7003781885048109251248691 := by decide +kernel
theorem alpha_part_9_22 : alphaPart 9 22 = 8192748179952913779706836 := by decide +kernel
theorem alpha_part_9_23 : alphaPart 9 23 = 7107956677158705824469729 := by decide +kernel
theorem alpha_part_9_24 : alphaPart 9 24 = 9580790902180280980440497 := by decide +kernel
theorem alpha_part_9_25 : alphaPart 9 25 = 7653110423226133619687189 := by decide +kernel
theorem alpha_part_9_26 : alphaPart 9 26 = 8851058809856522405578019 := by decide +kernel

theorem alpha_row_9 : alphaRow 9 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_9_0, alpha_part_9_1, alpha_part_9_2, alpha_part_9_3, alpha_part_9_4, alpha_part_9_5, alpha_part_9_6, alpha_part_9_7, alpha_part_9_8, alpha_part_9_9, alpha_part_9_10, alpha_part_9_11, alpha_part_9_12, alpha_part_9_13, alpha_part_9_14, alpha_part_9_15, alpha_part_9_16, alpha_part_9_17, alpha_part_9_18, alpha_part_9_19, alpha_part_9_20, alpha_part_9_21, alpha_part_9_22, alpha_part_9_23, alpha_part_9_24, alpha_part_9_25, alpha_part_9_26]
  decide +kernel

theorem alpha_part_10_0 : alphaPart 10 0 = 8953847946968553796162950 := by decide +kernel
theorem alpha_part_10_1 : alphaPart 10 1 = 10113181374583213874066768 := by decide +kernel
theorem alpha_part_10_2 : alphaPart 10 2 = 10731491225329400261341358 := by decide +kernel
theorem alpha_part_10_3 : alphaPart 10 3 = 6912975854930325991579957 := by decide +kernel
theorem alpha_part_10_4 : alphaPart 10 4 = 7240446836808179197124935 := by decide +kernel
theorem alpha_part_10_5 : alphaPart 10 5 = 7566246826284709944041345 := by decide +kernel
theorem alpha_part_10_6 : alphaPart 10 6 = 8359030552380235217500403 := by decide +kernel
theorem alpha_part_10_7 : alphaPart 10 7 = 9328799439474514514082287 := by decide +kernel
theorem alpha_part_10_8 : alphaPart 10 8 = 10386507917633025901739498 := by decide +kernel
theorem alpha_part_10_9 : alphaPart 10 9 = 8505754008409693849520243 := by decide +kernel
theorem alpha_part_10_10 : alphaPart 10 10 = 10791279598570743584564398 := by decide +kernel
theorem alpha_part_10_11 : alphaPart 10 11 = 9171062888951003469959785 := by decide +kernel
theorem alpha_part_10_12 : alphaPart 10 12 = 6060151489625127471404117 := by decide +kernel
theorem alpha_part_10_13 : alphaPart 10 13 = 8632354345330576810287610 := by decide +kernel
theorem alpha_part_10_14 : alphaPart 10 14 = 9077246843803454776077359 := by decide +kernel
theorem alpha_part_10_15 : alphaPart 10 15 = 10720785210732368741389179 := by decide +kernel
theorem alpha_part_10_16 : alphaPart 10 16 = 7090945658291599854558598 := by decide +kernel
theorem alpha_part_10_17 : alphaPart 10 17 = 7224885782775836717646438 := by decide +kernel
theorem alpha_part_10_18 : alphaPart 10 18 = 9473786750634252203264389 := by decide +kernel
theorem alpha_part_10_19 : alphaPart 10 19 = 6467161940362034269600488 := by decide +kernel
theorem alpha_part_10_20 : alphaPart 10 20 = 8666423557362171338152466 := by decide +kernel
theorem alpha_part_10_21 : alphaPart 10 21 = 8803203800470583483944017 := by decide +kernel
theorem alpha_part_10_22 : alphaPart 10 22 = 8648522520677265934310619 := by decide +kernel
theorem alpha_part_10_23 : alphaPart 10 23 = 9546338830392514103589254 := by decide +kernel
theorem alpha_part_10_24 : alphaPart 10 24 = 7428849023089016125345183 := by decide +kernel
theorem alpha_part_10_25 : alphaPart 10 25 = 7152850304305387719046893 := by decide +kernel
theorem alpha_part_10_26 : alphaPart 10 26 = 7297614723833247885338705 := by decide +kernel

theorem alpha_row_10 : alphaRow 10 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_10_0, alpha_part_10_1, alpha_part_10_2, alpha_part_10_3, alpha_part_10_4, alpha_part_10_5, alpha_part_10_6, alpha_part_10_7, alpha_part_10_8, alpha_part_10_9, alpha_part_10_10, alpha_part_10_11, alpha_part_10_12, alpha_part_10_13, alpha_part_10_14, alpha_part_10_15, alpha_part_10_16, alpha_part_10_17, alpha_part_10_18, alpha_part_10_19, alpha_part_10_20, alpha_part_10_21, alpha_part_10_22, alpha_part_10_23, alpha_part_10_24, alpha_part_10_25, alpha_part_10_26]
  decide +kernel

theorem alpha_part_11_0 : alphaPart 11 0 = 9738921521077699801285026 := by decide +kernel
theorem alpha_part_11_1 : alphaPart 11 1 = 6636565357549343714540239 := by decide +kernel
theorem alpha_part_11_2 : alphaPart 11 2 = 6804198887554167032181033 := by decide +kernel
theorem alpha_part_11_3 : alphaPart 11 3 = 8258596770952204871915752 := by decide +kernel
theorem alpha_part_11_4 : alphaPart 11 4 = 8482887213476426159573351 := by decide +kernel
theorem alpha_part_11_5 : alphaPart 11 5 = 7868690017111045291622819 := by decide +kernel
theorem alpha_part_11_6 : alphaPart 11 6 = 9482876387241077598628592 := by decide +kernel
theorem alpha_part_11_7 : alphaPart 11 7 = 8941363822105660327076180 := by decide +kernel
theorem alpha_part_11_8 : alphaPart 11 8 = 9686213475831530471231140 := by decide +kernel
theorem alpha_part_11_9 : alphaPart 11 9 = 6950441701034034264060245 := by decide +kernel
theorem alpha_part_11_10 : alphaPart 11 10 = 7992564569185197404916832 := by decide +kernel
theorem alpha_part_11_11 : alphaPart 11 11 = 10279001403944537054903180 := by decide +kernel
theorem alpha_part_11_12 : alphaPart 11 12 = 7946182707941166406606427 := by decide +kernel
theorem alpha_part_11_13 : alphaPart 11 13 = 8700742271138873642061619 := by decide +kernel
theorem alpha_part_11_14 : alphaPart 11 14 = 7440497599508564367233310 := by decide +kernel
theorem alpha_part_11_15 : alphaPart 11 15 = 8477921643139577265693936 := by decide +kernel
theorem alpha_part_11_16 : alphaPart 11 16 = 11671414384366900014136296 := by decide +kernel
theorem alpha_part_11_17 : alphaPart 11 17 = 7792842350150472013487140 := by decide +kernel
theorem alpha_part_11_18 : alphaPart 11 18 = 8020807565744702443537859 := by decide +kernel
theorem alpha_part_11_19 : alphaPart 11 19 = 8355356510671766865971612 := by decide +kernel
theorem alpha_part_11_20 : alphaPart 11 20 = 9819014835992563446834125 := by decide +kernel
theorem alpha_part_11_21 : alphaPart 11 21 = 7438059703457297282813587 := by decide +kernel
theorem alpha_part_11_22 : alphaPart 11 22 = 8612968388437348047512383 := by decide +kernel
theorem alpha_part_11_23 : alphaPart 11 23 = 8587131421568615457001706 := by decide +kernel
theorem alpha_part_11_24 : alphaPart 11 24 = 7615799532797940037788991 := by decide +kernel
theorem alpha_part_11_25 : alphaPart 11 25 = 7905004433308352153133751 := by decide +kernel
theorem alpha_part_11_26 : alphaPart 11 26 = 7693621360714814236324299 := by decide +kernel

theorem alpha_row_11 : alphaRow 11 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_11_0, alpha_part_11_1, alpha_part_11_2, alpha_part_11_3, alpha_part_11_4, alpha_part_11_5, alpha_part_11_6, alpha_part_11_7, alpha_part_11_8, alpha_part_11_9, alpha_part_11_10, alpha_part_11_11, alpha_part_11_12, alpha_part_11_13, alpha_part_11_14, alpha_part_11_15, alpha_part_11_16, alpha_part_11_17, alpha_part_11_18, alpha_part_11_19, alpha_part_11_20, alpha_part_11_21, alpha_part_11_22, alpha_part_11_23, alpha_part_11_24, alpha_part_11_25, alpha_part_11_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
