module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_48_0 : alphaPart 48 0 = 58583410516530739481346 := by decide +kernel
theorem alpha_part_48_1 : alphaPart 48 1 = 68338962356217306425663 := by decide +kernel
theorem alpha_part_48_2 : alphaPart 48 2 = 58088038714305180786392 := by decide +kernel
theorem alpha_part_48_3 : alphaPart 48 3 = 70916307395274320649537 := by decide +kernel
theorem alpha_part_48_4 : alphaPart 48 4 = 77439602466976431385087 := by decide +kernel
theorem alpha_part_48_5 : alphaPart 48 5 = 80747421987191580050895 := by decide +kernel
theorem alpha_part_48_6 : alphaPart 48 6 = 77414516989888985555290 := by decide +kernel
theorem alpha_part_48_7 : alphaPart 48 7 = 70387030644510207641084 := by decide +kernel
theorem alpha_part_48_8 : alphaPart 48 8 = 90149603049564681669994 := by decide +kernel
theorem alpha_part_48_9 : alphaPart 48 9 = 75918697165064829589155 := by decide +kernel
theorem alpha_part_48_10 : alphaPart 48 10 = 102230136277015474934647 := by decide +kernel
theorem alpha_part_48_11 : alphaPart 48 11 = 69724259010122588431754 := by decide +kernel
theorem alpha_part_48_12 : alphaPart 48 12 = 65854344568145760137122 := by decide +kernel
theorem alpha_part_48_13 : alphaPart 48 13 = 61849069170326398014269 := by decide +kernel
theorem alpha_part_48_14 : alphaPart 48 14 = 63659518409468626382508 := by decide +kernel
theorem alpha_part_48_15 : alphaPart 48 15 = 90922777428679265275111 := by decide +kernel
theorem alpha_part_48_16 : alphaPart 48 16 = 60752193358300908212165 := by decide +kernel
theorem alpha_part_48_17 : alphaPart 48 17 = 58685215533295518538166 := by decide +kernel
theorem alpha_part_48_18 : alphaPart 48 18 = 54031375604634487183197 := by decide +kernel
theorem alpha_part_48_19 : alphaPart 48 19 = 60121029599875894563066 := by decide +kernel
theorem alpha_part_48_20 : alphaPart 48 20 = 82472245987552415544408 := by decide +kernel
theorem alpha_part_48_21 : alphaPart 48 21 = 56418586619502585018078 := by decide +kernel
theorem alpha_part_48_22 : alphaPart 48 22 = 84928452699612764066836 := by decide +kernel
theorem alpha_part_48_23 : alphaPart 48 23 = 74323844416642153226414 := by decide +kernel
theorem alpha_part_48_24 : alphaPart 48 24 = 86142633030853243277393 := by decide +kernel
theorem alpha_part_48_25 : alphaPart 48 25 = 66807891158209136593337 := by decide +kernel
theorem alpha_part_48_26 : alphaPart 48 26 = 67220586524833085881501 := by decide +kernel

theorem alpha_row_48 : alphaRow 48 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_48_0, alpha_part_48_1, alpha_part_48_2, alpha_part_48_3, alpha_part_48_4, alpha_part_48_5, alpha_part_48_6, alpha_part_48_7, alpha_part_48_8, alpha_part_48_9, alpha_part_48_10, alpha_part_48_11, alpha_part_48_12, alpha_part_48_13, alpha_part_48_14, alpha_part_48_15, alpha_part_48_16, alpha_part_48_17, alpha_part_48_18, alpha_part_48_19, alpha_part_48_20, alpha_part_48_21, alpha_part_48_22, alpha_part_48_23, alpha_part_48_24, alpha_part_48_25, alpha_part_48_26]
  decide +kernel

theorem alpha_part_49_0 : alphaPart 49 0 = 76617232169502170226188 := by decide +kernel
theorem alpha_part_49_1 : alphaPart 49 1 = 83533839415663939380325 := by decide +kernel
theorem alpha_part_49_2 : alphaPart 49 2 = 73760048194014779061898 := by decide +kernel
theorem alpha_part_49_3 : alphaPart 49 3 = 66661013561928046303850 := by decide +kernel
theorem alpha_part_49_4 : alphaPart 49 4 = 65666433503656459478468 := by decide +kernel
theorem alpha_part_49_5 : alphaPart 49 5 = 49235918545733152376384 := by decide +kernel
theorem alpha_part_49_6 : alphaPart 49 6 = 93959243800186261188840 := by decide +kernel
theorem alpha_part_49_7 : alphaPart 49 7 = 83287392111370430008939 := by decide +kernel
theorem alpha_part_49_8 : alphaPart 49 8 = 58564925524591592581153 := by decide +kernel
theorem alpha_part_49_9 : alphaPart 49 9 = 79146079254905659474262 := by decide +kernel
theorem alpha_part_49_10 : alphaPart 49 10 = 83161269847936498465013 := by decide +kernel
theorem alpha_part_49_11 : alphaPart 49 11 = 64981210844624001724624 := by decide +kernel
theorem alpha_part_49_12 : alphaPart 49 12 = 86659331374222892322004 := by decide +kernel
theorem alpha_part_49_13 : alphaPart 49 13 = 72972700238531923861284 := by decide +kernel
theorem alpha_part_49_14 : alphaPart 49 14 = 75162325237526193307363 := by decide +kernel
theorem alpha_part_49_15 : alphaPart 49 15 = 81381225561842347102670 := by decide +kernel
theorem alpha_part_49_16 : alphaPart 49 16 = 54457734603766516291846 := by decide +kernel
theorem alpha_part_49_17 : alphaPart 49 17 = 75734683336160223737278 := by decide +kernel
theorem alpha_part_49_18 : alphaPart 49 18 = 76148701273247047059132 := by decide +kernel
theorem alpha_part_49_19 : alphaPart 49 19 = 67059904533310218490249 := by decide +kernel
theorem alpha_part_49_20 : alphaPart 49 20 = 68148762619461913256872 := by decide +kernel
theorem alpha_part_49_21 : alphaPart 49 21 = 68470137915962129879583 := by decide +kernel
theorem alpha_part_49_22 : alphaPart 49 22 = 88156893977484149533938 := by decide +kernel
theorem alpha_part_49_23 : alphaPart 49 23 = 104952953176785600030984 := by decide +kernel
theorem alpha_part_49_24 : alphaPart 49 24 = 64626917662550581997109 := by decide +kernel
theorem alpha_part_49_25 : alphaPart 49 25 = 78276410197770751905057 := by decide +kernel
theorem alpha_part_49_26 : alphaPart 49 26 = 87438493443509752655178 := by decide +kernel

theorem alpha_row_49 : alphaRow 49 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_49_0, alpha_part_49_1, alpha_part_49_2, alpha_part_49_3, alpha_part_49_4, alpha_part_49_5, alpha_part_49_6, alpha_part_49_7, alpha_part_49_8, alpha_part_49_9, alpha_part_49_10, alpha_part_49_11, alpha_part_49_12, alpha_part_49_13, alpha_part_49_14, alpha_part_49_15, alpha_part_49_16, alpha_part_49_17, alpha_part_49_18, alpha_part_49_19, alpha_part_49_20, alpha_part_49_21, alpha_part_49_22, alpha_part_49_23, alpha_part_49_24, alpha_part_49_25, alpha_part_49_26]
  decide +kernel

theorem alpha_part_50_0 : alphaPart 50 0 = 76791054049677444585709 := by decide +kernel
theorem alpha_part_50_1 : alphaPart 50 1 = 63852091561320170560162 := by decide +kernel
theorem alpha_part_50_2 : alphaPart 50 2 = 73573141340437663278950 := by decide +kernel
theorem alpha_part_50_3 : alphaPart 50 3 = 77203990165637454447123 := by decide +kernel
theorem alpha_part_50_4 : alphaPart 50 4 = 67057113278189269509631 := by decide +kernel
theorem alpha_part_50_5 : alphaPart 50 5 = 62038898910479209756680 := by decide +kernel
theorem alpha_part_50_6 : alphaPart 50 6 = 65366034331233610645183 := by decide +kernel
theorem alpha_part_50_7 : alphaPart 50 7 = 61280271683192217044254 := by decide +kernel
theorem alpha_part_50_8 : alphaPart 50 8 = 89302249285844398064664 := by decide +kernel
theorem alpha_part_50_9 : alphaPart 50 9 = 94185439157943938560531 := by decide +kernel
theorem alpha_part_50_10 : alphaPart 50 10 = 64154198807579137062780 := by decide +kernel
theorem alpha_part_50_11 : alphaPart 50 11 = 78018244064097758715968 := by decide +kernel
theorem alpha_part_50_12 : alphaPart 50 12 = 77971998495195695565529 := by decide +kernel
theorem alpha_part_50_13 : alphaPart 50 13 = 84316635109609817018843 := by decide +kernel
theorem alpha_part_50_14 : alphaPart 50 14 = 76280454379325331212165 := by decide +kernel
theorem alpha_part_50_15 : alphaPart 50 15 = 70707696418894887719297 := by decide +kernel
theorem alpha_part_50_16 : alphaPart 50 16 = 76882487509425475667933 := by decide +kernel
theorem alpha_part_50_17 : alphaPart 50 17 = 80855549007195556021244 := by decide +kernel
theorem alpha_part_50_18 : alphaPart 50 18 = 62733961229899125989181 := by decide +kernel
theorem alpha_part_50_19 : alphaPart 50 19 = 73525837972086155651238 := by decide +kernel
theorem alpha_part_50_20 : alphaPart 50 20 = 73070774230992246284394 := by decide +kernel
theorem alpha_part_50_21 : alphaPart 50 21 = 81149157487188791418038 := by decide +kernel
theorem alpha_part_50_22 : alphaPart 50 22 = 91834708080590600017671 := by decide +kernel
theorem alpha_part_50_23 : alphaPart 50 23 = 82009160056096976837071 := by decide +kernel
theorem alpha_part_50_24 : alphaPart 50 24 = 68567741751957544697816 := by decide +kernel
theorem alpha_part_50_25 : alphaPart 50 25 = 75741302327247788873635 := by decide +kernel
theorem alpha_part_50_26 : alphaPart 50 26 = 86169960281083375625343 := by decide +kernel

theorem alpha_row_50 : alphaRow 50 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_50_0, alpha_part_50_1, alpha_part_50_2, alpha_part_50_3, alpha_part_50_4, alpha_part_50_5, alpha_part_50_6, alpha_part_50_7, alpha_part_50_8, alpha_part_50_9, alpha_part_50_10, alpha_part_50_11, alpha_part_50_12, alpha_part_50_13, alpha_part_50_14, alpha_part_50_15, alpha_part_50_16, alpha_part_50_17, alpha_part_50_18, alpha_part_50_19, alpha_part_50_20, alpha_part_50_21, alpha_part_50_22, alpha_part_50_23, alpha_part_50_24, alpha_part_50_25, alpha_part_50_26]
  decide +kernel

theorem alpha_part_51_0 : alphaPart 51 0 = 60588646156216472037096 := by decide +kernel
theorem alpha_part_51_1 : alphaPart 51 1 = 66848467567161344680942 := by decide +kernel
theorem alpha_part_51_2 : alphaPart 51 2 = 92468986708142019937273 := by decide +kernel
theorem alpha_part_51_3 : alphaPart 51 3 = 68933198662539315303442 := by decide +kernel
theorem alpha_part_51_4 : alphaPart 51 4 = 75475301859116875489649 := by decide +kernel
theorem alpha_part_51_5 : alphaPart 51 5 = 91242709028566586867736 := by decide +kernel
theorem alpha_part_51_6 : alphaPart 51 6 = 77199529616142880064666 := by decide +kernel
theorem alpha_part_51_7 : alphaPart 51 7 = 73675837118108738763780 := by decide +kernel
theorem alpha_part_51_8 : alphaPart 51 8 = 69839399625211665052216 := by decide +kernel
theorem alpha_part_51_9 : alphaPart 51 9 = 79886068723466407310366 := by decide +kernel
theorem alpha_part_51_10 : alphaPart 51 10 = 70163382332432644491770 := by decide +kernel
theorem alpha_part_51_11 : alphaPart 51 11 = 86057819846520492104294 := by decide +kernel
theorem alpha_part_51_12 : alphaPart 51 12 = 56597438443425561264219 := by decide +kernel
theorem alpha_part_51_13 : alphaPart 51 13 = 49488894245076567357860 := by decide +kernel
theorem alpha_part_51_14 : alphaPart 51 14 = 91422234863264581074212 := by decide +kernel
theorem alpha_part_51_15 : alphaPart 51 15 = 64675202474457918646178 := by decide +kernel
theorem alpha_part_51_16 : alphaPart 51 16 = 80017800194211479917891 := by decide +kernel
theorem alpha_part_51_17 : alphaPart 51 17 = 92757742130386475310861 := by decide +kernel
theorem alpha_part_51_18 : alphaPart 51 18 = 60045986017325208732412 := by decide +kernel
theorem alpha_part_51_19 : alphaPart 51 19 = 88297262971863863076966 := by decide +kernel
theorem alpha_part_51_20 : alphaPart 51 20 = 71235587401756197704269 := by decide +kernel
theorem alpha_part_51_21 : alphaPart 51 21 = 77773257107238620254193 := by decide +kernel
theorem alpha_part_51_22 : alphaPart 51 22 = 62161547623067026299007 := by decide +kernel
theorem alpha_part_51_23 : alphaPart 51 23 = 80910123074110584968978 := by decide +kernel
theorem alpha_part_51_24 : alphaPart 51 24 = 82893545176836405839400 := by decide +kernel
theorem alpha_part_51_25 : alphaPart 51 25 = 48749762621179050988961 := by decide +kernel
theorem alpha_part_51_26 : alphaPart 51 26 = 76041728911884736297604 := by decide +kernel

theorem alpha_row_51 : alphaRow 51 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_51_0, alpha_part_51_1, alpha_part_51_2, alpha_part_51_3, alpha_part_51_4, alpha_part_51_5, alpha_part_51_6, alpha_part_51_7, alpha_part_51_8, alpha_part_51_9, alpha_part_51_10, alpha_part_51_11, alpha_part_51_12, alpha_part_51_13, alpha_part_51_14, alpha_part_51_15, alpha_part_51_16, alpha_part_51_17, alpha_part_51_18, alpha_part_51_19, alpha_part_51_20, alpha_part_51_21, alpha_part_51_22, alpha_part_51_23, alpha_part_51_24, alpha_part_51_25, alpha_part_51_26]
  decide +kernel

theorem alpha_part_52_0 : alphaPart 52 0 = 75911604793274512856490 := by decide +kernel
theorem alpha_part_52_1 : alphaPart 52 1 = 69548443772259309654932 := by decide +kernel
theorem alpha_part_52_2 : alphaPart 52 2 = 69667885829253748317663 := by decide +kernel
theorem alpha_part_52_3 : alphaPart 52 3 = 49886948045421921140049 := by decide +kernel
theorem alpha_part_52_4 : alphaPart 52 4 = 59657360146290328205583 := by decide +kernel
theorem alpha_part_52_5 : alphaPart 52 5 = 62312373701997724434644 := by decide +kernel
theorem alpha_part_52_6 : alphaPart 52 6 = 76759833791511871157095 := by decide +kernel
theorem alpha_part_52_7 : alphaPart 52 7 = 66290692112592648548844 := by decide +kernel
theorem alpha_part_52_8 : alphaPart 52 8 = 76975754281845711122589 := by decide +kernel
theorem alpha_part_52_9 : alphaPart 52 9 = 85302160619525603851336 := by decide +kernel
theorem alpha_part_52_10 : alphaPart 52 10 = 71870915071308103326904 := by decide +kernel
theorem alpha_part_52_11 : alphaPart 52 11 = 69527093284761533275772 := by decide +kernel
theorem alpha_part_52_12 : alphaPart 52 12 = 81837329877338215596678 := by decide +kernel
theorem alpha_part_52_13 : alphaPart 52 13 = 65509965166536714194726 := by decide +kernel
theorem alpha_part_52_14 : alphaPart 52 14 = 76241442810082671129663 := by decide +kernel
theorem alpha_part_52_15 : alphaPart 52 15 = 79869952314066268056963 := by decide +kernel
theorem alpha_part_52_16 : alphaPart 52 16 = 88400963498329945536345 := by decide +kernel
theorem alpha_part_52_17 : alphaPart 52 17 = 56901874964473418507734 := by decide +kernel
theorem alpha_part_52_18 : alphaPart 52 18 = 61944834917487478130907 := by decide +kernel
theorem alpha_part_52_19 : alphaPart 52 19 = 82219027647396345887300 := by decide +kernel
theorem alpha_part_52_20 : alphaPart 52 20 = 82549544368625953313229 := by decide +kernel
theorem alpha_part_52_21 : alphaPart 52 21 = 80104289301585048690706 := by decide +kernel
theorem alpha_part_52_22 : alphaPart 52 22 = 77586099263463824291388 := by decide +kernel
theorem alpha_part_52_23 : alphaPart 52 23 = 70866230489024935029538 := by decide +kernel
theorem alpha_part_52_24 : alphaPart 52 24 = 67649733044328439454435 := by decide +kernel
theorem alpha_part_52_25 : alphaPart 52 25 = 56444365600687203957493 := by decide +kernel
theorem alpha_part_52_26 : alphaPart 52 26 = 69346859229498859526891 := by decide +kernel

theorem alpha_row_52 : alphaRow 52 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_52_0, alpha_part_52_1, alpha_part_52_2, alpha_part_52_3, alpha_part_52_4, alpha_part_52_5, alpha_part_52_6, alpha_part_52_7, alpha_part_52_8, alpha_part_52_9, alpha_part_52_10, alpha_part_52_11, alpha_part_52_12, alpha_part_52_13, alpha_part_52_14, alpha_part_52_15, alpha_part_52_16, alpha_part_52_17, alpha_part_52_18, alpha_part_52_19, alpha_part_52_20, alpha_part_52_21, alpha_part_52_22, alpha_part_52_23, alpha_part_52_24, alpha_part_52_25, alpha_part_52_26]
  decide +kernel

theorem alpha_part_53_0 : alphaPart 53 0 = 73905257105791346028232 := by decide +kernel
theorem alpha_part_53_1 : alphaPart 53 1 = 68822079359679165758541 := by decide +kernel
theorem alpha_part_53_2 : alphaPart 53 2 = 78158932047106275230042 := by decide +kernel
theorem alpha_part_53_3 : alphaPart 53 3 = 83430750253411366076572 := by decide +kernel
theorem alpha_part_53_4 : alphaPart 53 4 = 70072364746411954221895 := by decide +kernel
theorem alpha_part_53_5 : alphaPart 53 5 = 57872455359999915196906 := by decide +kernel
theorem alpha_part_53_6 : alphaPart 53 6 = 67530728783867862041540 := by decide +kernel
theorem alpha_part_53_7 : alphaPart 53 7 = 85115442660430650058322 := by decide +kernel
theorem alpha_part_53_8 : alphaPart 53 8 = 66861432553911258192885 := by decide +kernel
theorem alpha_part_53_9 : alphaPart 53 9 = 64587396795125798695100 := by decide +kernel
theorem alpha_part_53_10 : alphaPart 53 10 = 63521865570606023152245 := by decide +kernel
theorem alpha_part_53_11 : alphaPart 53 11 = 68127750478157212101292 := by decide +kernel
theorem alpha_part_53_12 : alphaPart 53 12 = 52162347866074601354915 := by decide +kernel
theorem alpha_part_53_13 : alphaPart 53 13 = 70845015987075031086920 := by decide +kernel
theorem alpha_part_53_14 : alphaPart 53 14 = 66336045522682160737922 := by decide +kernel
theorem alpha_part_53_15 : alphaPart 53 15 = 72692651361128740925537 := by decide +kernel
theorem alpha_part_53_16 : alphaPart 53 16 = 68413061580752343633203 := by decide +kernel
theorem alpha_part_53_17 : alphaPart 53 17 = 64457801445827637281509 := by decide +kernel
theorem alpha_part_53_18 : alphaPart 53 18 = 81945640187587967440019 := by decide +kernel
theorem alpha_part_53_19 : alphaPart 53 19 = 57267223178371011269355 := by decide +kernel
theorem alpha_part_53_20 : alphaPart 53 20 = 86460235992354781091968 := by decide +kernel
theorem alpha_part_53_21 : alphaPart 53 21 = 55072520833497324952413 := by decide +kernel
theorem alpha_part_53_22 : alphaPart 53 22 = 65977637100598012657135 := by decide +kernel
theorem alpha_part_53_23 : alphaPart 53 23 = 52575134269203665578962 := by decide +kernel
theorem alpha_part_53_24 : alphaPart 53 24 = 55069487871437223508028 := by decide +kernel
theorem alpha_part_53_25 : alphaPart 53 25 = 89119174381125774329890 := by decide +kernel
theorem alpha_part_53_26 : alphaPart 53 26 = 58835385484763707212033 := by decide +kernel

theorem alpha_row_53 : alphaRow 53 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_53_0, alpha_part_53_1, alpha_part_53_2, alpha_part_53_3, alpha_part_53_4, alpha_part_53_5, alpha_part_53_6, alpha_part_53_7, alpha_part_53_8, alpha_part_53_9, alpha_part_53_10, alpha_part_53_11, alpha_part_53_12, alpha_part_53_13, alpha_part_53_14, alpha_part_53_15, alpha_part_53_16, alpha_part_53_17, alpha_part_53_18, alpha_part_53_19, alpha_part_53_20, alpha_part_53_21, alpha_part_53_22, alpha_part_53_23, alpha_part_53_24, alpha_part_53_25, alpha_part_53_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
