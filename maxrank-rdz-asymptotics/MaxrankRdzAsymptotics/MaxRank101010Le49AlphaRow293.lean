module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized293 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1255398895633453605295234 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r983 col / rDen col % 65536))) + (1217293175028508562287348 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r993 col / rDen col % 65536))) + (1266283704122153359252600 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1003 col / rDen col % 65536))) + (1244952806369842218159760 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1013 col / rDen col % 65536))) + (1214099577904946581001901 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1023 col / rDen col % 65536))) + (1242012095155194348559249 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1033 col / rDen col % 65536))) + (1037619142673406980912327 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1043 col / rDen col % 65536))) + (858796033530724002289531 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1053 col / rDen col % 65536))) + (1190526085431885985071382 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1063 col / rDen col % 65536))) + (1252663793637099576176110 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1073 col / rDen col % 65536))) + (1114946721512185736100316 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1083 col / rDen col % 65536))) + (1223628942676058196656907 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1093 col / rDen col % 65536))) + (1162616353562153719601166 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1103 col / rDen col % 65536))) + (792028043772274189454760 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1113 col / rDen col % 65536))) + (1167327969714291354819637 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1123 col / rDen col % 65536))) + (1054789561628863157108462 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1133 col / rDen col % 65536))) + (1210586064338835197038144 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1143 col / rDen col % 65536))) + (1178824263852227627083692 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1153 col / rDen col % 65536))) + (1207877787249548458649308 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1163 col / rDen col % 65536))) + (1244085310626941890998166 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1173 col / rDen col % 65536))) + (1143969494301582835990963 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1183 col / rDen col % 65536))) + (1205219328258864167733078 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1193 col / rDen col % 65536))) + (1221494292462361592780984 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1203 col / rDen col % 65536))) + (1164734882520976772009158 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1213 col / rDen col % 65536))) + (1214874110121778089623814 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1223 col / rDen col % 65536))) + (1661341877160278117301071 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1233 col / rDen col % 65536))) + (1132006791587585818622031 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1243 col / rDen col % 65536))) + (1264271796100010397245062 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1253 col / rDen col % 65536))) + (1139938278174610023043714 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1263 col / rDen col % 65536))) + (1234196393392842845374517 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1273 col / rDen col % 65536))) + (1247994773398441605504224 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1283 col / rDen col % 65536))) + (1261097336783458332958588 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1293 col / rDen col % 65536))) + (1197162005950441825286764 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1303 col / rDen col % 65536))) + (1231928571983673728435591 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1313 col / rDen col % 65536))) + (1220348190591435432614236 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1323 col / rDen col % 65536))) + (1068852384841819914746551 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1333 col / rDen col % 65536))) + (1190749486943705033519040 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1343 col / rDen col % 65536))) + (1201736299468623636019415 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1353 col / rDen col % 65536))) + (1197396940666152207037312 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1363 col / rDen col % 65536))) + (1231895835950009305051981 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1373 col / rDen col % 65536))) + (968271429785195891757480 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1383 col / rDen col % 65536))) + (1204861157584848702232204 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1393 col / rDen col % 65536))) + (1208236634611241822241412 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1403 col / rDen col % 65536))) + (1270438083463401819462934 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1413 col / rDen col % 65536))) + (1199318342381079478357362 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1423 col / rDen col % 65536))) + (1305116295914773461573290 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1433 col / rDen col % 65536))) + (1197515365166706477481574 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1443 col / rDen col % 65536))) + (1589083713650469351720966 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1453 col / rDen col % 65536))) + (1301635598841438891112272 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177061917491692854043601954 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_293 (col : Nat) : specialized293 col = jrNat 293 col := by
  rfl

def alphaSpecial293 (b : Nat) : Nat :=
  sumNat (fun j => (specialized293 (20*b+j) - if 293 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_293 (b : Nat) : alphaPart 293 b = alphaSpecial293 b := by
  unfold alphaPart alphaSpecial293
  simp only [specialized_correct_293]

theorem alpha_part_293_0 : alphaPart 293 0 = 6907380311148041789846691 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_1 : alphaPart 293 1 = 6394797523298230474337542 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_2 : alphaPart 293 2 = 4917635688740140115526101 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_3 : alphaPart 293 3 = 6441341706351141246765707 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_4 : alphaPart 293 4 = 4721343316949556944222424 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_5 : alphaPart 293 5 = 8467510439300182073009614 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_6 : alphaPart 293 6 = 5329702399656991647853025 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_7 : alphaPart 293 7 = 5543215225509738108033252 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_8 : alphaPart 293 8 = 6244624107332341330965545 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_9 : alphaPart 293 9 = 5722413965802662237972739 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_10 : alphaPart 293 10 = 6509652785462679090207568 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_11 : alphaPart 293 11 = 5434871160186363919805943 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_12 : alphaPart 293 12 = 4197187986408671930460199 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_13 : alphaPart 293 13 = 6251004469681175953138964 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_14 : alphaPart 293 14 = 4764562510908809731284944 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_15 : alphaPart 293 15 = 4439582876697127215877531 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_16 : alphaPart 293 16 = 6406044358997434015508784 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_17 : alphaPart 293 17 = 6249358308911385027322613 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_18 : alphaPart 293 18 = 5317029296618993205652585 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_19 : alphaPart 293 19 = 6638250955121314925310745 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_20 : alphaPart 293 20 = 5401267415565068032488104 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_21 : alphaPart 293 21 = 5642073463875901706785118 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_22 : alphaPart 293 22 = 5435780266647907851264860 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_23 : alphaPart 293 23 = 6450784773782573576132181 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_24 : alphaPart 293 24 = 7688403525640525266974419 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_25 : alphaPart 293 25 = 6023000214767650062016716 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_26 : alphaPart 293 26 = 5663014292300402054379099 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_27 : alphaPart 293 27 = 4878996998606181508656485 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_28 : alphaPart 293 28 = 8477863614525159916697897 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_29 : alphaPart 293 29 = 6341091245617456642434201 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_30 : alphaPart 293 30 = 4077210175019927755522131 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_31 : alphaPart 293 31 = 4149619425339718932226713 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_32 : alphaPart 293 32 = 4374812265086550206971565 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_33 : alphaPart 293 33 = 5758520927239249935385500 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_34 : alphaPart 293 34 = 4815185720569890226397244 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_35 : alphaPart 293 35 = 5259504521052049505510250 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_36 : alphaPart 293 36 = 6426348143701199135799734 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_37 : alphaPart 293 37 = 5722712440983660822646888 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_38 : alphaPart 293 38 = 5418767378768564638967941 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_39 : alphaPart 293 39 = 5286284097651465757079827 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_40 : alphaPart 293 40 = 6207237986375817699567783 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_41 : alphaPart 293 41 = 4867213403292975263772662 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_42 : alphaPart 293 42 = 6575350595445965213324783 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_43 : alphaPart 293 43 = 3992370440414134620132467 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_44 : alphaPart 293 44 = 6492728947585845729027583 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_45 : alphaPart 293 45 = 4791349481652703989304487 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_46 : alphaPart 293 46 = 5742472127899652729937312 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_47 : alphaPart 293 47 = 5331847140818211738014916 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_48 : alphaPart 293 48 = 5682853465671977621106275 := by
  rw [alpha_special_eq_293]
  decide +kernel
theorem alpha_part_293_49 : alphaPart 293 49 = 5897222493367446175733459 := by
  rw [alpha_special_eq_293]
  decide +kernel

def alphaValues293 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6907380311148041789846691 else (if b < 2 then 6394797523298230474337542 else 4917635688740140115526101)) else (if b < 4 then 6441341706351141246765707 else (if b < 5 then 4721343316949556944222424 else 8467510439300182073009614))) else (if b < 9 then (if b < 7 then 5329702399656991647853025 else (if b < 8 then 5543215225509738108033252 else 6244624107332341330965545)) else (if b < 10 then 5722413965802662237972739 else (if b < 11 then 6509652785462679090207568 else 5434871160186363919805943)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4197187986408671930460199 else (if b < 14 then 6251004469681175953138964 else 4764562510908809731284944)) else (if b < 16 then 4439582876697127215877531 else (if b < 17 then 6406044358997434015508784 else 6249358308911385027322613))) else (if b < 21 then (if b < 19 then 5317029296618993205652585 else (if b < 20 then 6638250955121314925310745 else 5401267415565068032488104)) else (if b < 23 then (if b < 22 then 5642073463875901706785118 else 5435780266647907851264860) else (if b < 24 then 6450784773782573576132181 else 7688403525640525266974419))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6023000214767650062016716 else (if b < 27 then 5663014292300402054379099 else 4878996998606181508656485)) else (if b < 29 then 8477863614525159916697897 else (if b < 30 then 6341091245617456642434201 else 4077210175019927755522131))) else (if b < 34 then (if b < 32 then 4149619425339718932226713 else (if b < 33 then 4374812265086550206971565 else 5758520927239249935385500)) else (if b < 35 then 4815185720569890226397244 else (if b < 36 then 5259504521052049505510250 else 6426348143701199135799734)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5722712440983660822646888 else (if b < 39 then 5418767378768564638967941 else 5286284097651465757079827)) else (if b < 41 then 6207237986375817699567783 else (if b < 42 then 4867213403292975263772662 else 6575350595445965213324783))) else (if b < 46 then (if b < 44 then 3992370440414134620132467 else (if b < 45 then 6492728947585845729027583 else 4791349481652703989304487)) else (if b < 48 then (if b < 47 then 5742472127899652729937312 else 5331847140818211738014916) else (if b < 49 then 5682853465671977621106275 else 5897222493367446175733459))))))

theorem alpha_row_293 : alphaRow 293 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 293 380000000000000000000000000 alphaValues293
  · intro b
    fin_cases b
    · exact alpha_part_293_0
    · exact alpha_part_293_1
    · exact alpha_part_293_2
    · exact alpha_part_293_3
    · exact alpha_part_293_4
    · exact alpha_part_293_5
    · exact alpha_part_293_6
    · exact alpha_part_293_7
    · exact alpha_part_293_8
    · exact alpha_part_293_9
    · exact alpha_part_293_10
    · exact alpha_part_293_11
    · exact alpha_part_293_12
    · exact alpha_part_293_13
    · exact alpha_part_293_14
    · exact alpha_part_293_15
    · exact alpha_part_293_16
    · exact alpha_part_293_17
    · exact alpha_part_293_18
    · exact alpha_part_293_19
    · exact alpha_part_293_20
    · exact alpha_part_293_21
    · exact alpha_part_293_22
    · exact alpha_part_293_23
    · exact alpha_part_293_24
    · exact alpha_part_293_25
    · exact alpha_part_293_26
    · exact alpha_part_293_27
    · exact alpha_part_293_28
    · exact alpha_part_293_29
    · exact alpha_part_293_30
    · exact alpha_part_293_31
    · exact alpha_part_293_32
    · exact alpha_part_293_33
    · exact alpha_part_293_34
    · exact alpha_part_293_35
    · exact alpha_part_293_36
    · exact alpha_part_293_37
    · exact alpha_part_293_38
    · exact alpha_part_293_39
    · exact alpha_part_293_40
    · exact alpha_part_293_41
    · exact alpha_part_293_42
    · exact alpha_part_293_43
    · exact alpha_part_293_44
    · exact alpha_part_293_45
    · exact alpha_part_293_46
    · exact alpha_part_293_47
    · exact alpha_part_293_48
    · exact alpha_part_293_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
