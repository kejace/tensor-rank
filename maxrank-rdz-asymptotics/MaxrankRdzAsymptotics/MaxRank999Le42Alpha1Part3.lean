module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_28_0 : alphaPart 28 0 = 9515018411171159165910873 := by decide +kernel
theorem alpha_part_28_1 : alphaPart 28 1 = 8623325537474251959910629 := by decide +kernel
theorem alpha_part_28_2 : alphaPart 28 2 = 8212818753677296971244138 := by decide +kernel
theorem alpha_part_28_3 : alphaPart 28 3 = 10992973157952754912716119 := by decide +kernel
theorem alpha_part_28_4 : alphaPart 28 4 = 9078263513399204875540719 := by decide +kernel
theorem alpha_part_28_5 : alphaPart 28 5 = 9257053466550905870152067 := by decide +kernel
theorem alpha_part_28_6 : alphaPart 28 6 = 7837946415482670891717399 := by decide +kernel
theorem alpha_part_28_7 : alphaPart 28 7 = 10291361451403305099620910 := by decide +kernel
theorem alpha_part_28_8 : alphaPart 28 8 = 9113883362274679425021379 := by decide +kernel
theorem alpha_part_28_9 : alphaPart 28 9 = 9151777103275972438997249 := by decide +kernel
theorem alpha_part_28_10 : alphaPart 28 10 = 10842186752223860025092984 := by decide +kernel
theorem alpha_part_28_11 : alphaPart 28 11 = 9209593082312247661679317 := by decide +kernel
theorem alpha_part_28_12 : alphaPart 28 12 = 7645232065383803439836178 := by decide +kernel
theorem alpha_part_28_13 : alphaPart 28 13 = 10481375239233005037041061 := by decide +kernel
theorem alpha_part_28_14 : alphaPart 28 14 = 8557591032124469899119214 := by decide +kernel
theorem alpha_part_28_15 : alphaPart 28 15 = 10523143102956186260130564 := by decide +kernel
theorem alpha_part_28_16 : alphaPart 28 16 = 7566419525574427071903963 := by decide +kernel
theorem alpha_part_28_17 : alphaPart 28 17 = 6849591997105042548835687 := by decide +kernel
theorem alpha_part_28_18 : alphaPart 28 18 = 10347267083267654597276210 := by decide +kernel
theorem alpha_part_28_19 : alphaPart 28 19 = 9150563709545354638494750 := by decide +kernel
theorem alpha_part_28_20 : alphaPart 28 20 = 7785389543456020383067657 := by decide +kernel
theorem alpha_part_28_21 : alphaPart 28 21 = 9512619162304983765391103 := by decide +kernel
theorem alpha_part_28_22 : alphaPart 28 22 = 6604616980841063785488550 := by decide +kernel
theorem alpha_part_28_23 : alphaPart 28 23 = 8896327282183259578446782 := by decide +kernel
theorem alpha_part_28_24 : alphaPart 28 24 = 8444673900313235251824543 := by decide +kernel
theorem alpha_part_28_25 : alphaPart 28 25 = 9936623986467992805914170 := by decide +kernel
theorem alpha_part_28_26 : alphaPart 28 26 = 8920799431971676418275778 := by decide +kernel

theorem alpha_row_28 : alphaRow 28 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_28_0, alpha_part_28_1, alpha_part_28_2, alpha_part_28_3, alpha_part_28_4, alpha_part_28_5, alpha_part_28_6, alpha_part_28_7, alpha_part_28_8, alpha_part_28_9, alpha_part_28_10, alpha_part_28_11, alpha_part_28_12, alpha_part_28_13, alpha_part_28_14, alpha_part_28_15, alpha_part_28_16, alpha_part_28_17, alpha_part_28_18, alpha_part_28_19, alpha_part_28_20, alpha_part_28_21, alpha_part_28_22, alpha_part_28_23, alpha_part_28_24, alpha_part_28_25, alpha_part_28_26]
  decide +kernel

theorem alpha_part_29_0 : alphaPart 29 0 = 9168058308232260722967457 := by decide +kernel
theorem alpha_part_29_1 : alphaPart 29 1 = 7596313842126303149441695 := by decide +kernel
theorem alpha_part_29_2 : alphaPart 29 2 = 9984236391203597697472372 := by decide +kernel
theorem alpha_part_29_3 : alphaPart 29 3 = 7544227826242603256269272 := by decide +kernel
theorem alpha_part_29_4 : alphaPart 29 4 = 7595732780471629787904143 := by decide +kernel
theorem alpha_part_29_5 : alphaPart 29 5 = 9209250204850398521032501 := by decide +kernel
theorem alpha_part_29_6 : alphaPart 29 6 = 7837267526513881522453867 := by decide +kernel
theorem alpha_part_29_7 : alphaPart 29 7 = 7840923509385256495932499 := by decide +kernel
theorem alpha_part_29_8 : alphaPart 29 8 = 9269526308728492745585473 := by decide +kernel
theorem alpha_part_29_9 : alphaPart 29 9 = 8840184678947666600815535 := by decide +kernel
theorem alpha_part_29_10 : alphaPart 29 10 = 6641736800634672065846070 := by decide +kernel
theorem alpha_part_29_11 : alphaPart 29 11 = 10432632807385268128259585 := by decide +kernel
theorem alpha_part_29_12 : alphaPart 29 12 = 7487402540446381248612471 := by decide +kernel
theorem alpha_part_29_13 : alphaPart 29 13 = 8157641563150363522996067 := by decide +kernel
theorem alpha_part_29_14 : alphaPart 29 14 = 7784718123932471980306496 := by decide +kernel
theorem alpha_part_29_15 : alphaPart 29 15 = 7843217274832402751700723 := by decide +kernel
theorem alpha_part_29_16 : alphaPart 29 16 = 7219181842025995446953302 := by decide +kernel
theorem alpha_part_29_17 : alphaPart 29 17 = 8153353817019591540437347 := by decide +kernel
theorem alpha_part_29_18 : alphaPart 29 18 = 7419132920868614553268386 := by decide +kernel
theorem alpha_part_29_19 : alphaPart 29 19 = 5305582291972582816539513 := by decide +kernel
theorem alpha_part_29_20 : alphaPart 29 20 = 5514454739806983767980470 := by decide +kernel
theorem alpha_part_29_21 : alphaPart 29 21 = 7886491975925578670677034 := by decide +kernel
theorem alpha_part_29_22 : alphaPart 29 22 = 7389037704379459877039252 := by decide +kernel
theorem alpha_part_29_23 : alphaPart 29 23 = 9846536887478829398915219 := by decide +kernel
theorem alpha_part_29_24 : alphaPart 29 24 = 6597274453009411758549156 := by decide +kernel
theorem alpha_part_29_25 : alphaPart 29 25 = 8144652708714104911820935 := by decide +kernel
theorem alpha_part_29_26 : alphaPart 29 26 = 6830489393445395478313786 := by decide +kernel

theorem alpha_row_29 : alphaRow 29 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_29_0, alpha_part_29_1, alpha_part_29_2, alpha_part_29_3, alpha_part_29_4, alpha_part_29_5, alpha_part_29_6, alpha_part_29_7, alpha_part_29_8, alpha_part_29_9, alpha_part_29_10, alpha_part_29_11, alpha_part_29_12, alpha_part_29_13, alpha_part_29_14, alpha_part_29_15, alpha_part_29_16, alpha_part_29_17, alpha_part_29_18, alpha_part_29_19, alpha_part_29_20, alpha_part_29_21, alpha_part_29_22, alpha_part_29_23, alpha_part_29_24, alpha_part_29_25, alpha_part_29_26]
  decide +kernel

theorem alpha_part_30_0 : alphaPart 30 0 = 7741299387266389555890881 := by decide +kernel
theorem alpha_part_30_1 : alphaPart 30 1 = 8602148785000717761218456 := by decide +kernel
theorem alpha_part_30_2 : alphaPart 30 2 = 8375222021080492588708693 := by decide +kernel
theorem alpha_part_30_3 : alphaPart 30 3 = 8896461373826107219583973 := by decide +kernel
theorem alpha_part_30_4 : alphaPart 30 4 = 10049276178680228762652850 := by decide +kernel
theorem alpha_part_30_5 : alphaPart 30 5 = 6887280051222905156195013 := by decide +kernel
theorem alpha_part_30_6 : alphaPart 30 6 = 7956920540014986636190183 := by decide +kernel
theorem alpha_part_30_7 : alphaPart 30 7 = 6909116431727894822099703 := by decide +kernel
theorem alpha_part_30_8 : alphaPart 30 8 = 6924243960045872048086889 := by decide +kernel
theorem alpha_part_30_9 : alphaPart 30 9 = 8490632952159416114653190 := by decide +kernel
theorem alpha_part_30_10 : alphaPart 30 10 = 6953474876762039415578110 := by decide +kernel
theorem alpha_part_30_11 : alphaPart 30 11 = 7930299268735624285863329 := by decide +kernel
theorem alpha_part_30_12 : alphaPart 30 12 = 7475511922730983658195287 := by decide +kernel
theorem alpha_part_30_13 : alphaPart 30 13 = 6205458045764879597861894 := by decide +kernel
theorem alpha_part_30_14 : alphaPart 30 14 = 6443146421054391422489578 := by decide +kernel
theorem alpha_part_30_15 : alphaPart 30 15 = 7948250772326194133233652 := by decide +kernel
theorem alpha_part_30_16 : alphaPart 30 16 = 7182909279894833052008319 := by decide +kernel
theorem alpha_part_30_17 : alphaPart 30 17 = 6064290758635177883261107 := by decide +kernel
theorem alpha_part_30_18 : alphaPart 30 18 = 7084247198670140305170073 := by decide +kernel
theorem alpha_part_30_19 : alphaPart 30 19 = 7129344881405526189715195 := by decide +kernel
theorem alpha_part_30_20 : alphaPart 30 20 = 7054794104373745800255232 := by decide +kernel
theorem alpha_part_30_21 : alphaPart 30 21 = 7358155235554678775889659 := by decide +kernel
theorem alpha_part_30_22 : alphaPart 30 22 = 6725367775565957657851672 := by decide +kernel
theorem alpha_part_30_23 : alphaPart 30 23 = 7831321151179618323162857 := by decide +kernel
theorem alpha_part_30_24 : alphaPart 30 24 = 6674745506619987022611975 := by decide +kernel
theorem alpha_part_30_25 : alphaPart 30 25 = 8889135613269294779326254 := by decide +kernel
theorem alpha_part_30_26 : alphaPart 30 26 = 7335027594634647431207244 := by decide +kernel

theorem alpha_row_30 : alphaRow 30 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_30_0, alpha_part_30_1, alpha_part_30_2, alpha_part_30_3, alpha_part_30_4, alpha_part_30_5, alpha_part_30_6, alpha_part_30_7, alpha_part_30_8, alpha_part_30_9, alpha_part_30_10, alpha_part_30_11, alpha_part_30_12, alpha_part_30_13, alpha_part_30_14, alpha_part_30_15, alpha_part_30_16, alpha_part_30_17, alpha_part_30_18, alpha_part_30_19, alpha_part_30_20, alpha_part_30_21, alpha_part_30_22, alpha_part_30_23, alpha_part_30_24, alpha_part_30_25, alpha_part_30_26]
  decide +kernel

theorem alpha_part_31_0 : alphaPart 31 0 = 8031032548716977749099291 := by decide +kernel
theorem alpha_part_31_1 : alphaPart 31 1 = 8640693407676444561981292 := by decide +kernel
theorem alpha_part_31_2 : alphaPart 31 2 = 9046500790513437903128307 := by decide +kernel
theorem alpha_part_31_3 : alphaPart 31 3 = 5124900246363715518655112 := by decide +kernel
theorem alpha_part_31_4 : alphaPart 31 4 = 8053709667943155719205550 := by decide +kernel
theorem alpha_part_31_5 : alphaPart 31 5 = 7354923897934779494353494 := by decide +kernel
theorem alpha_part_31_6 : alphaPart 31 6 = 7708942919408293258181766 := by decide +kernel
theorem alpha_part_31_7 : alphaPart 31 7 = 9492913845095458830370738 := by decide +kernel
theorem alpha_part_31_8 : alphaPart 31 8 = 5732642649642562534925449 := by decide +kernel
theorem alpha_part_31_9 : alphaPart 31 9 = 7120130873579517040620713 := by decide +kernel
theorem alpha_part_31_10 : alphaPart 31 10 = 9108544028922051674018324 := by decide +kernel
theorem alpha_part_31_11 : alphaPart 31 11 = 8143649217267193252476209 := by decide +kernel
theorem alpha_part_31_12 : alphaPart 31 12 = 7905671443731763660138816 := by decide +kernel
theorem alpha_part_31_13 : alphaPart 31 13 = 8131938451431660298799856 := by decide +kernel
theorem alpha_part_31_14 : alphaPart 31 14 = 7860620767949840485770229 := by decide +kernel
theorem alpha_part_31_15 : alphaPart 31 15 = 7345838539221743488355491 := by decide +kernel
theorem alpha_part_31_16 : alphaPart 31 16 = 9830777002609802192418406 := by decide +kernel
theorem alpha_part_31_17 : alphaPart 31 17 = 9173138406110056235182614 := by decide +kernel
theorem alpha_part_31_18 : alphaPart 31 18 = 5359831860545472605748481 := by decide +kernel
theorem alpha_part_31_19 : alphaPart 31 19 = 8088351481147579457607152 := by decide +kernel
theorem alpha_part_31_20 : alphaPart 31 20 = 7658268425632290015591577 := by decide +kernel
theorem alpha_part_31_21 : alphaPart 31 21 = 7631324086813192583386930 := by decide +kernel
theorem alpha_part_31_22 : alphaPart 31 22 = 6798262522747961244621069 := by decide +kernel
theorem alpha_part_31_23 : alphaPart 31 23 = 6964302294885869646912675 := by decide +kernel
theorem alpha_part_31_24 : alphaPart 31 24 = 8003712806244234853818857 := by decide +kernel
theorem alpha_part_31_25 : alphaPart 31 25 = 7745864165508724169726073 := by decide +kernel
theorem alpha_part_31_26 : alphaPart 31 26 = 7921884771098894970842054 := by decide +kernel

theorem alpha_row_31 : alphaRow 31 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_31_0, alpha_part_31_1, alpha_part_31_2, alpha_part_31_3, alpha_part_31_4, alpha_part_31_5, alpha_part_31_6, alpha_part_31_7, alpha_part_31_8, alpha_part_31_9, alpha_part_31_10, alpha_part_31_11, alpha_part_31_12, alpha_part_31_13, alpha_part_31_14, alpha_part_31_15, alpha_part_31_16, alpha_part_31_17, alpha_part_31_18, alpha_part_31_19, alpha_part_31_20, alpha_part_31_21, alpha_part_31_22, alpha_part_31_23, alpha_part_31_24, alpha_part_31_25, alpha_part_31_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
