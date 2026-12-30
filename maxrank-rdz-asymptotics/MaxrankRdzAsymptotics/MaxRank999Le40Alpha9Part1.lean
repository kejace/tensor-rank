module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_250_0 : alphaPart 250 0 = 51741361249810920937424 := by decide +kernel
theorem alpha_part_250_1 : alphaPart 250 1 = 73888309880975902001378 := by decide +kernel
theorem alpha_part_250_2 : alphaPart 250 2 = 62697493644819737183862 := by decide +kernel
theorem alpha_part_250_3 : alphaPart 250 3 = 64227455242199172971413 := by decide +kernel
theorem alpha_part_250_4 : alphaPart 250 4 = 65084897291248432914767 := by decide +kernel
theorem alpha_part_250_5 : alphaPart 250 5 = 67353967783417908913659 := by decide +kernel
theorem alpha_part_250_6 : alphaPart 250 6 = 58722630810280652538221 := by decide +kernel
theorem alpha_part_250_7 : alphaPart 250 7 = 81372461388280433536322 := by decide +kernel
theorem alpha_part_250_8 : alphaPart 250 8 = 68688564963571406889890 := by decide +kernel
theorem alpha_part_250_9 : alphaPart 250 9 = 53800210912111009706998 := by decide +kernel
theorem alpha_part_250_10 : alphaPart 250 10 = 64885113079277939137502 := by decide +kernel
theorem alpha_part_250_11 : alphaPart 250 11 = 56195236220374199267038 := by decide +kernel
theorem alpha_part_250_12 : alphaPart 250 12 = 57986153397700804463317 := by decide +kernel
theorem alpha_part_250_13 : alphaPart 250 13 = 58375887217476215600467 := by decide +kernel
theorem alpha_part_250_14 : alphaPart 250 14 = 47852940256962780057970 := by decide +kernel
theorem alpha_part_250_15 : alphaPart 250 15 = 57897970205703534009059 := by decide +kernel
theorem alpha_part_250_16 : alphaPart 250 16 = 74239754137238223307257 := by decide +kernel
theorem alpha_part_250_17 : alphaPart 250 17 = 62245938398827661582673 := by decide +kernel
theorem alpha_part_250_18 : alphaPart 250 18 = 57332838102351275810691 := by decide +kernel
theorem alpha_part_250_19 : alphaPart 250 19 = 68696614974787136093798 := by decide +kernel
theorem alpha_part_250_20 : alphaPart 250 20 = 60012920203715494310281 := by decide +kernel
theorem alpha_part_250_21 : alphaPart 250 21 = 67784996091971352567526 := by decide +kernel
theorem alpha_part_250_22 : alphaPart 250 22 = 56036809847399955221671 := by decide +kernel
theorem alpha_part_250_23 : alphaPart 250 23 = 79504860625560932280821 := by decide +kernel
theorem alpha_part_250_24 : alphaPart 250 24 = 61090810086950980416307 := by decide +kernel
theorem alpha_part_250_25 : alphaPart 250 25 = 71425220848451180202895 := by decide +kernel
theorem alpha_part_250_26 : alphaPart 250 26 = 67458576357497415463522 := by decide +kernel

theorem alpha_row_250 : alphaRow 250 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_250_0, alpha_part_250_1, alpha_part_250_2, alpha_part_250_3, alpha_part_250_4, alpha_part_250_5, alpha_part_250_6, alpha_part_250_7, alpha_part_250_8, alpha_part_250_9, alpha_part_250_10, alpha_part_250_11, alpha_part_250_12, alpha_part_250_13, alpha_part_250_14, alpha_part_250_15, alpha_part_250_16, alpha_part_250_17, alpha_part_250_18, alpha_part_250_19, alpha_part_250_20, alpha_part_250_21, alpha_part_250_22, alpha_part_250_23, alpha_part_250_24, alpha_part_250_25, alpha_part_250_26]
  decide +kernel

theorem alpha_part_251_0 : alphaPart 251 0 = 71186523444868661474285 := by decide +kernel
theorem alpha_part_251_1 : alphaPart 251 1 = 66532472726279622278942 := by decide +kernel
theorem alpha_part_251_2 : alphaPart 251 2 = 75844239069907216303745 := by decide +kernel
theorem alpha_part_251_3 : alphaPart 251 3 = 62085223937807016507675 := by decide +kernel
theorem alpha_part_251_4 : alphaPart 251 4 = 52341539304215795987784 := by decide +kernel
theorem alpha_part_251_5 : alphaPart 251 5 = 72685962641332864683799 := by decide +kernel
theorem alpha_part_251_6 : alphaPart 251 6 = 70609414104671470355090 := by decide +kernel
theorem alpha_part_251_7 : alphaPart 251 7 = 80222630383057682567240 := by decide +kernel
theorem alpha_part_251_8 : alphaPart 251 8 = 69582956228716188864405 := by decide +kernel
theorem alpha_part_251_9 : alphaPart 251 9 = 72377631507150964264738 := by decide +kernel
theorem alpha_part_251_10 : alphaPart 251 10 = 74502155382536645621845 := by decide +kernel
theorem alpha_part_251_11 : alphaPart 251 11 = 56623546002843984411187 := by decide +kernel
theorem alpha_part_251_12 : alphaPart 251 12 = 70632412362760660806485 := by decide +kernel
theorem alpha_part_251_13 : alphaPart 251 13 = 65763148296258175015009 := by decide +kernel
theorem alpha_part_251_14 : alphaPart 251 14 = 69071962522579461281382 := by decide +kernel
theorem alpha_part_251_15 : alphaPart 251 15 = 64079453512398491907530 := by decide +kernel
theorem alpha_part_251_16 : alphaPart 251 16 = 63497904479095119336999 := by decide +kernel
theorem alpha_part_251_17 : alphaPart 251 17 = 78379774886276955911477 := by decide +kernel
theorem alpha_part_251_18 : alphaPart 251 18 = 70128696463076113994141 := by decide +kernel
theorem alpha_part_251_19 : alphaPart 251 19 = 83754025842917171504518 := by decide +kernel
theorem alpha_part_251_20 : alphaPart 251 20 = 74661174971063801203885 := by decide +kernel
theorem alpha_part_251_21 : alphaPart 251 21 = 83239464701777955308451 := by decide +kernel
theorem alpha_part_251_22 : alphaPart 251 22 = 67727589891398268843703 := by decide +kernel
theorem alpha_part_251_23 : alphaPart 251 23 = 54901057755159156280398 := by decide +kernel
theorem alpha_part_251_24 : alphaPart 251 24 = 55335396751112869959426 := by decide +kernel
theorem alpha_part_251_25 : alphaPart 251 25 = 80931754983750228008216 := by decide +kernel
theorem alpha_part_251_26 : alphaPart 251 26 = 73765871496224652614907 := by decide +kernel

theorem alpha_row_251 : alphaRow 251 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_251_0, alpha_part_251_1, alpha_part_251_2, alpha_part_251_3, alpha_part_251_4, alpha_part_251_5, alpha_part_251_6, alpha_part_251_7, alpha_part_251_8, alpha_part_251_9, alpha_part_251_10, alpha_part_251_11, alpha_part_251_12, alpha_part_251_13, alpha_part_251_14, alpha_part_251_15, alpha_part_251_16, alpha_part_251_17, alpha_part_251_18, alpha_part_251_19, alpha_part_251_20, alpha_part_251_21, alpha_part_251_22, alpha_part_251_23, alpha_part_251_24, alpha_part_251_25, alpha_part_251_26]
  decide +kernel

theorem alpha_part_252_0 : alphaPart 252 0 = 90900543107889530219481 := by decide +kernel
theorem alpha_part_252_1 : alphaPart 252 1 = 62531271050619125574140 := by decide +kernel
theorem alpha_part_252_2 : alphaPart 252 2 = 74724205917094793739099 := by decide +kernel
theorem alpha_part_252_3 : alphaPart 252 3 = 89003293438735963047240 := by decide +kernel
theorem alpha_part_252_4 : alphaPart 252 4 = 72263103974843547745056 := by decide +kernel
theorem alpha_part_252_5 : alphaPart 252 5 = 72083145873740022672189 := by decide +kernel
theorem alpha_part_252_6 : alphaPart 252 6 = 93902260685570778314366 := by decide +kernel
theorem alpha_part_252_7 : alphaPart 252 7 = 61340872915182976897297 := by decide +kernel
theorem alpha_part_252_8 : alphaPart 252 8 = 81108130134380298302102 := by decide +kernel
theorem alpha_part_252_9 : alphaPart 252 9 = 73767564182802806105478 := by decide +kernel
theorem alpha_part_252_10 : alphaPart 252 10 = 80491442216961767225871 := by decide +kernel
theorem alpha_part_252_11 : alphaPart 252 11 = 69132779679013594868365 := by decide +kernel
theorem alpha_part_252_12 : alphaPart 252 12 = 83463286307346839363993 := by decide +kernel
theorem alpha_part_252_13 : alphaPart 252 13 = 74182770838013823151961 := by decide +kernel
theorem alpha_part_252_14 : alphaPart 252 14 = 85427767599198098014413 := by decide +kernel
theorem alpha_part_252_15 : alphaPart 252 15 = 74321334349771892143964 := by decide +kernel
theorem alpha_part_252_16 : alphaPart 252 16 = 54254953719071009969053 := by decide +kernel
theorem alpha_part_252_17 : alphaPart 252 17 = 63693481024445774620591 := by decide +kernel
theorem alpha_part_252_18 : alphaPart 252 18 = 80437880714066850839743 := by decide +kernel
theorem alpha_part_252_19 : alphaPart 252 19 = 77501649469031763413533 := by decide +kernel
theorem alpha_part_252_20 : alphaPart 252 20 = 88022251594763845298725 := by decide +kernel
theorem alpha_part_252_21 : alphaPart 252 21 = 70372789837658509463121 := by decide +kernel
theorem alpha_part_252_22 : alphaPart 252 22 = 61275652689740721827708 := by decide +kernel
theorem alpha_part_252_23 : alphaPart 252 23 = 72099610888753843081939 := by decide +kernel
theorem alpha_part_252_24 : alphaPart 252 24 = 54674856903378734571898 := by decide +kernel
theorem alpha_part_252_25 : alphaPart 252 25 = 76498793575173544314328 := by decide +kernel
theorem alpha_part_252_26 : alphaPart 252 26 = 71772334723200265068659 := by decide +kernel

theorem alpha_row_252 : alphaRow 252 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_252_0, alpha_part_252_1, alpha_part_252_2, alpha_part_252_3, alpha_part_252_4, alpha_part_252_5, alpha_part_252_6, alpha_part_252_7, alpha_part_252_8, alpha_part_252_9, alpha_part_252_10, alpha_part_252_11, alpha_part_252_12, alpha_part_252_13, alpha_part_252_14, alpha_part_252_15, alpha_part_252_16, alpha_part_252_17, alpha_part_252_18, alpha_part_252_19, alpha_part_252_20, alpha_part_252_21, alpha_part_252_22, alpha_part_252_23, alpha_part_252_24, alpha_part_252_25, alpha_part_252_26]
  decide +kernel

theorem alpha_part_253_0 : alphaPart 253 0 = 61575757036053946134625 := by decide +kernel
theorem alpha_part_253_1 : alphaPart 253 1 = 65960255117707142918902 := by decide +kernel
theorem alpha_part_253_2 : alphaPart 253 2 = 62695754495412671496428 := by decide +kernel
theorem alpha_part_253_3 : alphaPart 253 3 = 56812054978232395735874 := by decide +kernel
theorem alpha_part_253_4 : alphaPart 253 4 = 72559863661853674246954 := by decide +kernel
theorem alpha_part_253_5 : alphaPart 253 5 = 65668157891010720174772 := by decide +kernel
theorem alpha_part_253_6 : alphaPart 253 6 = 58121650045780943803771 := by decide +kernel
theorem alpha_part_253_7 : alphaPart 253 7 = 54256998177519966178939 := by decide +kernel
theorem alpha_part_253_8 : alphaPart 253 8 = 69455629433398484204436 := by decide +kernel
theorem alpha_part_253_9 : alphaPart 253 9 = 75505996689608135602726 := by decide +kernel
theorem alpha_part_253_10 : alphaPart 253 10 = 60984244122743581871909 := by decide +kernel
theorem alpha_part_253_11 : alphaPart 253 11 = 75645165686199668073260 := by decide +kernel
theorem alpha_part_253_12 : alphaPart 253 12 = 83328252583522521401853 := by decide +kernel
theorem alpha_part_253_13 : alphaPart 253 13 = 58034431240489409962693 := by decide +kernel
theorem alpha_part_253_14 : alphaPart 253 14 = 58314035250103392273277 := by decide +kernel
theorem alpha_part_253_15 : alphaPart 253 15 = 70617747360827107907808 := by decide +kernel
theorem alpha_part_253_16 : alphaPart 253 16 = 83874262846447219530102 := by decide +kernel
theorem alpha_part_253_17 : alphaPart 253 17 = 54747681540587213684200 := by decide +kernel
theorem alpha_part_253_18 : alphaPart 253 18 = 64490643975778039815465 := by decide +kernel
theorem alpha_part_253_19 : alphaPart 253 19 = 65516531512566049919180 := by decide +kernel
theorem alpha_part_253_20 : alphaPart 253 20 = 64697638090362489156659 := by decide +kernel
theorem alpha_part_253_21 : alphaPart 253 21 = 70435297496016086951171 := by decide +kernel
theorem alpha_part_253_22 : alphaPart 253 22 = 93065714919289634582025 := by decide +kernel
theorem alpha_part_253_23 : alphaPart 253 23 = 70664186878730225496803 := by decide +kernel
theorem alpha_part_253_24 : alphaPart 253 24 = 74496977821260983735579 := by decide +kernel
theorem alpha_part_253_25 : alphaPart 253 25 = 65310517588849561624762 := by decide +kernel
theorem alpha_part_253_26 : alphaPart 253 26 = 69320485018779046388354 := by decide +kernel

theorem alpha_row_253 : alphaRow 253 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_253_0, alpha_part_253_1, alpha_part_253_2, alpha_part_253_3, alpha_part_253_4, alpha_part_253_5, alpha_part_253_6, alpha_part_253_7, alpha_part_253_8, alpha_part_253_9, alpha_part_253_10, alpha_part_253_11, alpha_part_253_12, alpha_part_253_13, alpha_part_253_14, alpha_part_253_15, alpha_part_253_16, alpha_part_253_17, alpha_part_253_18, alpha_part_253_19, alpha_part_253_20, alpha_part_253_21, alpha_part_253_22, alpha_part_253_23, alpha_part_253_24, alpha_part_253_25, alpha_part_253_26]
  decide +kernel

theorem alpha_part_254_0 : alphaPart 254 0 = 77444406314673947773807 := by decide +kernel
theorem alpha_part_254_1 : alphaPart 254 1 = 88159183112985655058265 := by decide +kernel
theorem alpha_part_254_2 : alphaPart 254 2 = 87917353183748600758700 := by decide +kernel
theorem alpha_part_254_3 : alphaPart 254 3 = 83505532870625958991169 := by decide +kernel
theorem alpha_part_254_4 : alphaPart 254 4 = 70191852098289931686364 := by decide +kernel
theorem alpha_part_254_5 : alphaPart 254 5 = 76093205615366258902293 := by decide +kernel
theorem alpha_part_254_6 : alphaPart 254 6 = 69525092609968187442489 := by decide +kernel
theorem alpha_part_254_7 : alphaPart 254 7 = 68894101133422139005490 := by decide +kernel
theorem alpha_part_254_8 : alphaPart 254 8 = 86027559542948923724442 := by decide +kernel
theorem alpha_part_254_9 : alphaPart 254 9 = 92781221330289696009300 := by decide +kernel
theorem alpha_part_254_10 : alphaPart 254 10 = 74507220405273098734185 := by decide +kernel
theorem alpha_part_254_11 : alphaPart 254 11 = 71058651293967516116394 := by decide +kernel
theorem alpha_part_254_12 : alphaPart 254 12 = 95102181875358305715477 := by decide +kernel
theorem alpha_part_254_13 : alphaPart 254 13 = 81975598843626905386035 := by decide +kernel
theorem alpha_part_254_14 : alphaPart 254 14 = 90253177034306772438088 := by decide +kernel
theorem alpha_part_254_15 : alphaPart 254 15 = 87323253691784891923511 := by decide +kernel
theorem alpha_part_254_16 : alphaPart 254 16 = 46134924528881995414055 := by decide +kernel
theorem alpha_part_254_17 : alphaPart 254 17 = 57177813704588876055397 := by decide +kernel
theorem alpha_part_254_18 : alphaPart 254 18 = 102738159764893915047321 := by decide +kernel
theorem alpha_part_254_19 : alphaPart 254 19 = 89195187127832715667239 := by decide +kernel
theorem alpha_part_254_20 : alphaPart 254 20 = 94556114257432579301320 := by decide +kernel
theorem alpha_part_254_21 : alphaPart 254 21 = 73190809219076525790381 := by decide +kernel
theorem alpha_part_254_22 : alphaPart 254 22 = 89107701774542458176765 := by decide +kernel
theorem alpha_part_254_23 : alphaPart 254 23 = 78347495527711553411570 := by decide +kernel
theorem alpha_part_254_24 : alphaPart 254 24 = 77226854701611459554695 := by decide +kernel
theorem alpha_part_254_25 : alphaPart 254 25 = 86713824946849607613499 := by decide +kernel
theorem alpha_part_254_26 : alphaPart 254 26 = 60723032139128477522269 := by decide +kernel

theorem alpha_row_254 : alphaRow 254 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_254_0, alpha_part_254_1, alpha_part_254_2, alpha_part_254_3, alpha_part_254_4, alpha_part_254_5, alpha_part_254_6, alpha_part_254_7, alpha_part_254_8, alpha_part_254_9, alpha_part_254_10, alpha_part_254_11, alpha_part_254_12, alpha_part_254_13, alpha_part_254_14, alpha_part_254_15, alpha_part_254_16, alpha_part_254_17, alpha_part_254_18, alpha_part_254_19, alpha_part_254_20, alpha_part_254_21, alpha_part_254_22, alpha_part_254_23, alpha_part_254_24, alpha_part_254_25, alpha_part_254_26]
  decide +kernel

theorem alpha_part_255_0 : alphaPart 255 0 = 82654642376685087240186 := by decide +kernel
theorem alpha_part_255_1 : alphaPart 255 1 = 74539905312493665054957 := by decide +kernel
theorem alpha_part_255_2 : alphaPart 255 2 = 63366336469237013658834 := by decide +kernel
theorem alpha_part_255_3 : alphaPart 255 3 = 84749238485294646761732 := by decide +kernel
theorem alpha_part_255_4 : alphaPart 255 4 = 66810100052530417741196 := by decide +kernel
theorem alpha_part_255_5 : alphaPart 255 5 = 76192057400571312762216 := by decide +kernel
theorem alpha_part_255_6 : alphaPart 255 6 = 80848355617440942796546 := by decide +kernel
theorem alpha_part_255_7 : alphaPart 255 7 = 64958458102512961184445 := by decide +kernel
theorem alpha_part_255_8 : alphaPart 255 8 = 83834162789097158521048 := by decide +kernel
theorem alpha_part_255_9 : alphaPart 255 9 = 65751961758273469178035 := by decide +kernel
theorem alpha_part_255_10 : alphaPart 255 10 = 65018315554353545029224 := by decide +kernel
theorem alpha_part_255_11 : alphaPart 255 11 = 67565618479118004509328 := by decide +kernel
theorem alpha_part_255_12 : alphaPart 255 12 = 86102468991977398958367 := by decide +kernel
theorem alpha_part_255_13 : alphaPart 255 13 = 78716336762924791763797 := by decide +kernel
theorem alpha_part_255_14 : alphaPart 255 14 = 73214644512671534144412 := by decide +kernel
theorem alpha_part_255_15 : alphaPart 255 15 = 57728732608964862885939 := by decide +kernel
theorem alpha_part_255_16 : alphaPart 255 16 = 72808288460607145745231 := by decide +kernel
theorem alpha_part_255_17 : alphaPart 255 17 = 57086051202368010368159 := by decide +kernel
theorem alpha_part_255_18 : alphaPart 255 18 = 62619052340009634992204 := by decide +kernel
theorem alpha_part_255_19 : alphaPart 255 19 = 52974848553807691230688 := by decide +kernel
theorem alpha_part_255_20 : alphaPart 255 20 = 65675213734613908923946 := by decide +kernel
theorem alpha_part_255_21 : alphaPart 255 21 = 81507093282876568110554 := by decide +kernel
theorem alpha_part_255_22 : alphaPart 255 22 = 65212591358174078506163 := by decide +kernel
theorem alpha_part_255_23 : alphaPart 255 23 = 83914924336551592370236 := by decide +kernel
theorem alpha_part_255_24 : alphaPart 255 24 = 77499934128007701298605 := by decide +kernel
theorem alpha_part_255_25 : alphaPart 255 25 = 75863971214491002804120 := by decide +kernel
theorem alpha_part_255_26 : alphaPart 255 26 = 58243396094907832650679 := by decide +kernel

theorem alpha_row_255 : alphaRow 255 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_255_0, alpha_part_255_1, alpha_part_255_2, alpha_part_255_3, alpha_part_255_4, alpha_part_255_5, alpha_part_255_6, alpha_part_255_7, alpha_part_255_8, alpha_part_255_9, alpha_part_255_10, alpha_part_255_11, alpha_part_255_12, alpha_part_255_13, alpha_part_255_14, alpha_part_255_15, alpha_part_255_16, alpha_part_255_17, alpha_part_255_18, alpha_part_255_19, alpha_part_255_20, alpha_part_255_21, alpha_part_255_22, alpha_part_255_23, alpha_part_255_24, alpha_part_255_25, alpha_part_255_26]
  decide +kernel

theorem alpha_part_256_0 : alphaPart 256 0 = 82202722808417931166215 := by decide +kernel
theorem alpha_part_256_1 : alphaPart 256 1 = 96925274799162549055530 := by decide +kernel
theorem alpha_part_256_2 : alphaPart 256 2 = 103932457059146568028114 := by decide +kernel
theorem alpha_part_256_3 : alphaPart 256 3 = 75550127530098464644000 := by decide +kernel
theorem alpha_part_256_4 : alphaPart 256 4 = 79483004534821146404480 := by decide +kernel
theorem alpha_part_256_5 : alphaPart 256 5 = 67367848655830350787233 := by decide +kernel
theorem alpha_part_256_6 : alphaPart 256 6 = 91823364176972315486160 := by decide +kernel
theorem alpha_part_256_7 : alphaPart 256 7 = 95962059411453892864567 := by decide +kernel
theorem alpha_part_256_8 : alphaPart 256 8 = 90379468767020293807313 := by decide +kernel
theorem alpha_part_256_9 : alphaPart 256 9 = 57289608013946997199036 := by decide +kernel
theorem alpha_part_256_10 : alphaPart 256 10 = 80370479570529672514001 := by decide +kernel
theorem alpha_part_256_11 : alphaPart 256 11 = 80286236026342060232564 := by decide +kernel
theorem alpha_part_256_12 : alphaPart 256 12 = 79113409302338789825470 := by decide +kernel
theorem alpha_part_256_13 : alphaPart 256 13 = 85445064104011950319785 := by decide +kernel
theorem alpha_part_256_14 : alphaPart 256 14 = 66712726208243209989485 := by decide +kernel
theorem alpha_part_256_15 : alphaPart 256 15 = 65369336467759414508344 := by decide +kernel
theorem alpha_part_256_16 : alphaPart 256 16 = 91634612250750099119224 := by decide +kernel
theorem alpha_part_256_17 : alphaPart 256 17 = 98000050304513683441765 := by decide +kernel
theorem alpha_part_256_18 : alphaPart 256 18 = 105402069126658575913166 := by decide +kernel
theorem alpha_part_256_19 : alphaPart 256 19 = 96644915628662897801447 := by decide +kernel
theorem alpha_part_256_20 : alphaPart 256 20 = 82276160597244858289470 := by decide +kernel
theorem alpha_part_256_21 : alphaPart 256 21 = 77894015111471789982551 := by decide +kernel
theorem alpha_part_256_22 : alphaPart 256 22 = 64529705931610156434868 := by decide +kernel
theorem alpha_part_256_23 : alphaPart 256 23 = 70760326337894069746088 := by decide +kernel
theorem alpha_part_256_24 : alphaPart 256 24 = 87800648513221704376104 := by decide +kernel
theorem alpha_part_256_25 : alphaPart 256 25 = 77326612573485290377394 := by decide +kernel
theorem alpha_part_256_26 : alphaPart 256 26 = 96253419233039714833034 := by decide +kernel

theorem alpha_row_256 : alphaRow 256 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_256_0, alpha_part_256_1, alpha_part_256_2, alpha_part_256_3, alpha_part_256_4, alpha_part_256_5, alpha_part_256_6, alpha_part_256_7, alpha_part_256_8, alpha_part_256_9, alpha_part_256_10, alpha_part_256_11, alpha_part_256_12, alpha_part_256_13, alpha_part_256_14, alpha_part_256_15, alpha_part_256_16, alpha_part_256_17, alpha_part_256_18, alpha_part_256_19, alpha_part_256_20, alpha_part_256_21, alpha_part_256_22, alpha_part_256_23, alpha_part_256_24, alpha_part_256_25, alpha_part_256_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
