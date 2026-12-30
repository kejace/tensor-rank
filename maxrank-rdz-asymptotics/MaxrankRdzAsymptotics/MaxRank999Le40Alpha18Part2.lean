module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_500_0 : alphaPart 500 0 = 62324308646916663089583 := by decide +kernel
theorem alpha_part_500_1 : alphaPart 500 1 = 67335702716884193116226 := by decide +kernel
theorem alpha_part_500_2 : alphaPart 500 2 = 76865060536693622727361 := by decide +kernel
theorem alpha_part_500_3 : alphaPart 500 3 = 62943170564058577545950 := by decide +kernel
theorem alpha_part_500_4 : alphaPart 500 4 = 71997548508917534216876 := by decide +kernel
theorem alpha_part_500_5 : alphaPart 500 5 = 77965538768061729818694 := by decide +kernel
theorem alpha_part_500_6 : alphaPart 500 6 = 73483113402434271960691 := by decide +kernel
theorem alpha_part_500_7 : alphaPart 500 7 = 58144825979715772312677 := by decide +kernel
theorem alpha_part_500_8 : alphaPart 500 8 = 67466407720050183740543 := by decide +kernel
theorem alpha_part_500_9 : alphaPart 500 9 = 69124800691481459694725 := by decide +kernel
theorem alpha_part_500_10 : alphaPart 500 10 = 60198225577336259172872 := by decide +kernel
theorem alpha_part_500_11 : alphaPart 500 11 = 83688791611154478791007 := by decide +kernel
theorem alpha_part_500_12 : alphaPart 500 12 = 66013203302668369643912 := by decide +kernel
theorem alpha_part_500_13 : alphaPart 500 13 = 73195017273683177475761 := by decide +kernel
theorem alpha_part_500_14 : alphaPart 500 14 = 72671529826877457172961 := by decide +kernel
theorem alpha_part_500_15 : alphaPart 500 15 = 85919145301946002746340 := by decide +kernel
theorem alpha_part_500_16 : alphaPart 500 16 = 71858848360390048252163 := by decide +kernel
theorem alpha_part_500_17 : alphaPart 500 17 = 52971668917829567300112 := by decide +kernel
theorem alpha_part_500_18 : alphaPart 500 18 = 63578992742043474941284 := by decide +kernel
theorem alpha_part_500_19 : alphaPart 500 19 = 72529326339300991908307 := by decide +kernel
theorem alpha_part_500_20 : alphaPart 500 20 = 75655631096516071537507 := by decide +kernel
theorem alpha_part_500_21 : alphaPart 500 21 = 60347388421729646253902 := by decide +kernel
theorem alpha_part_500_22 : alphaPart 500 22 = 89011350483145045170313 := by decide +kernel
theorem alpha_part_500_23 : alphaPart 500 23 = 68481881669330620220055 := by decide +kernel
theorem alpha_part_500_24 : alphaPart 500 24 = 67628526146494060683458 := by decide +kernel
theorem alpha_part_500_25 : alphaPart 500 25 = 61968763799234641750347 := by decide +kernel
theorem alpha_part_500_26 : alphaPart 500 26 = 67300143640676503994839 := by decide +kernel

theorem alpha_row_500 : alphaRow 500 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_500_0, alpha_part_500_1, alpha_part_500_2, alpha_part_500_3, alpha_part_500_4, alpha_part_500_5, alpha_part_500_6, alpha_part_500_7, alpha_part_500_8, alpha_part_500_9, alpha_part_500_10, alpha_part_500_11, alpha_part_500_12, alpha_part_500_13, alpha_part_500_14, alpha_part_500_15, alpha_part_500_16, alpha_part_500_17, alpha_part_500_18, alpha_part_500_19, alpha_part_500_20, alpha_part_500_21, alpha_part_500_22, alpha_part_500_23, alpha_part_500_24, alpha_part_500_25, alpha_part_500_26]
  decide +kernel

theorem alpha_part_501_0 : alphaPart 501 0 = 76623522766749787751874 := by decide +kernel
theorem alpha_part_501_1 : alphaPart 501 1 = 69880124756442934054055 := by decide +kernel
theorem alpha_part_501_2 : alphaPart 501 2 = 69509913377732494368436 := by decide +kernel
theorem alpha_part_501_3 : alphaPart 501 3 = 69547535847066190290196 := by decide +kernel
theorem alpha_part_501_4 : alphaPart 501 4 = 75575753748604820766606 := by decide +kernel
theorem alpha_part_501_5 : alphaPart 501 5 = 64103659561042816485998 := by decide +kernel
theorem alpha_part_501_6 : alphaPart 501 6 = 71900116471071595195053 := by decide +kernel
theorem alpha_part_501_7 : alphaPart 501 7 = 86725625067318943426870 := by decide +kernel
theorem alpha_part_501_8 : alphaPart 501 8 = 47877634858672293869382 := by decide +kernel
theorem alpha_part_501_9 : alphaPart 501 9 = 64449365414615188659416 := by decide +kernel
theorem alpha_part_501_10 : alphaPart 501 10 = 61697167216704222065823 := by decide +kernel
theorem alpha_part_501_11 : alphaPart 501 11 = 76412972415419883488809 := by decide +kernel
theorem alpha_part_501_12 : alphaPart 501 12 = 51165598442736290950839 := by decide +kernel
theorem alpha_part_501_13 : alphaPart 501 13 = 75306069242665120311247 := by decide +kernel
theorem alpha_part_501_14 : alphaPart 501 14 = 89670254013452006444612 := by decide +kernel
theorem alpha_part_501_15 : alphaPart 501 15 = 58583526728611955127364 := by decide +kernel
theorem alpha_part_501_16 : alphaPart 501 16 = 62676526177627228528833 := by decide +kernel
theorem alpha_part_501_17 : alphaPart 501 17 = 75685527680057020113224 := by decide +kernel
theorem alpha_part_501_18 : alphaPart 501 18 = 91764996198852066599706 := by decide +kernel
theorem alpha_part_501_19 : alphaPart 501 19 = 64485116785036362515813 := by decide +kernel
theorem alpha_part_501_20 : alphaPart 501 20 = 84586307330320348362714 := by decide +kernel
theorem alpha_part_501_21 : alphaPart 501 21 = 70573335568492481287552 := by decide +kernel
theorem alpha_part_501_22 : alphaPart 501 22 = 62014933594820675292730 := by decide +kernel
theorem alpha_part_501_23 : alphaPart 501 23 = 67868334699752939685936 := by decide +kernel
theorem alpha_part_501_24 : alphaPart 501 24 = 69279137284176866653939 := by decide +kernel
theorem alpha_part_501_25 : alphaPart 501 25 = 72196907295953082359410 := by decide +kernel
theorem alpha_part_501_26 : alphaPart 501 26 = 63785157188839935258586 := by decide +kernel

theorem alpha_row_501 : alphaRow 501 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_501_0, alpha_part_501_1, alpha_part_501_2, alpha_part_501_3, alpha_part_501_4, alpha_part_501_5, alpha_part_501_6, alpha_part_501_7, alpha_part_501_8, alpha_part_501_9, alpha_part_501_10, alpha_part_501_11, alpha_part_501_12, alpha_part_501_13, alpha_part_501_14, alpha_part_501_15, alpha_part_501_16, alpha_part_501_17, alpha_part_501_18, alpha_part_501_19, alpha_part_501_20, alpha_part_501_21, alpha_part_501_22, alpha_part_501_23, alpha_part_501_24, alpha_part_501_25, alpha_part_501_26]
  decide +kernel

theorem alpha_part_502_0 : alphaPart 502 0 = 83271166687042967678988 := by decide +kernel
theorem alpha_part_502_1 : alphaPart 502 1 = 65793857927242821487095 := by decide +kernel
theorem alpha_part_502_2 : alphaPart 502 2 = 62868583012270837652204 := by decide +kernel
theorem alpha_part_502_3 : alphaPart 502 3 = 78451839836517107005836 := by decide +kernel
theorem alpha_part_502_4 : alphaPart 502 4 = 69766588350583405537771 := by decide +kernel
theorem alpha_part_502_5 : alphaPart 502 5 = 56262209032271608126469 := by decide +kernel
theorem alpha_part_502_6 : alphaPart 502 6 = 66073447403628399414680 := by decide +kernel
theorem alpha_part_502_7 : alphaPart 502 7 = 75786380371465163837634 := by decide +kernel
theorem alpha_part_502_8 : alphaPart 502 8 = 71219023014186996544904 := by decide +kernel
theorem alpha_part_502_9 : alphaPart 502 9 = 78194648239917697157896 := by decide +kernel
theorem alpha_part_502_10 : alphaPart 502 10 = 57707965330389381783883 := by decide +kernel
theorem alpha_part_502_11 : alphaPart 502 11 = 78787789573029702805564 := by decide +kernel
theorem alpha_part_502_12 : alphaPart 502 12 = 67562126524869159115123 := by decide +kernel
theorem alpha_part_502_13 : alphaPart 502 13 = 59867909076631775301000 := by decide +kernel
theorem alpha_part_502_14 : alphaPart 502 14 = 81323896968853094564760 := by decide +kernel
theorem alpha_part_502_15 : alphaPart 502 15 = 85326977409466245779920 := by decide +kernel
theorem alpha_part_502_16 : alphaPart 502 16 = 80072292770825829305614 := by decide +kernel
theorem alpha_part_502_17 : alphaPart 502 17 = 93840278578583429421424 := by decide +kernel
theorem alpha_part_502_18 : alphaPart 502 18 = 70476902469493705252738 := by decide +kernel
theorem alpha_part_502_19 : alphaPart 502 19 = 86447814075157017763438 := by decide +kernel
theorem alpha_part_502_20 : alphaPart 502 20 = 94878388782615899518938 := by decide +kernel
theorem alpha_part_502_21 : alphaPart 502 21 = 63639453187104313833117 := by decide +kernel
theorem alpha_part_502_22 : alphaPart 502 22 = 87919748295468615874894 := by decide +kernel
theorem alpha_part_502_23 : alphaPart 502 23 = 86353880765358022036885 := by decide +kernel
theorem alpha_part_502_24 : alphaPart 502 24 = 74616285125629132374864 := by decide +kernel
theorem alpha_part_502_25 : alphaPart 502 25 = 66488292042481240445930 := by decide +kernel
theorem alpha_part_502_26 : alphaPart 502 26 = 80141500972881062264870 := by decide +kernel

theorem alpha_row_502 : alphaRow 502 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_502_0, alpha_part_502_1, alpha_part_502_2, alpha_part_502_3, alpha_part_502_4, alpha_part_502_5, alpha_part_502_6, alpha_part_502_7, alpha_part_502_8, alpha_part_502_9, alpha_part_502_10, alpha_part_502_11, alpha_part_502_12, alpha_part_502_13, alpha_part_502_14, alpha_part_502_15, alpha_part_502_16, alpha_part_502_17, alpha_part_502_18, alpha_part_502_19, alpha_part_502_20, alpha_part_502_21, alpha_part_502_22, alpha_part_502_23, alpha_part_502_24, alpha_part_502_25, alpha_part_502_26]
  decide +kernel

theorem alpha_part_503_0 : alphaPart 503 0 = 77928953184746840568948 := by decide +kernel
theorem alpha_part_503_1 : alphaPart 503 1 = 82562151784918862463083 := by decide +kernel
theorem alpha_part_503_2 : alphaPart 503 2 = 70481969354161234658448 := by decide +kernel
theorem alpha_part_503_3 : alphaPart 503 3 = 73378963498335114830853 := by decide +kernel
theorem alpha_part_503_4 : alphaPart 503 4 = 63705499005837797592570 := by decide +kernel
theorem alpha_part_503_5 : alphaPart 503 5 = 73064657756252108568190 := by decide +kernel
theorem alpha_part_503_6 : alphaPart 503 6 = 83944350562070162199921 := by decide +kernel
theorem alpha_part_503_7 : alphaPart 503 7 = 76347823090521878858960 := by decide +kernel
theorem alpha_part_503_8 : alphaPart 503 8 = 81586718630131175870088 := by decide +kernel
theorem alpha_part_503_9 : alphaPart 503 9 = 86817743910794476929669 := by decide +kernel
theorem alpha_part_503_10 : alphaPart 503 10 = 79508732633120208495991 := by decide +kernel
theorem alpha_part_503_11 : alphaPart 503 11 = 79789648380965279114270 := by decide +kernel
theorem alpha_part_503_12 : alphaPart 503 12 = 79852003793306351478245 := by decide +kernel
theorem alpha_part_503_13 : alphaPart 503 13 = 72930529412530132929718 := by decide +kernel
theorem alpha_part_503_14 : alphaPart 503 14 = 73233912805517024230607 := by decide +kernel
theorem alpha_part_503_15 : alphaPart 503 15 = 54378420835210720653309 := by decide +kernel
theorem alpha_part_503_16 : alphaPart 503 16 = 92729048156233807006007 := by decide +kernel
theorem alpha_part_503_17 : alphaPart 503 17 = 74838911479809610384872 := by decide +kernel
theorem alpha_part_503_18 : alphaPart 503 18 = 67274496082846802932366 := by decide +kernel
theorem alpha_part_503_19 : alphaPart 503 19 = 75862156582642684551064 := by decide +kernel
theorem alpha_part_503_20 : alphaPart 503 20 = 92118478197337942044099 := by decide +kernel
theorem alpha_part_503_21 : alphaPart 503 21 = 95286602806390520004011 := by decide +kernel
theorem alpha_part_503_22 : alphaPart 503 22 = 95396955401876745973215 := by decide +kernel
theorem alpha_part_503_23 : alphaPart 503 23 = 73733602400575300434208 := by decide +kernel
theorem alpha_part_503_24 : alphaPart 503 24 = 102141899091429483124911 := by decide +kernel
theorem alpha_part_503_25 : alphaPart 503 25 = 96557631666695198241865 := by decide +kernel
theorem alpha_part_503_26 : alphaPart 503 26 = 83705075959432991786288 := by decide +kernel

theorem alpha_row_503 : alphaRow 503 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_503_0, alpha_part_503_1, alpha_part_503_2, alpha_part_503_3, alpha_part_503_4, alpha_part_503_5, alpha_part_503_6, alpha_part_503_7, alpha_part_503_8, alpha_part_503_9, alpha_part_503_10, alpha_part_503_11, alpha_part_503_12, alpha_part_503_13, alpha_part_503_14, alpha_part_503_15, alpha_part_503_16, alpha_part_503_17, alpha_part_503_18, alpha_part_503_19, alpha_part_503_20, alpha_part_503_21, alpha_part_503_22, alpha_part_503_23, alpha_part_503_24, alpha_part_503_25, alpha_part_503_26]
  decide +kernel

theorem alpha_part_504_0 : alphaPart 504 0 = 87660779039389375724445 := by decide +kernel
theorem alpha_part_504_1 : alphaPart 504 1 = 74279916668252942517790 := by decide +kernel
theorem alpha_part_504_2 : alphaPart 504 2 = 82771670301566364118160 := by decide +kernel
theorem alpha_part_504_3 : alphaPart 504 3 = 81075654243491911193174 := by decide +kernel
theorem alpha_part_504_4 : alphaPart 504 4 = 77307444816735834156131 := by decide +kernel
theorem alpha_part_504_5 : alphaPart 504 5 = 95425515352423537427192 := by decide +kernel
theorem alpha_part_504_6 : alphaPart 504 6 = 71366150882332227216147 := by decide +kernel
theorem alpha_part_504_7 : alphaPart 504 7 = 90299042878549038036645 := by decide +kernel
theorem alpha_part_504_8 : alphaPart 504 8 = 92014550598324367144653 := by decide +kernel
theorem alpha_part_504_9 : alphaPart 504 9 = 94438241844883420118797 := by decide +kernel
theorem alpha_part_504_10 : alphaPart 504 10 = 84449030253092032657638 := by decide +kernel
theorem alpha_part_504_11 : alphaPart 504 11 = 84560694486272598600693 := by decide +kernel
theorem alpha_part_504_12 : alphaPart 504 12 = 78795917679372325344798 := by decide +kernel
theorem alpha_part_504_13 : alphaPart 504 13 = 76617769377241335018341 := by decide +kernel
theorem alpha_part_504_14 : alphaPart 504 14 = 66085993231361966845829 := by decide +kernel
theorem alpha_part_504_15 : alphaPart 504 15 = 90710044889067646265869 := by decide +kernel
theorem alpha_part_504_16 : alphaPart 504 16 = 79327099302134468275159 := by decide +kernel
theorem alpha_part_504_17 : alphaPart 504 17 = 102223556048720533502179 := by decide +kernel
theorem alpha_part_504_18 : alphaPart 504 18 = 82848200996272130904779 := by decide +kernel
theorem alpha_part_504_19 : alphaPart 504 19 = 99464006745274563656640 := by decide +kernel
theorem alpha_part_504_20 : alphaPart 504 20 = 95468931670684197370288 := by decide +kernel
theorem alpha_part_504_21 : alphaPart 504 21 = 80346422254994975655941 := by decide +kernel
theorem alpha_part_504_22 : alphaPart 504 22 = 67877270236483407685499 := by decide +kernel
theorem alpha_part_504_23 : alphaPart 504 23 = 68786294718810908278195 := by decide +kernel
theorem alpha_part_504_24 : alphaPart 504 24 = 72327120612297630073120 := by decide +kernel
theorem alpha_part_504_25 : alphaPart 504 25 = 85534223151923439585736 := by decide +kernel
theorem alpha_part_504_26 : alphaPart 504 26 = 92026223974381548164419 := by decide +kernel

theorem alpha_row_504 : alphaRow 504 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_504_0, alpha_part_504_1, alpha_part_504_2, alpha_part_504_3, alpha_part_504_4, alpha_part_504_5, alpha_part_504_6, alpha_part_504_7, alpha_part_504_8, alpha_part_504_9, alpha_part_504_10, alpha_part_504_11, alpha_part_504_12, alpha_part_504_13, alpha_part_504_14, alpha_part_504_15, alpha_part_504_16, alpha_part_504_17, alpha_part_504_18, alpha_part_504_19, alpha_part_504_20, alpha_part_504_21, alpha_part_504_22, alpha_part_504_23, alpha_part_504_24, alpha_part_504_25, alpha_part_504_26]
  decide +kernel

theorem alpha_part_505_0 : alphaPart 505 0 = 72068582350369994738736 := by decide +kernel
theorem alpha_part_505_1 : alphaPart 505 1 = 55935429807234082921837 := by decide +kernel
theorem alpha_part_505_2 : alphaPart 505 2 = 66589097716295976170612 := by decide +kernel
theorem alpha_part_505_3 : alphaPart 505 3 = 54960632881419919662717 := by decide +kernel
theorem alpha_part_505_4 : alphaPart 505 4 = 91328141934515137152362 := by decide +kernel
theorem alpha_part_505_5 : alphaPart 505 5 = 76305850980061308077826 := by decide +kernel
theorem alpha_part_505_6 : alphaPart 505 6 = 84436983117004679491883 := by decide +kernel
theorem alpha_part_505_7 : alphaPart 505 7 = 54470973204892377480749 := by decide +kernel
theorem alpha_part_505_8 : alphaPart 505 8 = 63254568169926802828471 := by decide +kernel
theorem alpha_part_505_9 : alphaPart 505 9 = 89744182659656965211895 := by decide +kernel
theorem alpha_part_505_10 : alphaPart 505 10 = 70777338872999371477980 := by decide +kernel
theorem alpha_part_505_11 : alphaPart 505 11 = 98784515332137399346418 := by decide +kernel
theorem alpha_part_505_12 : alphaPart 505 12 = 70150779126492865212790 := by decide +kernel
theorem alpha_part_505_13 : alphaPart 505 13 = 76617901422987437219968 := by decide +kernel
theorem alpha_part_505_14 : alphaPart 505 14 = 97481209025266142891339 := by decide +kernel
theorem alpha_part_505_15 : alphaPart 505 15 = 97193053368578131766078 := by decide +kernel
theorem alpha_part_505_16 : alphaPart 505 16 = 82305410595535701503817 := by decide +kernel
theorem alpha_part_505_17 : alphaPart 505 17 = 65745179453574270470402 := by decide +kernel
theorem alpha_part_505_18 : alphaPart 505 18 = 63354725384045135194455 := by decide +kernel
theorem alpha_part_505_19 : alphaPart 505 19 = 86011886323446974464246 := by decide +kernel
theorem alpha_part_505_20 : alphaPart 505 20 = 100841855414514131330947 := by decide +kernel
theorem alpha_part_505_21 : alphaPart 505 21 = 65583440625305253428924 := by decide +kernel
theorem alpha_part_505_22 : alphaPart 505 22 = 60546115567266084155231 := by decide +kernel
theorem alpha_part_505_23 : alphaPart 505 23 = 102272688285541964826138 := by decide +kernel
theorem alpha_part_505_24 : alphaPart 505 24 = 72503789347510489541955 := by decide +kernel
theorem alpha_part_505_25 : alphaPart 505 25 = 82527383303744550679058 := by decide +kernel
theorem alpha_part_505_26 : alphaPart 505 26 = 71904211619911795776151 := by decide +kernel

theorem alpha_row_505 : alphaRow 505 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_505_0, alpha_part_505_1, alpha_part_505_2, alpha_part_505_3, alpha_part_505_4, alpha_part_505_5, alpha_part_505_6, alpha_part_505_7, alpha_part_505_8, alpha_part_505_9, alpha_part_505_10, alpha_part_505_11, alpha_part_505_12, alpha_part_505_13, alpha_part_505_14, alpha_part_505_15, alpha_part_505_16, alpha_part_505_17, alpha_part_505_18, alpha_part_505_19, alpha_part_505_20, alpha_part_505_21, alpha_part_505_22, alpha_part_505_23, alpha_part_505_24, alpha_part_505_25, alpha_part_505_26]
  decide +kernel

theorem alpha_part_506_0 : alphaPart 506 0 = 89036382619715597317274 := by decide +kernel
theorem alpha_part_506_1 : alphaPart 506 1 = 94003881582157789569042 := by decide +kernel
theorem alpha_part_506_2 : alphaPart 506 2 = 82124868051321585288705 := by decide +kernel
theorem alpha_part_506_3 : alphaPart 506 3 = 91078060417589339897950 := by decide +kernel
theorem alpha_part_506_4 : alphaPart 506 4 = 101341918179420754091114 := by decide +kernel
theorem alpha_part_506_5 : alphaPart 506 5 = 92297651625816168590844 := by decide +kernel
theorem alpha_part_506_6 : alphaPart 506 6 = 77612275758180144786495 := by decide +kernel
theorem alpha_part_506_7 : alphaPart 506 7 = 73665597362302060043545 := by decide +kernel
theorem alpha_part_506_8 : alphaPart 506 8 = 101252589019569149017740 := by decide +kernel
theorem alpha_part_506_9 : alphaPart 506 9 = 84958706138217004756189 := by decide +kernel
theorem alpha_part_506_10 : alphaPart 506 10 = 84709257419016728613207 := by decide +kernel
theorem alpha_part_506_11 : alphaPart 506 11 = 56810384972693318358383 := by decide +kernel
theorem alpha_part_506_12 : alphaPart 506 12 = 80137550687748734212536 := by decide +kernel
theorem alpha_part_506_13 : alphaPart 506 13 = 89973098760538604033063 := by decide +kernel
theorem alpha_part_506_14 : alphaPart 506 14 = 81410050338005733986489 := by decide +kernel
theorem alpha_part_506_15 : alphaPart 506 15 = 65930710134297476991968 := by decide +kernel
theorem alpha_part_506_16 : alphaPart 506 16 = 76901355081508022373341 := by decide +kernel
theorem alpha_part_506_17 : alphaPart 506 17 = 98985575750822457656639 := by decide +kernel
theorem alpha_part_506_18 : alphaPart 506 18 = 67314215819934990805567 := by decide +kernel
theorem alpha_part_506_19 : alphaPart 506 19 = 73806455280379508966457 := by decide +kernel
theorem alpha_part_506_20 : alphaPart 506 20 = 66513118696749078934859 := by decide +kernel
theorem alpha_part_506_21 : alphaPart 506 21 = 79377910959905268263807 := by decide +kernel
theorem alpha_part_506_22 : alphaPart 506 22 = 81685611865312127030506 := by decide +kernel
theorem alpha_part_506_23 : alphaPart 506 23 = 87114710764936502362731 := by decide +kernel
theorem alpha_part_506_24 : alphaPart 506 24 = 62711668969882080513965 := by decide +kernel
theorem alpha_part_506_25 : alphaPart 506 25 = 86620009915502892748690 := by decide +kernel
theorem alpha_part_506_26 : alphaPart 506 26 = 68391295178267440510047 := by decide +kernel

theorem alpha_row_506 : alphaRow 506 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_506_0, alpha_part_506_1, alpha_part_506_2, alpha_part_506_3, alpha_part_506_4, alpha_part_506_5, alpha_part_506_6, alpha_part_506_7, alpha_part_506_8, alpha_part_506_9, alpha_part_506_10, alpha_part_506_11, alpha_part_506_12, alpha_part_506_13, alpha_part_506_14, alpha_part_506_15, alpha_part_506_16, alpha_part_506_17, alpha_part_506_18, alpha_part_506_19, alpha_part_506_20, alpha_part_506_21, alpha_part_506_22, alpha_part_506_23, alpha_part_506_24, alpha_part_506_25, alpha_part_506_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
