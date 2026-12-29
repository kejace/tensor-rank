module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_600_0 : alphaPart 600 0 = 9960417672636156378954041 := by decide +kernel
theorem alpha_part_600_1 : alphaPart 600 1 = 9023223384268016036032623 := by decide +kernel
theorem alpha_part_600_2 : alphaPart 600 2 = 7624558047026082346865218 := by decide +kernel
theorem alpha_part_600_3 : alphaPart 600 3 = 9039270272363443970722073 := by decide +kernel
theorem alpha_part_600_4 : alphaPart 600 4 = 8971624089481411403673802 := by decide +kernel
theorem alpha_part_600_5 : alphaPart 600 5 = 6627081942910220538192867 := by decide +kernel
theorem alpha_part_600_6 : alphaPart 600 6 = 8505320213026092627263371 := by decide +kernel
theorem alpha_part_600_7 : alphaPart 600 7 = 6974491528120436689822083 := by decide +kernel
theorem alpha_part_600_8 : alphaPart 600 8 = 6925043967972082617400925 := by decide +kernel
theorem alpha_part_600_9 : alphaPart 600 9 = 7464784975960198539083711 := by decide +kernel
theorem alpha_part_600_10 : alphaPart 600 10 = 7484916418151625214766546 := by decide +kernel
theorem alpha_part_600_11 : alphaPart 600 11 = 7774161150582037248722363 := by decide +kernel
theorem alpha_part_600_12 : alphaPart 600 12 = 7815080297420992170135073 := by decide +kernel
theorem alpha_part_600_13 : alphaPart 600 13 = 7930579145138343443704056 := by decide +kernel
theorem alpha_part_600_14 : alphaPart 600 14 = 7253973966199290199663449 := by decide +kernel
theorem alpha_part_600_15 : alphaPart 600 15 = 8038469094253244302337938 := by decide +kernel
theorem alpha_part_600_16 : alphaPart 600 16 = 7677878970247771416275411 := by decide +kernel
theorem alpha_part_600_17 : alphaPart 600 17 = 6737323907430425901390973 := by decide +kernel
theorem alpha_part_600_18 : alphaPart 600 18 = 7962999080861641311926200 := by decide +kernel
theorem alpha_part_600_19 : alphaPart 600 19 = 9244697834545296079308237 := by decide +kernel
theorem alpha_part_600_20 : alphaPart 600 20 = 9407663670066601267978019 := by decide +kernel
theorem alpha_part_600_21 : alphaPart 600 21 = 7176498879280876693908949 := by decide +kernel
theorem alpha_part_600_22 : alphaPart 600 22 = 9104182061520927648547280 := by decide +kernel
theorem alpha_part_600_23 : alphaPart 600 23 = 7944036740395874387370687 := by decide +kernel
theorem alpha_part_600_24 : alphaPart 600 24 = 7495685660517135546652920 := by decide +kernel
theorem alpha_part_600_25 : alphaPart 600 25 = 8585616876688743462239784 := by decide +kernel
theorem alpha_part_600_26 : alphaPart 600 26 = 7741748520284653543358909 := by decide +kernel

theorem alpha_row_600 : alphaRow 600 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_600_0, alpha_part_600_1, alpha_part_600_2, alpha_part_600_3, alpha_part_600_4, alpha_part_600_5, alpha_part_600_6, alpha_part_600_7, alpha_part_600_8, alpha_part_600_9, alpha_part_600_10, alpha_part_600_11, alpha_part_600_12, alpha_part_600_13, alpha_part_600_14, alpha_part_600_15, alpha_part_600_16, alpha_part_600_17, alpha_part_600_18, alpha_part_600_19, alpha_part_600_20, alpha_part_600_21, alpha_part_600_22, alpha_part_600_23, alpha_part_600_24, alpha_part_600_25, alpha_part_600_26]
  decide +kernel

theorem alpha_part_601_0 : alphaPart 601 0 = 7625098926636397472346264 := by decide +kernel
theorem alpha_part_601_1 : alphaPart 601 1 = 9915152826380545609382051 := by decide +kernel
theorem alpha_part_601_2 : alphaPart 601 2 = 11779240372220271411738687 := by decide +kernel
theorem alpha_part_601_3 : alphaPart 601 3 = 7347600216001983575287691 := by decide +kernel
theorem alpha_part_601_4 : alphaPart 601 4 = 9829970488369626549032443 := by decide +kernel
theorem alpha_part_601_5 : alphaPart 601 5 = 9649139064396215435122913 := by decide +kernel
theorem alpha_part_601_6 : alphaPart 601 6 = 9104953184242878935516291 := by decide +kernel
theorem alpha_part_601_7 : alphaPart 601 7 = 8877468026099124256023085 := by decide +kernel
theorem alpha_part_601_8 : alphaPart 601 8 = 9297520568276678564870855 := by decide +kernel
theorem alpha_part_601_9 : alphaPart 601 9 = 8702475699276933738762287 := by decide +kernel
theorem alpha_part_601_10 : alphaPart 601 10 = 6791619435917014958379434 := by decide +kernel
theorem alpha_part_601_11 : alphaPart 601 11 = 8539281377488132024250690 := by decide +kernel
theorem alpha_part_601_12 : alphaPart 601 12 = 7449496934249269311336394 := by decide +kernel
theorem alpha_part_601_13 : alphaPart 601 13 = 8552543718086934500514840 := by decide +kernel
theorem alpha_part_601_14 : alphaPart 601 14 = 8836055174279074678436890 := by decide +kernel
theorem alpha_part_601_15 : alphaPart 601 15 = 6403950239215226897010427 := by decide +kernel
theorem alpha_part_601_16 : alphaPart 601 16 = 8913555022586853106896026 := by decide +kernel
theorem alpha_part_601_17 : alphaPart 601 17 = 8659166701396586183409058 := by decide +kernel
theorem alpha_part_601_18 : alphaPart 601 18 = 7577058736683793985946258 := by decide +kernel
theorem alpha_part_601_19 : alphaPart 601 19 = 7764612653694139445417983 := by decide +kernel
theorem alpha_part_601_20 : alphaPart 601 20 = 8116340056571029354022005 := by decide +kernel
theorem alpha_part_601_21 : alphaPart 601 21 = 8659633042934514086863237 := by decide +kernel
theorem alpha_part_601_22 : alphaPart 601 22 = 6155898892274202717320187 := by decide +kernel
theorem alpha_part_601_23 : alphaPart 601 23 = 7003003653608961792946744 := by decide +kernel
theorem alpha_part_601_24 : alphaPart 601 24 = 8350528326890037720319821 := by decide +kernel
theorem alpha_part_601_25 : alphaPart 601 25 = 9979046737007904561018735 := by decide +kernel
theorem alpha_part_601_26 : alphaPart 601 26 = 9168438533365149667670587 := by decide +kernel

theorem alpha_row_601 : alphaRow 601 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_601_0, alpha_part_601_1, alpha_part_601_2, alpha_part_601_3, alpha_part_601_4, alpha_part_601_5, alpha_part_601_6, alpha_part_601_7, alpha_part_601_8, alpha_part_601_9, alpha_part_601_10, alpha_part_601_11, alpha_part_601_12, alpha_part_601_13, alpha_part_601_14, alpha_part_601_15, alpha_part_601_16, alpha_part_601_17, alpha_part_601_18, alpha_part_601_19, alpha_part_601_20, alpha_part_601_21, alpha_part_601_22, alpha_part_601_23, alpha_part_601_24, alpha_part_601_25, alpha_part_601_26]
  decide +kernel

theorem alpha_part_602_0 : alphaPart 602 0 = 6546140433245558496145334 := by decide +kernel
theorem alpha_part_602_1 : alphaPart 602 1 = 6793088378444899130271317 := by decide +kernel
theorem alpha_part_602_2 : alphaPart 602 2 = 7692664619413767432340372 := by decide +kernel
theorem alpha_part_602_3 : alphaPart 602 3 = 6694255545862937668110053 := by decide +kernel
theorem alpha_part_602_4 : alphaPart 602 4 = 7866657541374886256325184 := by decide +kernel
theorem alpha_part_602_5 : alphaPart 602 5 = 7104785362712573355467196 := by decide +kernel
theorem alpha_part_602_6 : alphaPart 602 6 = 7769021823506727726117211 := by decide +kernel
theorem alpha_part_602_7 : alphaPart 602 7 = 8141196757613944012179416 := by decide +kernel
theorem alpha_part_602_8 : alphaPart 602 8 = 5785582087972146532282689 := by decide +kernel
theorem alpha_part_602_9 : alphaPart 602 9 = 8428063592147649414811882 := by decide +kernel
theorem alpha_part_602_10 : alphaPart 602 10 = 5956012340628653881580538 := by decide +kernel
theorem alpha_part_602_11 : alphaPart 602 11 = 6592973899582361730103277 := by decide +kernel
theorem alpha_part_602_12 : alphaPart 602 12 = 6511756644972474487439745 := by decide +kernel
theorem alpha_part_602_13 : alphaPart 602 13 = 9458823524619404214355314 := by decide +kernel
theorem alpha_part_602_14 : alphaPart 602 14 = 8635285963190374230033121 := by decide +kernel
theorem alpha_part_602_15 : alphaPart 602 15 = 7468240852179350270653303 := by decide +kernel
theorem alpha_part_602_16 : alphaPart 602 16 = 7398278274821434757968278 := by decide +kernel
theorem alpha_part_602_17 : alphaPart 602 17 = 9588183714164469345052044 := by decide +kernel
theorem alpha_part_602_18 : alphaPart 602 18 = 6836493552796605382056081 := by decide +kernel
theorem alpha_part_602_19 : alphaPart 602 19 = 6926011328852900148609208 := by decide +kernel
theorem alpha_part_602_20 : alphaPart 602 20 = 8513835367856280531274845 := by decide +kernel
theorem alpha_part_602_21 : alphaPart 602 21 = 9612912841867071695381280 := by decide +kernel
theorem alpha_part_602_22 : alphaPart 602 22 = 8387559203282917135787178 := by decide +kernel
theorem alpha_part_602_23 : alphaPart 602 23 = 7950549857239958324485052 := by decide +kernel
theorem alpha_part_602_24 : alphaPart 602 24 = 7813288213790024224534031 := by decide +kernel
theorem alpha_part_602_25 : alphaPart 602 25 = 8614725921306043915938259 := by decide +kernel
theorem alpha_part_602_26 : alphaPart 602 26 = 6777667811443204752006541 := by decide +kernel

theorem alpha_row_602 : alphaRow 602 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_602_0, alpha_part_602_1, alpha_part_602_2, alpha_part_602_3, alpha_part_602_4, alpha_part_602_5, alpha_part_602_6, alpha_part_602_7, alpha_part_602_8, alpha_part_602_9, alpha_part_602_10, alpha_part_602_11, alpha_part_602_12, alpha_part_602_13, alpha_part_602_14, alpha_part_602_15, alpha_part_602_16, alpha_part_602_17, alpha_part_602_18, alpha_part_602_19, alpha_part_602_20, alpha_part_602_21, alpha_part_602_22, alpha_part_602_23, alpha_part_602_24, alpha_part_602_25, alpha_part_602_26]
  decide +kernel

theorem alpha_part_603_0 : alphaPart 603 0 = 8643188966569278998526304 := by decide +kernel
theorem alpha_part_603_1 : alphaPart 603 1 = 8433967398242915828004132 := by decide +kernel
theorem alpha_part_603_2 : alphaPart 603 2 = 5730424874038922216816753 := by decide +kernel
theorem alpha_part_603_3 : alphaPart 603 3 = 6343636954827435154099105 := by decide +kernel
theorem alpha_part_603_4 : alphaPart 603 4 = 7044489060713342228701945 := by decide +kernel
theorem alpha_part_603_5 : alphaPart 603 5 = 6181610749077892153970699 := by decide +kernel
theorem alpha_part_603_6 : alphaPart 603 6 = 8428770649251451112952016 := by decide +kernel
theorem alpha_part_603_7 : alphaPart 603 7 = 8336979454519960684488631 := by decide +kernel
theorem alpha_part_603_8 : alphaPart 603 8 = 9371466810124496770896232 := by decide +kernel
theorem alpha_part_603_9 : alphaPart 603 9 = 6275724865481607764965205 := by decide +kernel
theorem alpha_part_603_10 : alphaPart 603 10 = 6880176339053305762001221 := by decide +kernel
theorem alpha_part_603_11 : alphaPart 603 11 = 7202309319727078789063167 := by decide +kernel
theorem alpha_part_603_12 : alphaPart 603 12 = 6235636335916237017387492 := by decide +kernel
theorem alpha_part_603_13 : alphaPart 603 13 = 7923172937234714432756950 := by decide +kernel
theorem alpha_part_603_14 : alphaPart 603 14 = 9940553488114252294831715 := by decide +kernel
theorem alpha_part_603_15 : alphaPart 603 15 = 8072144478325573436077964 := by decide +kernel
theorem alpha_part_603_16 : alphaPart 603 16 = 5696338736033835061251048 := by decide +kernel
theorem alpha_part_603_17 : alphaPart 603 17 = 8101974416238580999902382 := by decide +kernel
theorem alpha_part_603_18 : alphaPart 603 18 = 6339902848430646097432427 := by decide +kernel
theorem alpha_part_603_19 : alphaPart 603 19 = 8932369696511012519211885 := by decide +kernel
theorem alpha_part_603_20 : alphaPart 603 20 = 8221917599464525451128633 := by decide +kernel
theorem alpha_part_603_21 : alphaPart 603 21 = 8332825492598885058341878 := by decide +kernel
theorem alpha_part_603_22 : alphaPart 603 22 = 6009311337561613244093767 := by decide +kernel
theorem alpha_part_603_23 : alphaPart 603 23 = 6286696510161354122534009 := by decide +kernel
theorem alpha_part_603_24 : alphaPart 603 24 = 7654033587938037068872150 := by decide +kernel
theorem alpha_part_603_25 : alphaPart 603 25 = 9048656572013078038089634 := by decide +kernel
theorem alpha_part_603_26 : alphaPart 603 26 = 7251282627451896257429169 := by decide +kernel

theorem alpha_row_603 : alphaRow 603 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_603_0, alpha_part_603_1, alpha_part_603_2, alpha_part_603_3, alpha_part_603_4, alpha_part_603_5, alpha_part_603_6, alpha_part_603_7, alpha_part_603_8, alpha_part_603_9, alpha_part_603_10, alpha_part_603_11, alpha_part_603_12, alpha_part_603_13, alpha_part_603_14, alpha_part_603_15, alpha_part_603_16, alpha_part_603_17, alpha_part_603_18, alpha_part_603_19, alpha_part_603_20, alpha_part_603_21, alpha_part_603_22, alpha_part_603_23, alpha_part_603_24, alpha_part_603_25, alpha_part_603_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
