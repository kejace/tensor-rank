module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_40_0 : alphaPart 40 0 = 6702398126041735051380734 := by decide +kernel
theorem alpha_part_40_1 : alphaPart 40 1 = 6563943793907421633553881 := by decide +kernel
theorem alpha_part_40_2 : alphaPart 40 2 = 8365140084112736227767689 := by decide +kernel
theorem alpha_part_40_3 : alphaPart 40 3 = 8802861931567840971451162 := by decide +kernel
theorem alpha_part_40_4 : alphaPart 40 4 = 5774528113978175664136016 := by decide +kernel
theorem alpha_part_40_5 : alphaPart 40 5 = 7297555603121443711404874 := by decide +kernel
theorem alpha_part_40_6 : alphaPart 40 6 = 6377736107631810417469998 := by decide +kernel
theorem alpha_part_40_7 : alphaPart 40 7 = 6045329105799450993048352 := by decide +kernel
theorem alpha_part_40_8 : alphaPart 40 8 = 6656621021798298112180957 := by decide +kernel
theorem alpha_part_40_9 : alphaPart 40 9 = 7284467419896364678364495 := by decide +kernel
theorem alpha_part_40_10 : alphaPart 40 10 = 7036302127404870238344744 := by decide +kernel
theorem alpha_part_40_11 : alphaPart 40 11 = 6465778390363889811161459 := by decide +kernel
theorem alpha_part_40_12 : alphaPart 40 12 = 7136162661508552415284127 := by decide +kernel
theorem alpha_part_40_13 : alphaPart 40 13 = 9259984450751589020322129 := by decide +kernel
theorem alpha_part_40_14 : alphaPart 40 14 = 6673736630659859540372467 := by decide +kernel
theorem alpha_part_40_15 : alphaPart 40 15 = 5978880470920176523778680 := by decide +kernel
theorem alpha_part_40_16 : alphaPart 40 16 = 6356700737444728055757915 := by decide +kernel
theorem alpha_part_40_17 : alphaPart 40 17 = 6766289452044391090067117 := by decide +kernel
theorem alpha_part_40_18 : alphaPart 40 18 = 6081456990527529411778196 := by decide +kernel
theorem alpha_part_40_19 : alphaPart 40 19 = 9571006248446751888465104 := by decide +kernel
theorem alpha_part_40_20 : alphaPart 40 20 = 7225787197969512025613060 := by decide +kernel
theorem alpha_part_40_21 : alphaPart 40 21 = 6808027010321118352132816 := by decide +kernel
theorem alpha_part_40_22 : alphaPart 40 22 = 7502345494011500404809072 := by decide +kernel
theorem alpha_part_40_23 : alphaPart 40 23 = 6221368962971986630561548 := by decide +kernel
theorem alpha_part_40_24 : alphaPart 40 24 = 8115180601729493731857604 := by decide +kernel
theorem alpha_part_40_25 : alphaPart 40 25 = 5080666459531363722999765 := by decide +kernel
theorem alpha_part_40_26 : alphaPart 40 26 = 7451055157578515790686530 := by decide +kernel

theorem alpha_row_40 : alphaRow 40 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_40_0, alpha_part_40_1, alpha_part_40_2, alpha_part_40_3, alpha_part_40_4, alpha_part_40_5, alpha_part_40_6, alpha_part_40_7, alpha_part_40_8, alpha_part_40_9, alpha_part_40_10, alpha_part_40_11, alpha_part_40_12, alpha_part_40_13, alpha_part_40_14, alpha_part_40_15, alpha_part_40_16, alpha_part_40_17, alpha_part_40_18, alpha_part_40_19, alpha_part_40_20, alpha_part_40_21, alpha_part_40_22, alpha_part_40_23, alpha_part_40_24, alpha_part_40_25, alpha_part_40_26]
  decide +kernel

theorem alpha_part_41_0 : alphaPart 41 0 = 6465597694694247422923092 := by decide +kernel
theorem alpha_part_41_1 : alphaPart 41 1 = 7873525242543525179000423 := by decide +kernel
theorem alpha_part_41_2 : alphaPart 41 2 = 6968301373439132992624499 := by decide +kernel
theorem alpha_part_41_3 : alphaPart 41 3 = 6409891908248078894621677 := by decide +kernel
theorem alpha_part_41_4 : alphaPart 41 4 = 5925127339932514310289297 := by decide +kernel
theorem alpha_part_41_5 : alphaPart 41 5 = 8729699626183264781952110 := by decide +kernel
theorem alpha_part_41_6 : alphaPart 41 6 = 5187336570949032928220440 := by decide +kernel
theorem alpha_part_41_7 : alphaPart 41 7 = 4623106782517804953637248 := by decide +kernel
theorem alpha_part_41_8 : alphaPart 41 8 = 6795875170529160974942050 := by decide +kernel
theorem alpha_part_41_9 : alphaPart 41 9 = 6968797084663000830956047 := by decide +kernel
theorem alpha_part_41_10 : alphaPart 41 10 = 5404778926908357260160037 := by decide +kernel
theorem alpha_part_41_11 : alphaPart 41 11 = 4414193613339596043264026 := by decide +kernel
theorem alpha_part_41_12 : alphaPart 41 12 = 4819718799136185229394969 := by decide +kernel
theorem alpha_part_41_13 : alphaPart 41 13 = 7159425238259175183315073 := by decide +kernel
theorem alpha_part_41_14 : alphaPart 41 14 = 5219095969901933539107614 := by decide +kernel
theorem alpha_part_41_15 : alphaPart 41 15 = 7791571771362281695396766 := by decide +kernel
theorem alpha_part_41_16 : alphaPart 41 16 = 8079199184193329379872592 := by decide +kernel
theorem alpha_part_41_17 : alphaPart 41 17 = 7442927507004040217399743 := by decide +kernel
theorem alpha_part_41_18 : alphaPart 41 18 = 6041051421745911758915367 := by decide +kernel
theorem alpha_part_41_19 : alphaPart 41 19 = 6785959606822653283380057 := by decide +kernel
theorem alpha_part_41_20 : alphaPart 41 20 = 6548889959902714792609987 := by decide +kernel
theorem alpha_part_41_21 : alphaPart 41 21 = 5760831326240020532925132 := by decide +kernel
theorem alpha_part_41_22 : alphaPart 41 22 = 7376634822162290481786089 := by decide +kernel
theorem alpha_part_41_23 : alphaPart 41 23 = 7367181464143694548409120 := by decide +kernel
theorem alpha_part_41_24 : alphaPart 41 24 = 7728262165856398177708963 := by decide +kernel
theorem alpha_part_41_25 : alphaPart 41 25 = 7625181977217487156350273 := by decide +kernel
theorem alpha_part_41_26 : alphaPart 41 26 = 5854698343041378604635122 := by decide +kernel

theorem alpha_row_41 : alphaRow 41 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_41_0, alpha_part_41_1, alpha_part_41_2, alpha_part_41_3, alpha_part_41_4, alpha_part_41_5, alpha_part_41_6, alpha_part_41_7, alpha_part_41_8, alpha_part_41_9, alpha_part_41_10, alpha_part_41_11, alpha_part_41_12, alpha_part_41_13, alpha_part_41_14, alpha_part_41_15, alpha_part_41_16, alpha_part_41_17, alpha_part_41_18, alpha_part_41_19, alpha_part_41_20, alpha_part_41_21, alpha_part_41_22, alpha_part_41_23, alpha_part_41_24, alpha_part_41_25, alpha_part_41_26]
  decide +kernel

theorem alpha_part_42_0 : alphaPart 42 0 = 5997574933586432957224436 := by decide +kernel
theorem alpha_part_42_1 : alphaPart 42 1 = 6567445984640478904114240 := by decide +kernel
theorem alpha_part_42_2 : alphaPart 42 2 = 5564943294442187908581421 := by decide +kernel
theorem alpha_part_42_3 : alphaPart 42 3 = 7460577969086324889487218 := by decide +kernel
theorem alpha_part_42_4 : alphaPart 42 4 = 6865855870697770556699308 := by decide +kernel
theorem alpha_part_42_5 : alphaPart 42 5 = 7820804939608058993657269 := by decide +kernel
theorem alpha_part_42_6 : alphaPart 42 6 = 7435057323686634882249849 := by decide +kernel
theorem alpha_part_42_7 : alphaPart 42 7 = 5883683450371715433435553 := by decide +kernel
theorem alpha_part_42_8 : alphaPart 42 8 = 5971340450086949745543599 := by decide +kernel
theorem alpha_part_42_9 : alphaPart 42 9 = 5549957205532500924470304 := by decide +kernel
theorem alpha_part_42_10 : alphaPart 42 10 = 6589461895913339313670130 := by decide +kernel
theorem alpha_part_42_11 : alphaPart 42 11 = 9992130381721427817253909 := by decide +kernel
theorem alpha_part_42_12 : alphaPart 42 12 = 7973791441551479673290770 := by decide +kernel
theorem alpha_part_42_13 : alphaPart 42 13 = 7573596345820363267943497 := by decide +kernel
theorem alpha_part_42_14 : alphaPart 42 14 = 6535425718072129668486668 := by decide +kernel
theorem alpha_part_42_15 : alphaPart 42 15 = 5731820005702953758817921 := by decide +kernel
theorem alpha_part_42_16 : alphaPart 42 16 = 4822073105007286444300849 := by decide +kernel
theorem alpha_part_42_17 : alphaPart 42 17 = 7147426728005923479998894 := by decide +kernel
theorem alpha_part_42_18 : alphaPart 42 18 = 7305099668622059915209337 := by decide +kernel
theorem alpha_part_42_19 : alphaPart 42 19 = 6697519187355471731603165 := by decide +kernel
theorem alpha_part_42_20 : alphaPart 42 20 = 8128973256611918443815578 := by decide +kernel
theorem alpha_part_42_21 : alphaPart 42 21 = 7148586076809892176929773 := by decide +kernel
theorem alpha_part_42_22 : alphaPart 42 22 = 7348851433808968960948529 := by decide +kernel
theorem alpha_part_42_23 : alphaPart 42 23 = 7838806050788256181174900 := by decide +kernel
theorem alpha_part_42_24 : alphaPart 42 24 = 5541959271779476821421922 := by decide +kernel
theorem alpha_part_42_25 : alphaPart 42 25 = 7874370214461053218609359 := by decide +kernel
theorem alpha_part_42_26 : alphaPart 42 26 = 8312053344440326883273341 := by decide +kernel

theorem alpha_row_42 : alphaRow 42 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_42_0, alpha_part_42_1, alpha_part_42_2, alpha_part_42_3, alpha_part_42_4, alpha_part_42_5, alpha_part_42_6, alpha_part_42_7, alpha_part_42_8, alpha_part_42_9, alpha_part_42_10, alpha_part_42_11, alpha_part_42_12, alpha_part_42_13, alpha_part_42_14, alpha_part_42_15, alpha_part_42_16, alpha_part_42_17, alpha_part_42_18, alpha_part_42_19, alpha_part_42_20, alpha_part_42_21, alpha_part_42_22, alpha_part_42_23, alpha_part_42_24, alpha_part_42_25, alpha_part_42_26]
  decide +kernel

theorem alpha_part_43_0 : alphaPart 43 0 = 8356222939411790765246309 := by decide +kernel
theorem alpha_part_43_1 : alphaPart 43 1 = 8297169893164352170039599 := by decide +kernel
theorem alpha_part_43_2 : alphaPart 43 2 = 7984165057292552035537475 := by decide +kernel
theorem alpha_part_43_3 : alphaPart 43 3 = 6783408664290593883450764 := by decide +kernel
theorem alpha_part_43_4 : alphaPart 43 4 = 9246947228353876835862443 := by decide +kernel
theorem alpha_part_43_5 : alphaPart 43 5 = 5702415559918263841329672 := by decide +kernel
theorem alpha_part_43_6 : alphaPart 43 6 = 7645645283702832621932955 := by decide +kernel
theorem alpha_part_43_7 : alphaPart 43 7 = 5625598864335979287412171 := by decide +kernel
theorem alpha_part_43_8 : alphaPart 43 8 = 7773694679858403159334275 := by decide +kernel
theorem alpha_part_43_9 : alphaPart 43 9 = 7304488251421088557462625 := by decide +kernel
theorem alpha_part_43_10 : alphaPart 43 10 = 6877848484183935785913169 := by decide +kernel
theorem alpha_part_43_11 : alphaPart 43 11 = 7815596929173589666834007 := by decide +kernel
theorem alpha_part_43_12 : alphaPart 43 12 = 7045703802898423545918063 := by decide +kernel
theorem alpha_part_43_13 : alphaPart 43 13 = 7725656985259695597924869 := by decide +kernel
theorem alpha_part_43_14 : alphaPart 43 14 = 7751766436290043515028533 := by decide +kernel
theorem alpha_part_43_15 : alphaPart 43 15 = 8218547971433094931552293 := by decide +kernel
theorem alpha_part_43_16 : alphaPart 43 16 = 8027089532337263491199567 := by decide +kernel
theorem alpha_part_43_17 : alphaPart 43 17 = 8117512252804391967840968 := by decide +kernel
theorem alpha_part_43_18 : alphaPart 43 18 = 6194881201437327479233588 := by decide +kernel
theorem alpha_part_43_19 : alphaPart 43 19 = 9511959342457862696465811 := by decide +kernel
theorem alpha_part_43_20 : alphaPart 43 20 = 6825406628879689153989927 := by decide +kernel
theorem alpha_part_43_21 : alphaPart 43 21 = 7902947008186334033220147 := by decide +kernel
theorem alpha_part_43_22 : alphaPart 43 22 = 7996087016187825473451123 := by decide +kernel
theorem alpha_part_43_23 : alphaPart 43 23 = 8024855610241916976549356 := by decide +kernel
theorem alpha_part_43_24 : alphaPart 43 24 = 8438510921482948653427625 := by decide +kernel
theorem alpha_part_43_25 : alphaPart 43 25 = 6372295246799761210054894 := by decide +kernel
theorem alpha_part_43_26 : alphaPart 43 26 = 7259403514829016514952228 := by decide +kernel

theorem alpha_row_43 : alphaRow 43 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_43_0, alpha_part_43_1, alpha_part_43_2, alpha_part_43_3, alpha_part_43_4, alpha_part_43_5, alpha_part_43_6, alpha_part_43_7, alpha_part_43_8, alpha_part_43_9, alpha_part_43_10, alpha_part_43_11, alpha_part_43_12, alpha_part_43_13, alpha_part_43_14, alpha_part_43_15, alpha_part_43_16, alpha_part_43_17, alpha_part_43_18, alpha_part_43_19, alpha_part_43_20, alpha_part_43_21, alpha_part_43_22, alpha_part_43_23, alpha_part_43_24, alpha_part_43_25, alpha_part_43_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
