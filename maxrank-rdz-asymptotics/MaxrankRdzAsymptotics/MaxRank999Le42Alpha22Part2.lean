module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_360_0 : alphaPart 360 0 = 7841098894020180288929129 := by decide +kernel
theorem alpha_part_360_1 : alphaPart 360 1 = 6729703038232397889172431 := by decide +kernel
theorem alpha_part_360_2 : alphaPart 360 2 = 6355758870264322111621457 := by decide +kernel
theorem alpha_part_360_3 : alphaPart 360 3 = 7769060692440870576164950 := by decide +kernel
theorem alpha_part_360_4 : alphaPart 360 4 = 6415474114283734912522429 := by decide +kernel
theorem alpha_part_360_5 : alphaPart 360 5 = 6096484668930504954622513 := by decide +kernel
theorem alpha_part_360_6 : alphaPart 360 6 = 6299028915425828426997209 := by decide +kernel
theorem alpha_part_360_7 : alphaPart 360 7 = 5808294634718643105004876 := by decide +kernel
theorem alpha_part_360_8 : alphaPart 360 8 = 5930097125613991913607247 := by decide +kernel
theorem alpha_part_360_9 : alphaPart 360 9 = 5993228176139974273638580 := by decide +kernel
theorem alpha_part_360_10 : alphaPart 360 10 = 6899307211135570741170107 := by decide +kernel
theorem alpha_part_360_11 : alphaPart 360 11 = 6414311533504052757499696 := by decide +kernel
theorem alpha_part_360_12 : alphaPart 360 12 = 5890554439201685995599122 := by decide +kernel
theorem alpha_part_360_13 : alphaPart 360 13 = 6546739664261666711352597 := by decide +kernel
theorem alpha_part_360_14 : alphaPart 360 14 = 6219745181499439252392398 := by decide +kernel
theorem alpha_part_360_15 : alphaPart 360 15 = 6801193611345220225491776 := by decide +kernel
theorem alpha_part_360_16 : alphaPart 360 16 = 5326598960383713862026223 := by decide +kernel
theorem alpha_part_360_17 : alphaPart 360 17 = 5946659317950314443389701 := by decide +kernel
theorem alpha_part_360_18 : alphaPart 360 18 = 5350110976745070044994119 := by decide +kernel
theorem alpha_part_360_19 : alphaPart 360 19 = 6377313659402310118438107 := by decide +kernel
theorem alpha_part_360_20 : alphaPart 360 20 = 4778270936638003044050393 := by decide +kernel
theorem alpha_part_360_21 : alphaPart 360 21 = 5755714507904799697871682 := by decide +kernel
theorem alpha_part_360_22 : alphaPart 360 22 = 6008584388390934757950044 := by decide +kernel
theorem alpha_part_360_23 : alphaPart 360 23 = 6015723985140065040334324 := by decide +kernel
theorem alpha_part_360_24 : alphaPart 360 24 = 6001127679358769803766010 := by decide +kernel
theorem alpha_part_360_25 : alphaPart 360 25 = 7245390622896180496459738 := by decide +kernel
theorem alpha_part_360_26 : alphaPart 360 26 = 5238902246860977667882202 := by decide +kernel

theorem alpha_row_360 : alphaRow 360 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_360_0, alpha_part_360_1, alpha_part_360_2, alpha_part_360_3, alpha_part_360_4, alpha_part_360_5, alpha_part_360_6, alpha_part_360_7, alpha_part_360_8, alpha_part_360_9, alpha_part_360_10, alpha_part_360_11, alpha_part_360_12, alpha_part_360_13, alpha_part_360_14, alpha_part_360_15, alpha_part_360_16, alpha_part_360_17, alpha_part_360_18, alpha_part_360_19, alpha_part_360_20, alpha_part_360_21, alpha_part_360_22, alpha_part_360_23, alpha_part_360_24, alpha_part_360_25, alpha_part_360_26]
  decide +kernel

theorem alpha_part_361_0 : alphaPart 361 0 = 4780584698446082547536978 := by decide +kernel
theorem alpha_part_361_1 : alphaPart 361 1 = 5011871833939887834636663 := by decide +kernel
theorem alpha_part_361_2 : alphaPart 361 2 = 6438595594130500666735338 := by decide +kernel
theorem alpha_part_361_3 : alphaPart 361 3 = 6549511444203231591547726 := by decide +kernel
theorem alpha_part_361_4 : alphaPart 361 4 = 5910549942562899857618673 := by decide +kernel
theorem alpha_part_361_5 : alphaPart 361 5 = 6977095874812056844657383 := by decide +kernel
theorem alpha_part_361_6 : alphaPart 361 6 = 5545549780238243241290662 := by decide +kernel
theorem alpha_part_361_7 : alphaPart 361 7 = 6344234881822566840865986 := by decide +kernel
theorem alpha_part_361_8 : alphaPart 361 8 = 6863264985380889064925934 := by decide +kernel
theorem alpha_part_361_9 : alphaPart 361 9 = 5942382002943790100610032 := by decide +kernel
theorem alpha_part_361_10 : alphaPart 361 10 = 6179258207291287187139472 := by decide +kernel
theorem alpha_part_361_11 : alphaPart 361 11 = 4635990103604647097223505 := by decide +kernel
theorem alpha_part_361_12 : alphaPart 361 12 = 5265782232501169505389479 := by decide +kernel
theorem alpha_part_361_13 : alphaPart 361 13 = 5757039457659960781770690 := by decide +kernel
theorem alpha_part_361_14 : alphaPart 361 14 = 5466417723329006991427420 := by decide +kernel
theorem alpha_part_361_15 : alphaPart 361 15 = 6087061665502545382766452 := by decide +kernel
theorem alpha_part_361_16 : alphaPart 361 16 = 7258467246205597868830711 := by decide +kernel
theorem alpha_part_361_17 : alphaPart 361 17 = 5616711318428148116756793 := by decide +kernel
theorem alpha_part_361_18 : alphaPart 361 18 = 5062933894322617064426417 := by decide +kernel
theorem alpha_part_361_19 : alphaPart 361 19 = 6237569550739592297476780 := by decide +kernel
theorem alpha_part_361_20 : alphaPart 361 20 = 4823930908447282261071340 := by decide +kernel
theorem alpha_part_361_21 : alphaPart 361 21 = 5006915140880250397268650 := by decide +kernel
theorem alpha_part_361_22 : alphaPart 361 22 = 6393469282267539930737179 := by decide +kernel
theorem alpha_part_361_23 : alphaPart 361 23 = 7560409771729653224194952 := by decide +kernel
theorem alpha_part_361_24 : alphaPart 361 24 = 6482474657634063945211978 := by decide +kernel
theorem alpha_part_361_25 : alphaPart 361 25 = 7475988081346776828135113 := by decide +kernel
theorem alpha_part_361_26 : alphaPart 361 26 = 7042658154537748333073420 := by decide +kernel

theorem alpha_row_361 : alphaRow 361 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_361_0, alpha_part_361_1, alpha_part_361_2, alpha_part_361_3, alpha_part_361_4, alpha_part_361_5, alpha_part_361_6, alpha_part_361_7, alpha_part_361_8, alpha_part_361_9, alpha_part_361_10, alpha_part_361_11, alpha_part_361_12, alpha_part_361_13, alpha_part_361_14, alpha_part_361_15, alpha_part_361_16, alpha_part_361_17, alpha_part_361_18, alpha_part_361_19, alpha_part_361_20, alpha_part_361_21, alpha_part_361_22, alpha_part_361_23, alpha_part_361_24, alpha_part_361_25, alpha_part_361_26]
  decide +kernel

theorem alpha_part_362_0 : alphaPart 362 0 = 6560630772567656635208727 := by decide +kernel
theorem alpha_part_362_1 : alphaPart 362 1 = 7051977281510777708677226 := by decide +kernel
theorem alpha_part_362_2 : alphaPart 362 2 = 7189879943358099605165957 := by decide +kernel
theorem alpha_part_362_3 : alphaPart 362 3 = 5897001838142956086589399 := by decide +kernel
theorem alpha_part_362_4 : alphaPart 362 4 = 6967861396066209109528231 := by decide +kernel
theorem alpha_part_362_5 : alphaPart 362 5 = 7066704623495676837574917 := by decide +kernel
theorem alpha_part_362_6 : alphaPart 362 6 = 7418109107978124414065953 := by decide +kernel
theorem alpha_part_362_7 : alphaPart 362 7 = 5785046128308062379641384 := by decide +kernel
theorem alpha_part_362_8 : alphaPart 362 8 = 5603934838113460841499918 := by decide +kernel
theorem alpha_part_362_9 : alphaPart 362 9 = 5717105130067815240954792 := by decide +kernel
theorem alpha_part_362_10 : alphaPart 362 10 = 8616593834659536170716572 := by decide +kernel
theorem alpha_part_362_11 : alphaPart 362 11 = 7357811982810568808832346 := by decide +kernel
theorem alpha_part_362_12 : alphaPart 362 12 = 7255261560433220622071925 := by decide +kernel
theorem alpha_part_362_13 : alphaPart 362 13 = 5718213067840704333602434 := by decide +kernel
theorem alpha_part_362_14 : alphaPart 362 14 = 5646730924363252751515246 := by decide +kernel
theorem alpha_part_362_15 : alphaPart 362 15 = 6401933220693957552357883 := by decide +kernel
theorem alpha_part_362_16 : alphaPart 362 16 = 6463666028534209863123796 := by decide +kernel
theorem alpha_part_362_17 : alphaPart 362 17 = 6627937370703929528412604 := by decide +kernel
theorem alpha_part_362_18 : alphaPart 362 18 = 6039198030046836930969965 := by decide +kernel
theorem alpha_part_362_19 : alphaPart 362 19 = 6738727081956575491050180 := by decide +kernel
theorem alpha_part_362_20 : alphaPart 362 20 = 7266218660137151048171471 := by decide +kernel
theorem alpha_part_362_21 : alphaPart 362 21 = 6150470575818279725199686 := by decide +kernel
theorem alpha_part_362_22 : alphaPart 362 22 = 7117561304078485411397835 := by decide +kernel
theorem alpha_part_362_23 : alphaPart 362 23 = 5733771945424755592048599 := by decide +kernel
theorem alpha_part_362_24 : alphaPart 362 24 = 5856131465720947584534010 := by decide +kernel
theorem alpha_part_362_25 : alphaPart 362 25 = 6520995690954794417006757 := by decide +kernel
theorem alpha_part_362_26 : alphaPart 362 26 = 5068118135418594693241147 := by decide +kernel

theorem alpha_row_362 : alphaRow 362 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_362_0, alpha_part_362_1, alpha_part_362_2, alpha_part_362_3, alpha_part_362_4, alpha_part_362_5, alpha_part_362_6, alpha_part_362_7, alpha_part_362_8, alpha_part_362_9, alpha_part_362_10, alpha_part_362_11, alpha_part_362_12, alpha_part_362_13, alpha_part_362_14, alpha_part_362_15, alpha_part_362_16, alpha_part_362_17, alpha_part_362_18, alpha_part_362_19, alpha_part_362_20, alpha_part_362_21, alpha_part_362_22, alpha_part_362_23, alpha_part_362_24, alpha_part_362_25, alpha_part_362_26]
  decide +kernel

theorem alpha_part_363_0 : alphaPart 363 0 = 7170239133646399659599845 := by decide +kernel
theorem alpha_part_363_1 : alphaPart 363 1 = 7534549427863781822239447 := by decide +kernel
theorem alpha_part_363_2 : alphaPart 363 2 = 9264902983108489296840156 := by decide +kernel
theorem alpha_part_363_3 : alphaPart 363 3 = 6548760691615890542317654 := by decide +kernel
theorem alpha_part_363_4 : alphaPart 363 4 = 6856474929369407071594460 := by decide +kernel
theorem alpha_part_363_5 : alphaPart 363 5 = 5100722196447441235571112 := by decide +kernel
theorem alpha_part_363_6 : alphaPart 363 6 = 8437110349166054052980907 := by decide +kernel
theorem alpha_part_363_7 : alphaPart 363 7 = 6392967810504479560848921 := by decide +kernel
theorem alpha_part_363_8 : alphaPart 363 8 = 6055730590670829067092276 := by decide +kernel
theorem alpha_part_363_9 : alphaPart 363 9 = 7212877082376754986543280 := by decide +kernel
theorem alpha_part_363_10 : alphaPart 363 10 = 8268197742952289159634077 := by decide +kernel
theorem alpha_part_363_11 : alphaPart 363 11 = 6691872450066908173119176 := by decide +kernel
theorem alpha_part_363_12 : alphaPart 363 12 = 5829660834542379450449189 := by decide +kernel
theorem alpha_part_363_13 : alphaPart 363 13 = 7514405910609244875161596 := by decide +kernel
theorem alpha_part_363_14 : alphaPart 363 14 = 7391744174839816910193308 := by decide +kernel
theorem alpha_part_363_15 : alphaPart 363 15 = 6109485973847903327166802 := by decide +kernel
theorem alpha_part_363_16 : alphaPart 363 16 = 7260336399400881629967428 := by decide +kernel
theorem alpha_part_363_17 : alphaPart 363 17 = 7220231225167286263499880 := by decide +kernel
theorem alpha_part_363_18 : alphaPart 363 18 = 9284713965033875232242558 := by decide +kernel
theorem alpha_part_363_19 : alphaPart 363 19 = 7597313184817556134902443 := by decide +kernel
theorem alpha_part_363_20 : alphaPart 363 20 = 7702453683925091109495880 := by decide +kernel
theorem alpha_part_363_21 : alphaPart 363 21 = 7829017892499978799359887 := by decide +kernel
theorem alpha_part_363_22 : alphaPart 363 22 = 9019732685488445728852968 := by decide +kernel
theorem alpha_part_363_23 : alphaPart 363 23 = 7530027498541297804839807 := by decide +kernel
theorem alpha_part_363_24 : alphaPart 363 24 = 7871293792583110959728956 := by decide +kernel
theorem alpha_part_363_25 : alphaPart 363 25 = 8392491466941673777331492 := by decide +kernel
theorem alpha_part_363_26 : alphaPart 363 26 = 7905896387284623878291349 := by decide +kernel

theorem alpha_row_363 : alphaRow 363 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_363_0, alpha_part_363_1, alpha_part_363_2, alpha_part_363_3, alpha_part_363_4, alpha_part_363_5, alpha_part_363_6, alpha_part_363_7, alpha_part_363_8, alpha_part_363_9, alpha_part_363_10, alpha_part_363_11, alpha_part_363_12, alpha_part_363_13, alpha_part_363_14, alpha_part_363_15, alpha_part_363_16, alpha_part_363_17, alpha_part_363_18, alpha_part_363_19, alpha_part_363_20, alpha_part_363_21, alpha_part_363_22, alpha_part_363_23, alpha_part_363_24, alpha_part_363_25, alpha_part_363_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
