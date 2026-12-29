module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_100_0 : alphaPart 100 0 = 8580870625618746648208456 := by decide +kernel
theorem alpha_part_100_1 : alphaPart 100 1 = 7420243373055985300155419 := by decide +kernel
theorem alpha_part_100_2 : alphaPart 100 2 = 8486309698005568940695093 := by decide +kernel
theorem alpha_part_100_3 : alphaPart 100 3 = 7317185350093829008853631 := by decide +kernel
theorem alpha_part_100_4 : alphaPart 100 4 = 9469436564087035322462618 := by decide +kernel
theorem alpha_part_100_5 : alphaPart 100 5 = 7600592065858658127571741 := by decide +kernel
theorem alpha_part_100_6 : alphaPart 100 6 = 6922292563805914997883766 := by decide +kernel
theorem alpha_part_100_7 : alphaPart 100 7 = 6840569988453032792134981 := by decide +kernel
theorem alpha_part_100_8 : alphaPart 100 8 = 11029889745070280514825967 := by decide +kernel
theorem alpha_part_100_9 : alphaPart 100 9 = 8341587518374190757592264 := by decide +kernel
theorem alpha_part_100_10 : alphaPart 100 10 = 10288853564456771631817872 := by decide +kernel
theorem alpha_part_100_11 : alphaPart 100 11 = 6242622991402393234679778 := by decide +kernel
theorem alpha_part_100_12 : alphaPart 100 12 = 8972334648911020295319956 := by decide +kernel
theorem alpha_part_100_13 : alphaPart 100 13 = 9177272914625052196845281 := by decide +kernel
theorem alpha_part_100_14 : alphaPart 100 14 = 7275093121522687240581655 := by decide +kernel
theorem alpha_part_100_15 : alphaPart 100 15 = 7731708217118164457749209 := by decide +kernel
theorem alpha_part_100_16 : alphaPart 100 16 = 10476358708633931608343470 := by decide +kernel
theorem alpha_part_100_17 : alphaPart 100 17 = 7286897850733362395555044 := by decide +kernel
theorem alpha_part_100_18 : alphaPart 100 18 = 8057818438178894079759759 := by decide +kernel
theorem alpha_part_100_19 : alphaPart 100 19 = 7307743306959592321823526 := by decide +kernel
theorem alpha_part_100_20 : alphaPart 100 20 = 9308523564535105024372471 := by decide +kernel
theorem alpha_part_100_21 : alphaPart 100 21 = 9797552012283253103984282 := by decide +kernel
theorem alpha_part_100_22 : alphaPart 100 22 = 6061375628400526414084226 := by decide +kernel
theorem alpha_part_100_23 : alphaPart 100 23 = 9591420091458522130400163 := by decide +kernel
theorem alpha_part_100_24 : alphaPart 100 24 = 8726738512058632515383831 := by decide +kernel
theorem alpha_part_100_25 : alphaPart 100 25 = 8866606136326746476111042 := by decide +kernel
theorem alpha_part_100_26 : alphaPart 100 26 = 8017427635911419832235694 := by decide +kernel

theorem alpha_row_100 : alphaRow 100 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_100_0, alpha_part_100_1, alpha_part_100_2, alpha_part_100_3, alpha_part_100_4, alpha_part_100_5, alpha_part_100_6, alpha_part_100_7, alpha_part_100_8, alpha_part_100_9, alpha_part_100_10, alpha_part_100_11, alpha_part_100_12, alpha_part_100_13, alpha_part_100_14, alpha_part_100_15, alpha_part_100_16, alpha_part_100_17, alpha_part_100_18, alpha_part_100_19, alpha_part_100_20, alpha_part_100_21, alpha_part_100_22, alpha_part_100_23, alpha_part_100_24, alpha_part_100_25, alpha_part_100_26]
  decide +kernel

theorem alpha_part_101_0 : alphaPart 101 0 = 5835029211448062331574611 := by decide +kernel
theorem alpha_part_101_1 : alphaPart 101 1 = 7076587966881713581131524 := by decide +kernel
theorem alpha_part_101_2 : alphaPart 101 2 = 8548525431287678298165090 := by decide +kernel
theorem alpha_part_101_3 : alphaPart 101 3 = 9862284870340009593573469 := by decide +kernel
theorem alpha_part_101_4 : alphaPart 101 4 = 6672436474608341106180496 := by decide +kernel
theorem alpha_part_101_5 : alphaPart 101 5 = 8020367403963248339882116 := by decide +kernel
theorem alpha_part_101_6 : alphaPart 101 6 = 9839299468860403513951147 := by decide +kernel
theorem alpha_part_101_7 : alphaPart 101 7 = 6475507163058041867757016 := by decide +kernel
theorem alpha_part_101_8 : alphaPart 101 8 = 7203591192614476266705766 := by decide +kernel
theorem alpha_part_101_9 : alphaPart 101 9 = 9233085214310872908815130 := by decide +kernel
theorem alpha_part_101_10 : alphaPart 101 10 = 7528379643445131420215784 := by decide +kernel
theorem alpha_part_101_11 : alphaPart 101 11 = 8123981660236021435429478 := by decide +kernel
theorem alpha_part_101_12 : alphaPart 101 12 = 8885985361738773508124207 := by decide +kernel
theorem alpha_part_101_13 : alphaPart 101 13 = 8146162416267872897553167 := by decide +kernel
theorem alpha_part_101_14 : alphaPart 101 14 = 8245211509419527423439351 := by decide +kernel
theorem alpha_part_101_15 : alphaPart 101 15 = 9045253316477879933541104 := by decide +kernel
theorem alpha_part_101_16 : alphaPart 101 16 = 7868663189592880747942801 := by decide +kernel
theorem alpha_part_101_17 : alphaPart 101 17 = 8537244499620676507884115 := by decide +kernel
theorem alpha_part_101_18 : alphaPart 101 18 = 7355653968385032220472097 := by decide +kernel
theorem alpha_part_101_19 : alphaPart 101 19 = 8671245452533743640164487 := by decide +kernel
theorem alpha_part_101_20 : alphaPart 101 20 = 6661951802034294389410742 := by decide +kernel
theorem alpha_part_101_21 : alphaPart 101 21 = 10223886320716168205088769 := by decide +kernel
theorem alpha_part_101_22 : alphaPart 101 22 = 8401034255018278490532855 := by decide +kernel
theorem alpha_part_101_23 : alphaPart 101 23 = 7703075970364373520951157 := by decide +kernel
theorem alpha_part_101_24 : alphaPart 101 24 = 10355105325682188765812920 := by decide +kernel
theorem alpha_part_101_25 : alphaPart 101 25 = 7962893980784118854143429 := by decide +kernel
theorem alpha_part_101_26 : alphaPart 101 26 = 8044030382178714249994079 := by decide +kernel

theorem alpha_row_101 : alphaRow 101 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_101_0, alpha_part_101_1, alpha_part_101_2, alpha_part_101_3, alpha_part_101_4, alpha_part_101_5, alpha_part_101_6, alpha_part_101_7, alpha_part_101_8, alpha_part_101_9, alpha_part_101_10, alpha_part_101_11, alpha_part_101_12, alpha_part_101_13, alpha_part_101_14, alpha_part_101_15, alpha_part_101_16, alpha_part_101_17, alpha_part_101_18, alpha_part_101_19, alpha_part_101_20, alpha_part_101_21, alpha_part_101_22, alpha_part_101_23, alpha_part_101_24, alpha_part_101_25, alpha_part_101_26]
  decide +kernel

theorem alpha_part_102_0 : alphaPart 102 0 = 9490688900971271693242964 := by decide +kernel
theorem alpha_part_102_1 : alphaPart 102 1 = 5849090377724340789139698 := by decide +kernel
theorem alpha_part_102_2 : alphaPart 102 2 = 9764036938893438647746731 := by decide +kernel
theorem alpha_part_102_3 : alphaPart 102 3 = 7742805409520055462955847 := by decide +kernel
theorem alpha_part_102_4 : alphaPart 102 4 = 5484645299605446563199432 := by decide +kernel
theorem alpha_part_102_5 : alphaPart 102 5 = 8216436152918743585161835 := by decide +kernel
theorem alpha_part_102_6 : alphaPart 102 6 = 6072516329744366566150915 := by decide +kernel
theorem alpha_part_102_7 : alphaPart 102 7 = 7598300960639653446000949 := by decide +kernel
theorem alpha_part_102_8 : alphaPart 102 8 = 6609138252212327667460619 := by decide +kernel
theorem alpha_part_102_9 : alphaPart 102 9 = 10115451307896472932244210 := by decide +kernel
theorem alpha_part_102_10 : alphaPart 102 10 = 8597479635621443846946851 := by decide +kernel
theorem alpha_part_102_11 : alphaPart 102 11 = 6867302506284623694778383 := by decide +kernel
theorem alpha_part_102_12 : alphaPart 102 12 = 8448347621073684484278526 := by decide +kernel
theorem alpha_part_102_13 : alphaPart 102 13 = 9927800938873395162418983 := by decide +kernel
theorem alpha_part_102_14 : alphaPart 102 14 = 6742912037755794578198428 := by decide +kernel
theorem alpha_part_102_15 : alphaPart 102 15 = 6347553900388591826606996 := by decide +kernel
theorem alpha_part_102_16 : alphaPart 102 16 = 9904463358990922222273337 := by decide +kernel
theorem alpha_part_102_17 : alphaPart 102 17 = 8778664645533324964161347 := by decide +kernel
theorem alpha_part_102_18 : alphaPart 102 18 = 6228967617440089864697174 := by decide +kernel
theorem alpha_part_102_19 : alphaPart 102 19 = 7775514578465550747513508 := by decide +kernel
theorem alpha_part_102_20 : alphaPart 102 20 = 8230744761057379332259314 := by decide +kernel
theorem alpha_part_102_21 : alphaPart 102 21 = 10715955271388785014428294 := by decide +kernel
theorem alpha_part_102_22 : alphaPart 102 22 = 5226743624571186424346633 := by decide +kernel
theorem alpha_part_102_23 : alphaPart 102 23 = 8812162916823161635100748 := by decide +kernel
theorem alpha_part_102_24 : alphaPart 102 24 = 7885752784090913897737950 := by decide +kernel
theorem alpha_part_102_25 : alphaPart 102 25 = 8573248782871604188155011 := by decide +kernel
theorem alpha_part_102_26 : alphaPart 102 26 = 7484878424925859220407276 := by decide +kernel

theorem alpha_row_102 : alphaRow 102 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_102_0, alpha_part_102_1, alpha_part_102_2, alpha_part_102_3, alpha_part_102_4, alpha_part_102_5, alpha_part_102_6, alpha_part_102_7, alpha_part_102_8, alpha_part_102_9, alpha_part_102_10, alpha_part_102_11, alpha_part_102_12, alpha_part_102_13, alpha_part_102_14, alpha_part_102_15, alpha_part_102_16, alpha_part_102_17, alpha_part_102_18, alpha_part_102_19, alpha_part_102_20, alpha_part_102_21, alpha_part_102_22, alpha_part_102_23, alpha_part_102_24, alpha_part_102_25, alpha_part_102_26]
  decide +kernel

theorem alpha_part_103_0 : alphaPart 103 0 = 8138225220638971142653261 := by decide +kernel
theorem alpha_part_103_1 : alphaPart 103 1 = 7039740603025733093611490 := by decide +kernel
theorem alpha_part_103_2 : alphaPart 103 2 = 6967808738072951708975868 := by decide +kernel
theorem alpha_part_103_3 : alphaPart 103 3 = 8070867985593220088861533 := by decide +kernel
theorem alpha_part_103_4 : alphaPart 103 4 = 6283282672234938101881916 := by decide +kernel
theorem alpha_part_103_5 : alphaPart 103 5 = 5648859381544415631034464 := by decide +kernel
theorem alpha_part_103_6 : alphaPart 103 6 = 8405151786960030701113508 := by decide +kernel
theorem alpha_part_103_7 : alphaPart 103 7 = 6109032076813754844339176 := by decide +kernel
theorem alpha_part_103_8 : alphaPart 103 8 = 7456399424383695003382178 := by decide +kernel
theorem alpha_part_103_9 : alphaPart 103 9 = 7060669127943134030921687 := by decide +kernel
theorem alpha_part_103_10 : alphaPart 103 10 = 6544214556625403699915602 := by decide +kernel
theorem alpha_part_103_11 : alphaPart 103 11 = 6910982117270676710052686 := by decide +kernel
theorem alpha_part_103_12 : alphaPart 103 12 = 6135363752111009206001935 := by decide +kernel
theorem alpha_part_103_13 : alphaPart 103 13 = 6315920613876569049678638 := by decide +kernel
theorem alpha_part_103_14 : alphaPart 103 14 = 8548811313295512051702811 := by decide +kernel
theorem alpha_part_103_15 : alphaPart 103 15 = 8730999533609427077258302 := by decide +kernel
theorem alpha_part_103_16 : alphaPart 103 16 = 7420909500923751506513793 := by decide +kernel
theorem alpha_part_103_17 : alphaPart 103 17 = 6969771092919723519331850 := by decide +kernel
theorem alpha_part_103_18 : alphaPart 103 18 = 8245073053330610115458487 := by decide +kernel
theorem alpha_part_103_19 : alphaPart 103 19 = 7436241462058411868838986 := by decide +kernel
theorem alpha_part_103_20 : alphaPart 103 20 = 8332099860509214905467790 := by decide +kernel
theorem alpha_part_103_21 : alphaPart 103 21 = 7955558401132079586408130 := by decide +kernel
theorem alpha_part_103_22 : alphaPart 103 22 = 7017679504037244388829849 := by decide +kernel
theorem alpha_part_103_23 : alphaPart 103 23 = 7059595663840230371802553 := by decide +kernel
theorem alpha_part_103_24 : alphaPart 103 24 = 7566521503724090685050726 := by decide +kernel
theorem alpha_part_103_25 : alphaPart 103 25 = 9237949769243935296582138 := by decide +kernel
theorem alpha_part_103_26 : alphaPart 103 26 = 8097457430711694625180370 := by decide +kernel

theorem alpha_row_103 : alphaRow 103 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_103_0, alpha_part_103_1, alpha_part_103_2, alpha_part_103_3, alpha_part_103_4, alpha_part_103_5, alpha_part_103_6, alpha_part_103_7, alpha_part_103_8, alpha_part_103_9, alpha_part_103_10, alpha_part_103_11, alpha_part_103_12, alpha_part_103_13, alpha_part_103_14, alpha_part_103_15, alpha_part_103_16, alpha_part_103_17, alpha_part_103_18, alpha_part_103_19, alpha_part_103_20, alpha_part_103_21, alpha_part_103_22, alpha_part_103_23, alpha_part_103_24, alpha_part_103_25, alpha_part_103_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
