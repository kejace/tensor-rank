module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized263 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177785314956138618986137658 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_263 (col : Nat) : specialized263 col = jrNat 263 col := by
  rfl

def alphaSpecial263 (b : Nat) : Nat :=
  sumNat (fun j => (specialized263 (20*b+j) - if 263 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_263 (b : Nat) : alphaPart 263 b = alphaSpecial263 b := by
  unfold alphaPart alphaSpecial263
  simp only [specialized_correct_263]

theorem alpha_part_263_0 : alphaPart 263 0 = 5415917295625029890238180 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_1 : alphaPart 263 1 = 6497642799322221895515129 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_2 : alphaPart 263 2 = 5381897687727173675865753 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_3 : alphaPart 263 3 = 3039794601565939178431819 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_4 : alphaPart 263 4 = 4719577348945011370877045 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_5 : alphaPart 263 5 = 3746346458759786958623155 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_6 : alphaPart 263 6 = 5048234011590664834341261 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_7 : alphaPart 263 7 = 6466415840037697188085309 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_8 : alphaPart 263 8 = 6393789707563837066782913 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_9 : alphaPart 263 9 = 3761178564841859134162136 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_10 : alphaPart 263 10 = 4885120095997426474240131 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_11 : alphaPart 263 11 = 4314210291191894166581766 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_12 : alphaPart 263 12 = 5735268854010801988688486 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_13 : alphaPart 263 13 = 4921383761865561855273463 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_14 : alphaPart 263 14 = 5352455832250236907540728 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_15 : alphaPart 263 15 = 6630819346895690509640699 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_16 : alphaPart 263 16 = 4622487930550744168364910 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_17 : alphaPart 263 17 = 4767938918158018588694194 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_18 : alphaPart 263 18 = 5907635202625590115685834 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_19 : alphaPart 263 19 = 4888805232174241518828502 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_20 : alphaPart 263 20 = 4834193851301915201744619 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_21 : alphaPart 263 21 = 5269069026238131924757725 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_22 : alphaPart 263 22 = 4487178552774438505021535 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_23 : alphaPart 263 23 = 5550552878540685061772271 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_24 : alphaPart 263 24 = 3958153691301634538021757 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_25 : alphaPart 263 25 = 5950762301166009006518070 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_26 : alphaPart 263 26 = 5567116131822272643294787 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_27 : alphaPart 263 27 = 5414864596009324563838397 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_28 : alphaPart 263 28 = 5553585753056631822209092 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_29 : alphaPart 263 29 = 5630697586578824474410794 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_30 : alphaPart 263 30 = 4353809155766199391037963 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_31 : alphaPart 263 31 = 5294996569761878153741618 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_32 : alphaPart 263 32 = 5387743654032232308766329 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_33 : alphaPart 263 33 = 4162246069883378223171576 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_34 : alphaPart 263 34 = 5464296068148088766883182 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_35 : alphaPart 263 35 = 5613956564932014648854096 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_36 : alphaPart 263 36 = 5858405651791457560996662 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_37 : alphaPart 263 37 = 5396829703462566514728431 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_38 : alphaPart 263 38 = 5804864699077689258812261 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_39 : alphaPart 263 39 = 6144315088516709565118709 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_40 : alphaPart 263 40 = 5052904875715953793560875 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_41 : alphaPart 263 41 = 6706847750809420362297195 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_42 : alphaPart 263 42 = 5101980037642671230163929 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_43 : alphaPart 263 43 = 5983128324583643840117249 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_44 : alphaPart 263 44 = 4790047875155710241385062 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_45 : alphaPart 263 45 = 5056853045889350496737913 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_46 : alphaPart 263 46 = 4587039406817599875810724 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_47 : alphaPart 263 47 = 4227752518780828871313900 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_48 : alphaPart 263 48 = 4279452564004824493660652 := by
  rw [alpha_special_eq_263]
  decide +kernel
theorem alpha_part_263_49 : alphaPart 263 49 = 5540339268219339660956409 := by
  rw [alpha_special_eq_263]
  decide +kernel

def alphaValues263 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5415917295625029890238180 else (if b < 2 then 6497642799322221895515129 else 5381897687727173675865753)) else (if b < 4 then 3039794601565939178431819 else (if b < 5 then 4719577348945011370877045 else 3746346458759786958623155))) else (if b < 9 then (if b < 7 then 5048234011590664834341261 else (if b < 8 then 6466415840037697188085309 else 6393789707563837066782913)) else (if b < 10 then 3761178564841859134162136 else (if b < 11 then 4885120095997426474240131 else 4314210291191894166581766)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5735268854010801988688486 else (if b < 14 then 4921383761865561855273463 else 5352455832250236907540728)) else (if b < 16 then 6630819346895690509640699 else (if b < 17 then 4622487930550744168364910 else 4767938918158018588694194))) else (if b < 21 then (if b < 19 then 5907635202625590115685834 else (if b < 20 then 4888805232174241518828502 else 4834193851301915201744619)) else (if b < 23 then (if b < 22 then 5269069026238131924757725 else 4487178552774438505021535) else (if b < 24 then 5550552878540685061772271 else 3958153691301634538021757))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5950762301166009006518070 else (if b < 27 then 5567116131822272643294787 else 5414864596009324563838397)) else (if b < 29 then 5553585753056631822209092 else (if b < 30 then 5630697586578824474410794 else 4353809155766199391037963))) else (if b < 34 then (if b < 32 then 5294996569761878153741618 else (if b < 33 then 5387743654032232308766329 else 4162246069883378223171576)) else (if b < 35 then 5464296068148088766883182 else (if b < 36 then 5613956564932014648854096 else 5858405651791457560996662)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5396829703462566514728431 else (if b < 39 then 5804864699077689258812261 else 6144315088516709565118709)) else (if b < 41 then 5052904875715953793560875 else (if b < 42 then 6706847750809420362297195 else 5101980037642671230163929))) else (if b < 46 then (if b < 44 then 5983128324583643840117249 else (if b < 45 then 4790047875155710241385062 else 5056853045889350496737913)) else (if b < 48 then (if b < 47 then 4587039406817599875810724 else 4227752518780828871313900) else (if b < 49 then 4279452564004824493660652 else 5540339268219339660956409))))))

theorem alpha_row_263 : alphaRow 263 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 263 380000000000000000000000000 alphaValues263
  · intro b
    fin_cases b
    · exact alpha_part_263_0
    · exact alpha_part_263_1
    · exact alpha_part_263_2
    · exact alpha_part_263_3
    · exact alpha_part_263_4
    · exact alpha_part_263_5
    · exact alpha_part_263_6
    · exact alpha_part_263_7
    · exact alpha_part_263_8
    · exact alpha_part_263_9
    · exact alpha_part_263_10
    · exact alpha_part_263_11
    · exact alpha_part_263_12
    · exact alpha_part_263_13
    · exact alpha_part_263_14
    · exact alpha_part_263_15
    · exact alpha_part_263_16
    · exact alpha_part_263_17
    · exact alpha_part_263_18
    · exact alpha_part_263_19
    · exact alpha_part_263_20
    · exact alpha_part_263_21
    · exact alpha_part_263_22
    · exact alpha_part_263_23
    · exact alpha_part_263_24
    · exact alpha_part_263_25
    · exact alpha_part_263_26
    · exact alpha_part_263_27
    · exact alpha_part_263_28
    · exact alpha_part_263_29
    · exact alpha_part_263_30
    · exact alpha_part_263_31
    · exact alpha_part_263_32
    · exact alpha_part_263_33
    · exact alpha_part_263_34
    · exact alpha_part_263_35
    · exact alpha_part_263_36
    · exact alpha_part_263_37
    · exact alpha_part_263_38
    · exact alpha_part_263_39
    · exact alpha_part_263_40
    · exact alpha_part_263_41
    · exact alpha_part_263_42
    · exact alpha_part_263_43
    · exact alpha_part_263_44
    · exact alpha_part_263_45
    · exact alpha_part_263_46
    · exact alpha_part_263_47
    · exact alpha_part_263_48
    · exact alpha_part_263_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
