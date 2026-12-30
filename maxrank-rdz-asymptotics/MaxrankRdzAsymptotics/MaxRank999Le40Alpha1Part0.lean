module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_27_0 : alphaPart 27 0 = 71211864441223728250468 := by decide +kernel
theorem alpha_part_27_1 : alphaPart 27 1 = 64127881901688650869708 := by decide +kernel
theorem alpha_part_27_2 : alphaPart 27 2 = 56098363628155289733262 := by decide +kernel
theorem alpha_part_27_3 : alphaPart 27 3 = 60639443897510118001561 := by decide +kernel
theorem alpha_part_27_4 : alphaPart 27 4 = 73998788335355700461156 := by decide +kernel
theorem alpha_part_27_5 : alphaPart 27 5 = 72072931198605510462724 := by decide +kernel
theorem alpha_part_27_6 : alphaPart 27 6 = 66550733700326955153310 := by decide +kernel
theorem alpha_part_27_7 : alphaPart 27 7 = 54297916465141943637018 := by decide +kernel
theorem alpha_part_27_8 : alphaPart 27 8 = 55615258367701457164504 := by decide +kernel
theorem alpha_part_27_9 : alphaPart 27 9 = 60007512212756923799467 := by decide +kernel
theorem alpha_part_27_10 : alphaPart 27 10 = 71181694316304547146995 := by decide +kernel
theorem alpha_part_27_11 : alphaPart 27 11 = 46248249289398623462788 := by decide +kernel
theorem alpha_part_27_12 : alphaPart 27 12 = 80045393764014510815996 := by decide +kernel
theorem alpha_part_27_13 : alphaPart 27 13 = 59668442918111790176207 := by decide +kernel
theorem alpha_part_27_14 : alphaPart 27 14 = 78670795460680399689332 := by decide +kernel
theorem alpha_part_27_15 : alphaPart 27 15 = 83147188984352763895394 := by decide +kernel
theorem alpha_part_27_16 : alphaPart 27 16 = 70806311204512314935274 := by decide +kernel
theorem alpha_part_27_17 : alphaPart 27 17 = 77477064049619488570917 := by decide +kernel
theorem alpha_part_27_18 : alphaPart 27 18 = 87309711195542658526480 := by decide +kernel
theorem alpha_part_27_19 : alphaPart 27 19 = 68975952681295037601753 := by decide +kernel
theorem alpha_part_27_20 : alphaPart 27 20 = 55123419129815699216332 := by decide +kernel
theorem alpha_part_27_21 : alphaPart 27 21 = 69859438537740732264217 := by decide +kernel
theorem alpha_part_27_22 : alphaPart 27 22 = 57706096884783111156393 := by decide +kernel
theorem alpha_part_27_23 : alphaPart 27 23 = 79025163524775311307092 := by decide +kernel
theorem alpha_part_27_24 : alphaPart 27 24 = 80652017203431142035050 := by decide +kernel
theorem alpha_part_27_25 : alphaPart 27 25 = 77024372712511086214252 := by decide +kernel
theorem alpha_part_27_26 : alphaPart 27 26 = 73019298650902316931849 := by decide +kernel

theorem alpha_row_27 : alphaRow 27 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_27_0, alpha_part_27_1, alpha_part_27_2, alpha_part_27_3, alpha_part_27_4, alpha_part_27_5, alpha_part_27_6, alpha_part_27_7, alpha_part_27_8, alpha_part_27_9, alpha_part_27_10, alpha_part_27_11, alpha_part_27_12, alpha_part_27_13, alpha_part_27_14, alpha_part_27_15, alpha_part_27_16, alpha_part_27_17, alpha_part_27_18, alpha_part_27_19, alpha_part_27_20, alpha_part_27_21, alpha_part_27_22, alpha_part_27_23, alpha_part_27_24, alpha_part_27_25, alpha_part_27_26]
  decide +kernel

theorem alpha_part_28_0 : alphaPart 28 0 = 80835126185688857172168 := by decide +kernel
theorem alpha_part_28_1 : alphaPart 28 1 = 74943905832269439828151 := by decide +kernel
theorem alpha_part_28_2 : alphaPart 28 2 = 67879779341114815060387 := by decide +kernel
theorem alpha_part_28_3 : alphaPart 28 3 = 65253511471194402619243 := by decide +kernel
theorem alpha_part_28_4 : alphaPart 28 4 = 65105236593757722252231 := by decide +kernel
theorem alpha_part_28_5 : alphaPart 28 5 = 62275399064969560463384 := by decide +kernel
theorem alpha_part_28_6 : alphaPart 28 6 = 65964743607241848097197 := by decide +kernel
theorem alpha_part_28_7 : alphaPart 28 7 = 80269352463402784966997 := by decide +kernel
theorem alpha_part_28_8 : alphaPart 28 8 = 81134757002349418300920 := by decide +kernel
theorem alpha_part_28_9 : alphaPart 28 9 = 84613447766016588454706 := by decide +kernel
theorem alpha_part_28_10 : alphaPart 28 10 = 52612456051421259121453 := by decide +kernel
theorem alpha_part_28_11 : alphaPart 28 11 = 87300054386735128818205 := by decide +kernel
theorem alpha_part_28_12 : alphaPart 28 12 = 88274730596825868726158 := by decide +kernel
theorem alpha_part_28_13 : alphaPart 28 13 = 61012701875406264017249 := by decide +kernel
theorem alpha_part_28_14 : alphaPart 28 14 = 59314936673475307823405 := by decide +kernel
theorem alpha_part_28_15 : alphaPart 28 15 = 74999777049803647420661 := by decide +kernel
theorem alpha_part_28_16 : alphaPart 28 16 = 64803933985344863189570 := by decide +kernel
theorem alpha_part_28_17 : alphaPart 28 17 = 73439846231180013328691 := by decide +kernel
theorem alpha_part_28_18 : alphaPart 28 18 = 64157579977191353449105 := by decide +kernel
theorem alpha_part_28_19 : alphaPart 28 19 = 71135999497378353365686 := by decide +kernel
theorem alpha_part_28_20 : alphaPart 28 20 = 66014258620375393199240 := by decide +kernel
theorem alpha_part_28_21 : alphaPart 28 21 = 57113353502328611155106 := by decide +kernel
theorem alpha_part_28_22 : alphaPart 28 22 = 67676805385649907880777 := by decide +kernel
theorem alpha_part_28_23 : alphaPart 28 23 = 81884958294889786139951 := by decide +kernel
theorem alpha_part_28_24 : alphaPart 28 24 = 59690514506628804062940 := by decide +kernel
theorem alpha_part_28_25 : alphaPart 28 25 = 79343313915039402582593 := by decide +kernel
theorem alpha_part_28_26 : alphaPart 28 26 = 87329386048366938882525 := by decide +kernel

theorem alpha_row_28 : alphaRow 28 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_28_0, alpha_part_28_1, alpha_part_28_2, alpha_part_28_3, alpha_part_28_4, alpha_part_28_5, alpha_part_28_6, alpha_part_28_7, alpha_part_28_8, alpha_part_28_9, alpha_part_28_10, alpha_part_28_11, alpha_part_28_12, alpha_part_28_13, alpha_part_28_14, alpha_part_28_15, alpha_part_28_16, alpha_part_28_17, alpha_part_28_18, alpha_part_28_19, alpha_part_28_20, alpha_part_28_21, alpha_part_28_22, alpha_part_28_23, alpha_part_28_24, alpha_part_28_25, alpha_part_28_26]
  decide +kernel

theorem alpha_part_29_0 : alphaPart 29 0 = 61174703780540813832752 := by decide +kernel
theorem alpha_part_29_1 : alphaPart 29 1 = 63737851536670940472535 := by decide +kernel
theorem alpha_part_29_2 : alphaPart 29 2 = 76134384279597498466765 := by decide +kernel
theorem alpha_part_29_3 : alphaPart 29 3 = 91536871034358071198431 := by decide +kernel
theorem alpha_part_29_4 : alphaPart 29 4 = 64965889050638357350884 := by decide +kernel
theorem alpha_part_29_5 : alphaPart 29 5 = 95285406076590082655548 := by decide +kernel
theorem alpha_part_29_6 : alphaPart 29 6 = 71625460517270273092634 := by decide +kernel
theorem alpha_part_29_7 : alphaPart 29 7 = 68229797609471680163392 := by decide +kernel
theorem alpha_part_29_8 : alphaPart 29 8 = 84561220777036112296712 := by decide +kernel
theorem alpha_part_29_9 : alphaPart 29 9 = 79819552753684682108463 := by decide +kernel
theorem alpha_part_29_10 : alphaPart 29 10 = 55190400255024469194528 := by decide +kernel
theorem alpha_part_29_11 : alphaPart 29 11 = 82333582129778788491519 := by decide +kernel
theorem alpha_part_29_12 : alphaPart 29 12 = 66371676648791740281177 := by decide +kernel
theorem alpha_part_29_13 : alphaPart 29 13 = 95914625515924351747331 := by decide +kernel
theorem alpha_part_29_14 : alphaPart 29 14 = 69498666401277845064852 := by decide +kernel
theorem alpha_part_29_15 : alphaPart 29 15 = 95742590104663019460683 := by decide +kernel
theorem alpha_part_29_16 : alphaPart 29 16 = 71220788188624076223403 := by decide +kernel
theorem alpha_part_29_17 : alphaPart 29 17 = 66202536026974616085343 := by decide +kernel
theorem alpha_part_29_18 : alphaPart 29 18 = 69291026065759181436138 := by decide +kernel
theorem alpha_part_29_19 : alphaPart 29 19 = 72239891795481318557772 := by decide +kernel
theorem alpha_part_29_20 : alphaPart 29 20 = 98317221970328555962509 := by decide +kernel
theorem alpha_part_29_21 : alphaPart 29 21 = 71206414500002167509870 := by decide +kernel
theorem alpha_part_29_22 : alphaPart 29 22 = 98925305167406809817040 := by decide +kernel
theorem alpha_part_29_23 : alphaPart 29 23 = 59170708169206203600375 := by decide +kernel
theorem alpha_part_29_24 : alphaPart 29 24 = 74769216831803278393130 := by decide +kernel
theorem alpha_part_29_25 : alphaPart 29 25 = 81989705675598379503462 := by decide +kernel
theorem alpha_part_29_26 : alphaPart 29 26 = 82796134315626819774793 := by decide +kernel

theorem alpha_row_29 : alphaRow 29 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_29_0, alpha_part_29_1, alpha_part_29_2, alpha_part_29_3, alpha_part_29_4, alpha_part_29_5, alpha_part_29_6, alpha_part_29_7, alpha_part_29_8, alpha_part_29_9, alpha_part_29_10, alpha_part_29_11, alpha_part_29_12, alpha_part_29_13, alpha_part_29_14, alpha_part_29_15, alpha_part_29_16, alpha_part_29_17, alpha_part_29_18, alpha_part_29_19, alpha_part_29_20, alpha_part_29_21, alpha_part_29_22, alpha_part_29_23, alpha_part_29_24, alpha_part_29_25, alpha_part_29_26]
  decide +kernel

theorem alpha_part_30_0 : alphaPart 30 0 = 84061908625564328886525 := by decide +kernel
theorem alpha_part_30_1 : alphaPart 30 1 = 86445088742826438107300 := by decide +kernel
theorem alpha_part_30_2 : alphaPart 30 2 = 85470765636341129079070 := by decide +kernel
theorem alpha_part_30_3 : alphaPart 30 3 = 71407346134552323503636 := by decide +kernel
theorem alpha_part_30_4 : alphaPart 30 4 = 77244763153534514384352 := by decide +kernel
theorem alpha_part_30_5 : alphaPart 30 5 = 81276745312277757282895 := by decide +kernel
theorem alpha_part_30_6 : alphaPart 30 6 = 69583521281314624229989 := by decide +kernel
theorem alpha_part_30_7 : alphaPart 30 7 = 89501217004025817250209 := by decide +kernel
theorem alpha_part_30_8 : alphaPart 30 8 = 67374558722758087928782 := by decide +kernel
theorem alpha_part_30_9 : alphaPart 30 9 = 74264690834602614184182 := by decide +kernel
theorem alpha_part_30_10 : alphaPart 30 10 = 69986725458622330185729 := by decide +kernel
theorem alpha_part_30_11 : alphaPart 30 11 = 72584686787940986381602 := by decide +kernel
theorem alpha_part_30_12 : alphaPart 30 12 = 77583579625965760666067 := by decide +kernel
theorem alpha_part_30_13 : alphaPart 30 13 = 79299698837127287735666 := by decide +kernel
theorem alpha_part_30_14 : alphaPart 30 14 = 80181486430428803960339 := by decide +kernel
theorem alpha_part_30_15 : alphaPart 30 15 = 68533371480863380448033 := by decide +kernel
theorem alpha_part_30_16 : alphaPart 30 16 = 70663923533366736959111 := by decide +kernel
theorem alpha_part_30_17 : alphaPart 30 17 = 85035057810391341547223 := by decide +kernel
theorem alpha_part_30_18 : alphaPart 30 18 = 81112811188089149742284 := by decide +kernel
theorem alpha_part_30_19 : alphaPart 30 19 = 76677364014101107148488 := by decide +kernel
theorem alpha_part_30_20 : alphaPart 30 20 = 44062461901195448099266 := by decide +kernel
theorem alpha_part_30_21 : alphaPart 30 21 = 85128062092327281364456 := by decide +kernel
theorem alpha_part_30_22 : alphaPart 30 22 = 65239462155006045128500 := by decide +kernel
theorem alpha_part_30_23 : alphaPart 30 23 = 82707109114012329820832 := by decide +kernel
theorem alpha_part_30_24 : alphaPart 30 24 = 73036670707927020934000 := by decide +kernel
theorem alpha_part_30_25 : alphaPart 30 25 = 65591197687232046305921 := by decide +kernel
theorem alpha_part_30_26 : alphaPart 30 26 = 71221769287688669363689 := by decide +kernel

theorem alpha_row_30 : alphaRow 30 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_30_0, alpha_part_30_1, alpha_part_30_2, alpha_part_30_3, alpha_part_30_4, alpha_part_30_5, alpha_part_30_6, alpha_part_30_7, alpha_part_30_8, alpha_part_30_9, alpha_part_30_10, alpha_part_30_11, alpha_part_30_12, alpha_part_30_13, alpha_part_30_14, alpha_part_30_15, alpha_part_30_16, alpha_part_30_17, alpha_part_30_18, alpha_part_30_19, alpha_part_30_20, alpha_part_30_21, alpha_part_30_22, alpha_part_30_23, alpha_part_30_24, alpha_part_30_25, alpha_part_30_26]
  decide +kernel

theorem alpha_part_31_0 : alphaPart 31 0 = 52260862511718693903849 := by decide +kernel
theorem alpha_part_31_1 : alphaPart 31 1 = 66387902223075715807159 := by decide +kernel
theorem alpha_part_31_2 : alphaPart 31 2 = 51379604602901629484913 := by decide +kernel
theorem alpha_part_31_3 : alphaPart 31 3 = 84189631499410912635655 := by decide +kernel
theorem alpha_part_31_4 : alphaPart 31 4 = 66900426200880103657059 := by decide +kernel
theorem alpha_part_31_5 : alphaPart 31 5 = 63381016480500995877573 := by decide +kernel
theorem alpha_part_31_6 : alphaPart 31 6 = 64871517075511304230539 := by decide +kernel
theorem alpha_part_31_7 : alphaPart 31 7 = 75621082060314568266991 := by decide +kernel
theorem alpha_part_31_8 : alphaPart 31 8 = 60093918136422428783059 := by decide +kernel
theorem alpha_part_31_9 : alphaPart 31 9 = 74020553683278748779509 := by decide +kernel
theorem alpha_part_31_10 : alphaPart 31 10 = 76090082540421899014858 := by decide +kernel
theorem alpha_part_31_11 : alphaPart 31 11 = 64964897319688619947579 := by decide +kernel
theorem alpha_part_31_12 : alphaPart 31 12 = 60652060904611960129525 := by decide +kernel
theorem alpha_part_31_13 : alphaPart 31 13 = 70821590329825888506247 := by decide +kernel
theorem alpha_part_31_14 : alphaPart 31 14 = 72564838701057985074748 := by decide +kernel
theorem alpha_part_31_15 : alphaPart 31 15 = 62054632483028420743300 := by decide +kernel
theorem alpha_part_31_16 : alphaPart 31 16 = 70363131737446634251725 := by decide +kernel
theorem alpha_part_31_17 : alphaPart 31 17 = 59235532372963800189481 := by decide +kernel
theorem alpha_part_31_18 : alphaPart 31 18 = 73839227391101417780437 := by decide +kernel
theorem alpha_part_31_19 : alphaPart 31 19 = 68375060683895384805912 := by decide +kernel
theorem alpha_part_31_20 : alphaPart 31 20 = 74332337017415592131597 := by decide +kernel
theorem alpha_part_31_21 : alphaPart 31 21 = 80907771093753459674170 := by decide +kernel
theorem alpha_part_31_22 : alphaPart 31 22 = 64203431473895986044581 := by decide +kernel
theorem alpha_part_31_23 : alphaPart 31 23 = 72206186564602794104571 := by decide +kernel
theorem alpha_part_31_24 : alphaPart 31 24 = 52563885839950394984345 := by decide +kernel
theorem alpha_part_31_25 : alphaPart 31 25 = 71469707000838119359624 := by decide +kernel
theorem alpha_part_31_26 : alphaPart 31 26 = 88472672541297295154550 := by decide +kernel

theorem alpha_row_31 : alphaRow 31 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_31_0, alpha_part_31_1, alpha_part_31_2, alpha_part_31_3, alpha_part_31_4, alpha_part_31_5, alpha_part_31_6, alpha_part_31_7, alpha_part_31_8, alpha_part_31_9, alpha_part_31_10, alpha_part_31_11, alpha_part_31_12, alpha_part_31_13, alpha_part_31_14, alpha_part_31_15, alpha_part_31_16, alpha_part_31_17, alpha_part_31_18, alpha_part_31_19, alpha_part_31_20, alpha_part_31_21, alpha_part_31_22, alpha_part_31_23, alpha_part_31_24, alpha_part_31_25, alpha_part_31_26]
  decide +kernel

theorem alpha_part_32_0 : alphaPart 32 0 = 100951077944727555064531 := by decide +kernel
theorem alpha_part_32_1 : alphaPart 32 1 = 97281108812017020606881 := by decide +kernel
theorem alpha_part_32_2 : alphaPart 32 2 = 75351797056408903123651 := by decide +kernel
theorem alpha_part_32_3 : alphaPart 32 3 = 62065650969703241508897 := by decide +kernel
theorem alpha_part_32_4 : alphaPart 32 4 = 100498136190024135593771 := by decide +kernel
theorem alpha_part_32_5 : alphaPart 32 5 = 78446204594937134821704 := by decide +kernel
theorem alpha_part_32_6 : alphaPart 32 6 = 95308782804098164551486 := by decide +kernel
theorem alpha_part_32_7 : alphaPart 32 7 = 69083517163395242987971 := by decide +kernel
theorem alpha_part_32_8 : alphaPart 32 8 = 96088384762391455425296 := by decide +kernel
theorem alpha_part_32_9 : alphaPart 32 9 = 91811999073385245708568 := by decide +kernel
theorem alpha_part_32_10 : alphaPart 32 10 = 95221887883176249836697 := by decide +kernel
theorem alpha_part_32_11 : alphaPart 32 11 = 77346298672490491414087 := by decide +kernel
theorem alpha_part_32_12 : alphaPart 32 12 = 68425337312908292757127 := by decide +kernel
theorem alpha_part_32_13 : alphaPart 32 13 = 80874927547075275270280 := by decide +kernel
theorem alpha_part_32_14 : alphaPart 32 14 = 85083517424398244490081 := by decide +kernel
theorem alpha_part_32_15 : alphaPart 32 15 = 84373085456195003517839 := by decide +kernel
theorem alpha_part_32_16 : alphaPart 32 16 = 76687296066872363515330 := by decide +kernel
theorem alpha_part_32_17 : alphaPart 32 17 = 65693955643114935145298 := by decide +kernel
theorem alpha_part_32_18 : alphaPart 32 18 = 89015629621336184203700 := by decide +kernel
theorem alpha_part_32_19 : alphaPart 32 19 = 73329621017126363822411 := by decide +kernel
theorem alpha_part_32_20 : alphaPart 32 20 = 76165736468675389554596 := by decide +kernel
theorem alpha_part_32_21 : alphaPart 32 21 = 71985822422889626606659 := by decide +kernel
theorem alpha_part_32_22 : alphaPart 32 22 = 81351207430726113575219 := by decide +kernel
theorem alpha_part_32_23 : alphaPart 32 23 = 79187174045001039430947 := by decide +kernel
theorem alpha_part_32_24 : alphaPart 32 24 = 75765350768236949537353 := by decide +kernel
theorem alpha_part_32_25 : alphaPart 32 25 = 72607391096921816778308 := by decide +kernel
theorem alpha_part_32_26 : alphaPart 32 26 = 104030455647612453169139 := by decide +kernel

theorem alpha_row_32 : alphaRow 32 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_32_0, alpha_part_32_1, alpha_part_32_2, alpha_part_32_3, alpha_part_32_4, alpha_part_32_5, alpha_part_32_6, alpha_part_32_7, alpha_part_32_8, alpha_part_32_9, alpha_part_32_10, alpha_part_32_11, alpha_part_32_12, alpha_part_32_13, alpha_part_32_14, alpha_part_32_15, alpha_part_32_16, alpha_part_32_17, alpha_part_32_18, alpha_part_32_19, alpha_part_32_20, alpha_part_32_21, alpha_part_32_22, alpha_part_32_23, alpha_part_32_24, alpha_part_32_25, alpha_part_32_26]
  decide +kernel

theorem alpha_part_33_0 : alphaPart 33 0 = 76672834352417287081293 := by decide +kernel
theorem alpha_part_33_1 : alphaPart 33 1 = 62548409451916184110701 := by decide +kernel
theorem alpha_part_33_2 : alphaPart 33 2 = 84637254852816897934867 := by decide +kernel
theorem alpha_part_33_3 : alphaPart 33 3 = 66882460788236656722711 := by decide +kernel
theorem alpha_part_33_4 : alphaPart 33 4 = 85988897551883014978476 := by decide +kernel
theorem alpha_part_33_5 : alphaPart 33 5 = 79821080558856439163789 := by decide +kernel
theorem alpha_part_33_6 : alphaPart 33 6 = 72298059148969522326870 := by decide +kernel
theorem alpha_part_33_7 : alphaPart 33 7 = 88275880849640297594044 := by decide +kernel
theorem alpha_part_33_8 : alphaPart 33 8 = 76084516471415695634032 := by decide +kernel
theorem alpha_part_33_9 : alphaPart 33 9 = 73748098221360299667319 := by decide +kernel
theorem alpha_part_33_10 : alphaPart 33 10 = 50909348445162678291519 := by decide +kernel
theorem alpha_part_33_11 : alphaPart 33 11 = 86682839199839379456568 := by decide +kernel
theorem alpha_part_33_12 : alphaPart 33 12 = 62486987872632416374977 := by decide +kernel
theorem alpha_part_33_13 : alphaPart 33 13 = 74963394836768641229497 := by decide +kernel
theorem alpha_part_33_14 : alphaPart 33 14 = 55687430432487599776484 := by decide +kernel
theorem alpha_part_33_15 : alphaPart 33 15 = 61027066126249168513748 := by decide +kernel
theorem alpha_part_33_16 : alphaPart 33 16 = 83743159967230183486436 := by decide +kernel
theorem alpha_part_33_17 : alphaPart 33 17 = 69903500916547749741588 := by decide +kernel
theorem alpha_part_33_18 : alphaPart 33 18 = 69995402855553449735869 := by decide +kernel
theorem alpha_part_33_19 : alphaPart 33 19 = 74664265762337622144188 := by decide +kernel
theorem alpha_part_33_20 : alphaPart 33 20 = 71915956839130837824324 := by decide +kernel
theorem alpha_part_33_21 : alphaPart 33 21 = 65753097088180532769925 := by decide +kernel
theorem alpha_part_33_22 : alphaPart 33 22 = 57283496691185549758012 := by decide +kernel
theorem alpha_part_33_23 : alphaPart 33 23 = 82340573969776292615422 := by decide +kernel
theorem alpha_part_33_24 : alphaPart 33 24 = 76009759533871436179276 := by decide +kernel
theorem alpha_part_33_25 : alphaPart 33 25 = 88796685813903497628786 := by decide +kernel
theorem alpha_part_33_26 : alphaPart 33 26 = 80881992204597221216241 := by decide +kernel

theorem alpha_row_33 : alphaRow 33 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_33_0, alpha_part_33_1, alpha_part_33_2, alpha_part_33_3, alpha_part_33_4, alpha_part_33_5, alpha_part_33_6, alpha_part_33_7, alpha_part_33_8, alpha_part_33_9, alpha_part_33_10, alpha_part_33_11, alpha_part_33_12, alpha_part_33_13, alpha_part_33_14, alpha_part_33_15, alpha_part_33_16, alpha_part_33_17, alpha_part_33_18, alpha_part_33_19, alpha_part_33_20, alpha_part_33_21, alpha_part_33_22, alpha_part_33_23, alpha_part_33_24, alpha_part_33_25, alpha_part_33_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
