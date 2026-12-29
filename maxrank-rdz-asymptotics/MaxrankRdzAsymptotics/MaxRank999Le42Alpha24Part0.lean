module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_384_0 : alphaPart 384 0 = 8982153970834056150259594 := by decide +kernel
theorem alpha_part_384_1 : alphaPart 384 1 = 6408189201931575279424418 := by decide +kernel
theorem alpha_part_384_2 : alphaPart 384 2 = 8846512549110409891641769 := by decide +kernel
theorem alpha_part_384_3 : alphaPart 384 3 = 8037073647666407745337045 := by decide +kernel
theorem alpha_part_384_4 : alphaPart 384 4 = 8742587613903442685548816 := by decide +kernel
theorem alpha_part_384_5 : alphaPart 384 5 = 7673547797696687696455984 := by decide +kernel
theorem alpha_part_384_6 : alphaPart 384 6 = 8284797883834198056406755 := by decide +kernel
theorem alpha_part_384_7 : alphaPart 384 7 = 9449043439035780197582030 := by decide +kernel
theorem alpha_part_384_8 : alphaPart 384 8 = 7458460508698972779399174 := by decide +kernel
theorem alpha_part_384_9 : alphaPart 384 9 = 6864560624263676185233456 := by decide +kernel
theorem alpha_part_384_10 : alphaPart 384 10 = 8728282299188539170545438 := by decide +kernel
theorem alpha_part_384_11 : alphaPart 384 11 = 7681838973721576644050973 := by decide +kernel
theorem alpha_part_384_12 : alphaPart 384 12 = 9350893121975090569872630 := by decide +kernel
theorem alpha_part_384_13 : alphaPart 384 13 = 6922903210748470656461706 := by decide +kernel
theorem alpha_part_384_14 : alphaPart 384 14 = 9396144339754205191382399 := by decide +kernel
theorem alpha_part_384_15 : alphaPart 384 15 = 10126618333134429168966025 := by decide +kernel
theorem alpha_part_384_16 : alphaPart 384 16 = 9652004244828720844362251 := by decide +kernel
theorem alpha_part_384_17 : alphaPart 384 17 = 7839369740784666774996325 := by decide +kernel
theorem alpha_part_384_18 : alphaPart 384 18 = 7931592021190771573650684 := by decide +kernel
theorem alpha_part_384_19 : alphaPart 384 19 = 6524517359210155124405444 := by decide +kernel
theorem alpha_part_384_20 : alphaPart 384 20 = 8507042123999017113974040 := by decide +kernel
theorem alpha_part_384_21 : alphaPart 384 21 = 10311803462111370174260747 := by decide +kernel
theorem alpha_part_384_22 : alphaPart 384 22 = 7985001017989969350452447 := by decide +kernel
theorem alpha_part_384_23 : alphaPart 384 23 = 6628857162736699259054404 := by decide +kernel
theorem alpha_part_384_24 : alphaPart 384 24 = 9232450938991093072079040 := by decide +kernel
theorem alpha_part_384_25 : alphaPart 384 25 = 8029538957235695359703756 := by decide +kernel
theorem alpha_part_384_26 : alphaPart 384 26 = 11193507400628141409857607 := by decide +kernel

theorem alpha_row_384 : alphaRow 384 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_384_0, alpha_part_384_1, alpha_part_384_2, alpha_part_384_3, alpha_part_384_4, alpha_part_384_5, alpha_part_384_6, alpha_part_384_7, alpha_part_384_8, alpha_part_384_9, alpha_part_384_10, alpha_part_384_11, alpha_part_384_12, alpha_part_384_13, alpha_part_384_14, alpha_part_384_15, alpha_part_384_16, alpha_part_384_17, alpha_part_384_18, alpha_part_384_19, alpha_part_384_20, alpha_part_384_21, alpha_part_384_22, alpha_part_384_23, alpha_part_384_24, alpha_part_384_25, alpha_part_384_26]
  decide +kernel

theorem alpha_part_385_0 : alphaPart 385 0 = 9621176633053071646007911 := by decide +kernel
theorem alpha_part_385_1 : alphaPart 385 1 = 10113159960889192692920700 := by decide +kernel
theorem alpha_part_385_2 : alphaPart 385 2 = 10466644522153145683036627 := by decide +kernel
theorem alpha_part_385_3 : alphaPart 385 3 = 9599198449290682800405383 := by decide +kernel
theorem alpha_part_385_4 : alphaPart 385 4 = 9924237634791006247843182 := by decide +kernel
theorem alpha_part_385_5 : alphaPart 385 5 = 9886515569846768385332070 := by decide +kernel
theorem alpha_part_385_6 : alphaPart 385 6 = 8909821296685245764138774 := by decide +kernel
theorem alpha_part_385_7 : alphaPart 385 7 = 7880411713253716021749973 := by decide +kernel
theorem alpha_part_385_8 : alphaPart 385 8 = 9389467303479654631028480 := by decide +kernel
theorem alpha_part_385_9 : alphaPart 385 9 = 9439261121272931061495317 := by decide +kernel
theorem alpha_part_385_10 : alphaPart 385 10 = 10548247360964756992588075 := by decide +kernel
theorem alpha_part_385_11 : alphaPart 385 11 = 9406739134147919038659368 := by decide +kernel
theorem alpha_part_385_12 : alphaPart 385 12 = 7793732819184201803541009 := by decide +kernel
theorem alpha_part_385_13 : alphaPart 385 13 = 8505577793955768472099099 := by decide +kernel
theorem alpha_part_385_14 : alphaPart 385 14 = 11236449542388018586138363 := by decide +kernel
theorem alpha_part_385_15 : alphaPart 385 15 = 10110510442920530002372958 := by decide +kernel
theorem alpha_part_385_16 : alphaPart 385 16 = 6353247399966294095415632 := by decide +kernel
theorem alpha_part_385_17 : alphaPart 385 17 = 7723284890856056755697947 := by decide +kernel
theorem alpha_part_385_18 : alphaPart 385 18 = 12319674552237805400178756 := by decide +kernel
theorem alpha_part_385_19 : alphaPart 385 19 = 10391099581880826234182036 := by decide +kernel
theorem alpha_part_385_20 : alphaPart 385 20 = 8812484479364773616061529 := by decide +kernel
theorem alpha_part_385_21 : alphaPart 385 21 = 10183576474094188832594695 := by decide +kernel
theorem alpha_part_385_22 : alphaPart 385 22 = 10650752412247305063117884 := by decide +kernel
theorem alpha_part_385_23 : alphaPart 385 23 = 8767612203055465190876283 := by decide +kernel
theorem alpha_part_385_24 : alphaPart 385 24 = 8211059364562091297678302 := by decide +kernel
theorem alpha_part_385_25 : alphaPart 385 25 = 8774938960223681858276441 := by decide +kernel
theorem alpha_part_385_26 : alphaPart 385 26 = 7063955557117875773794754 := by decide +kernel

theorem alpha_row_385 : alphaRow 385 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_385_0, alpha_part_385_1, alpha_part_385_2, alpha_part_385_3, alpha_part_385_4, alpha_part_385_5, alpha_part_385_6, alpha_part_385_7, alpha_part_385_8, alpha_part_385_9, alpha_part_385_10, alpha_part_385_11, alpha_part_385_12, alpha_part_385_13, alpha_part_385_14, alpha_part_385_15, alpha_part_385_16, alpha_part_385_17, alpha_part_385_18, alpha_part_385_19, alpha_part_385_20, alpha_part_385_21, alpha_part_385_22, alpha_part_385_23, alpha_part_385_24, alpha_part_385_25, alpha_part_385_26]
  decide +kernel

theorem alpha_part_386_0 : alphaPart 386 0 = 6594224604619606238802253 := by decide +kernel
theorem alpha_part_386_1 : alphaPart 386 1 = 7901480928051954207944535 := by decide +kernel
theorem alpha_part_386_2 : alphaPart 386 2 = 8661429903774632620876008 := by decide +kernel
theorem alpha_part_386_3 : alphaPart 386 3 = 6387572746166193130822741 := by decide +kernel
theorem alpha_part_386_4 : alphaPart 386 4 = 8879055741363321999258844 := by decide +kernel
theorem alpha_part_386_5 : alphaPart 386 5 = 7922823693518389772853168 := by decide +kernel
theorem alpha_part_386_6 : alphaPart 386 6 = 6082759914824853231236321 := by decide +kernel
theorem alpha_part_386_7 : alphaPart 386 7 = 7133617525083854174777236 := by decide +kernel
theorem alpha_part_386_8 : alphaPart 386 8 = 8317810534539931045528038 := by decide +kernel
theorem alpha_part_386_9 : alphaPart 386 9 = 10521122023883821189870521 := by decide +kernel
theorem alpha_part_386_10 : alphaPart 386 10 = 9531094062453447321223170 := by decide +kernel
theorem alpha_part_386_11 : alphaPart 386 11 = 9186615499992553128743585 := by decide +kernel
theorem alpha_part_386_12 : alphaPart 386 12 = 8460535587694779678009871 := by decide +kernel
theorem alpha_part_386_13 : alphaPart 386 13 = 7552025729140061822065091 := by decide +kernel
theorem alpha_part_386_14 : alphaPart 386 14 = 10059955907963526747198052 := by decide +kernel
theorem alpha_part_386_15 : alphaPart 386 15 = 6740638745545697933018749 := by decide +kernel
theorem alpha_part_386_16 : alphaPart 386 16 = 7940471779762459209577449 := by decide +kernel
theorem alpha_part_386_17 : alphaPart 386 17 = 8789720618718999271734403 := by decide +kernel
theorem alpha_part_386_18 : alphaPart 386 18 = 10125708302720795007132141 := by decide +kernel
theorem alpha_part_386_19 : alphaPart 386 19 = 8214672210001531187675119 := by decide +kernel
theorem alpha_part_386_20 : alphaPart 386 20 = 8357404790386703514665637 := by decide +kernel
theorem alpha_part_386_21 : alphaPart 386 21 = 7025515941857873465429318 := by decide +kernel
theorem alpha_part_386_22 : alphaPart 386 22 = 7379989585384173160290106 := by decide +kernel
theorem alpha_part_386_23 : alphaPart 386 23 = 7937844380802400465489978 := by decide +kernel
theorem alpha_part_386_24 : alphaPart 386 24 = 8212057858697281214713471 := by decide +kernel
theorem alpha_part_386_25 : alphaPart 386 25 = 6697399903731715324493633 := by decide +kernel
theorem alpha_part_386_26 : alphaPart 386 26 = 8881216908284727452407821 := by decide +kernel

theorem alpha_row_386 : alphaRow 386 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_386_0, alpha_part_386_1, alpha_part_386_2, alpha_part_386_3, alpha_part_386_4, alpha_part_386_5, alpha_part_386_6, alpha_part_386_7, alpha_part_386_8, alpha_part_386_9, alpha_part_386_10, alpha_part_386_11, alpha_part_386_12, alpha_part_386_13, alpha_part_386_14, alpha_part_386_15, alpha_part_386_16, alpha_part_386_17, alpha_part_386_18, alpha_part_386_19, alpha_part_386_20, alpha_part_386_21, alpha_part_386_22, alpha_part_386_23, alpha_part_386_24, alpha_part_386_25, alpha_part_386_26]
  decide +kernel

theorem alpha_part_387_0 : alphaPart 387 0 = 6087790109360555719431461 := by decide +kernel
theorem alpha_part_387_1 : alphaPart 387 1 = 6222857389832101847222903 := by decide +kernel
theorem alpha_part_387_2 : alphaPart 387 2 = 6748321089438360483713825 := by decide +kernel
theorem alpha_part_387_3 : alphaPart 387 3 = 8147091336218160848064492 := by decide +kernel
theorem alpha_part_387_4 : alphaPart 387 4 = 5843437361085318640998596 := by decide +kernel
theorem alpha_part_387_5 : alphaPart 387 5 = 6382973822371875113180438 := by decide +kernel
theorem alpha_part_387_6 : alphaPart 387 6 = 6718893899819782772672749 := by decide +kernel
theorem alpha_part_387_7 : alphaPart 387 7 = 7160808025599319170571670 := by decide +kernel
theorem alpha_part_387_8 : alphaPart 387 8 = 7667637578604493866181784 := by decide +kernel
theorem alpha_part_387_9 : alphaPart 387 9 = 9888338650763648258079685 := by decide +kernel
theorem alpha_part_387_10 : alphaPart 387 10 = 5897713222709722073688415 := by decide +kernel
theorem alpha_part_387_11 : alphaPart 387 11 = 7081976094145965542525529 := by decide +kernel
theorem alpha_part_387_12 : alphaPart 387 12 = 6545753614975453477407531 := by decide +kernel
theorem alpha_part_387_13 : alphaPart 387 13 = 5862858063851601254207141 := by decide +kernel
theorem alpha_part_387_14 : alphaPart 387 14 = 6273811994936546693120246 := by decide +kernel
theorem alpha_part_387_15 : alphaPart 387 15 = 6346692739848066330702856 := by decide +kernel
theorem alpha_part_387_16 : alphaPart 387 16 = 6689969183755266257214198 := by decide +kernel
theorem alpha_part_387_17 : alphaPart 387 17 = 8189868337893217504330523 := by decide +kernel
theorem alpha_part_387_18 : alphaPart 387 18 = 5843073920131794241642728 := by decide +kernel
theorem alpha_part_387_19 : alphaPart 387 19 = 5863283237481662307430870 := by decide +kernel
theorem alpha_part_387_20 : alphaPart 387 20 = 5587079741378478142959047 := by decide +kernel
theorem alpha_part_387_21 : alphaPart 387 21 = 6231631747331168575103423 := by decide +kernel
theorem alpha_part_387_22 : alphaPart 387 22 = 6853988537506626488552416 := by decide +kernel
theorem alpha_part_387_23 : alphaPart 387 23 = 7129523274397281640077100 := by decide +kernel
theorem alpha_part_387_24 : alphaPart 387 24 = 5096206840664323313345562 := by decide +kernel
theorem alpha_part_387_25 : alphaPart 387 25 = 6900704682914295479155945 := by decide +kernel
theorem alpha_part_387_26 : alphaPart 387 26 = 5890578450602283968657182 := by decide +kernel

theorem alpha_row_387 : alphaRow 387 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_387_0, alpha_part_387_1, alpha_part_387_2, alpha_part_387_3, alpha_part_387_4, alpha_part_387_5, alpha_part_387_6, alpha_part_387_7, alpha_part_387_8, alpha_part_387_9, alpha_part_387_10, alpha_part_387_11, alpha_part_387_12, alpha_part_387_13, alpha_part_387_14, alpha_part_387_15, alpha_part_387_16, alpha_part_387_17, alpha_part_387_18, alpha_part_387_19, alpha_part_387_20, alpha_part_387_21, alpha_part_387_22, alpha_part_387_23, alpha_part_387_24, alpha_part_387_25, alpha_part_387_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
