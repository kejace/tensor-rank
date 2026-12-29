module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized265 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1124374134793553583535576 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r985 col / rDen col % 65536))) + (1210230943562502751205912 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r995 col / rDen col % 65536))) + (1121133664110289251956370 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1005 col / rDen col % 65536))) + (1129868890761855305117914 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1015 col / rDen col % 65536))) + (1072116673722858855849743 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1025 col / rDen col % 65536))) + (1314805127981952963588544 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1035 col / rDen col % 65536))) + (1286657229078029018616534 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1045 col / rDen col % 65536))) + (1204126858831839548909436 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1055 col / rDen col % 65536))) + (1199473012000358062785606 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1065 col / rDen col % 65536))) + (1170060558055296636327727 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1075 col / rDen col % 65536))) + (1236618946812808676155837 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1085 col / rDen col % 65536))) + (1200056464786642299822976 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1095 col / rDen col % 65536))) + (1112706268915257953155531 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1105 col / rDen col % 65536))) + (1013275230012864832927104 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1115 col / rDen col % 65536))) + (1214948586085345340288224 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1125 col / rDen col % 65536))) + (1366401184064554448249968 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1135 col / rDen col % 65536))) + (1374795847758470287238266 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1145 col / rDen col % 65536))) + (1052328399069818407207144 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1155 col / rDen col % 65536))) + (1272018818566918875932752 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1165 col / rDen col % 65536))) + (1284548041969193167173786 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1175 col / rDen col % 65536))) + (1208598376250776113902938 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1185 col / rDen col % 65536))) + (1302779581343527062356336 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1195 col / rDen col % 65536))) + (1244435678973609762261250 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1205 col / rDen col % 65536))) + (1275062047323381334274368 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1215 col / rDen col % 65536))) + (1226633132908476765477321 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1225 col / rDen col % 65536))) + (1217097022878789746131629 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1235 col / rDen col % 65536))) + (1212744040292201860092144 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1245 col / rDen col % 65536))) + (1217276822403353946825676 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1255 col / rDen col % 65536))) + (1266143778250934238289201 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1265 col / rDen col % 65536))) + (1221974974279003993154932 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1275 col / rDen col % 65536))) + (1258034418869215061090416 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1285 col / rDen col % 65536))) + (1328775003201413159690998 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1295 col / rDen col % 65536))) + (1185595510921769747224640 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1305 col / rDen col % 65536))) + (1176650874326738016661422 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1315 col / rDen col % 65536))) + (1413619221727024385418276 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1325 col / rDen col % 65536))) + (1203041872093462196511964 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1335 col / rDen col % 65536))) + (1215941402885477794244104 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1345 col / rDen col % 65536))) + (1170443307532265649486778 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1355 col / rDen col % 65536))) + (1332519899495031506057757 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1365 col / rDen col % 65536))) + (1197112551063150543841376 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1375 col / rDen col % 65536))) + (1291814064610044713591968 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1385 col / rDen col % 65536))) + (1332033858880363426284268 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1395 col / rDen col % 65536))) + (1325569839241537547617984 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1405 col / rDen col % 65536))) + (1353773631396079843131269 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1415 col / rDen col % 65536))) + (1088487988543049687925037 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1425 col / rDen col % 65536))) + (1193996006391800989936360 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1435 col / rDen col % 65536))) + (1207763221293243963237284 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1445 col / rDen col % 65536))) + (1315227421792000798529290 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1455 col / rDen col % 65536))) + (1046957679629905277726966 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 180141520127019404900048628 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_265 (col : Nat) : specialized265 col = jrNat 265 col := by
  rfl

def alphaSpecial265 (b : Nat) : Nat :=
  sumNat (fun j => (specialized265 (20*b+j) - if 265 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_265 (b : Nat) : alphaPart 265 b = alphaSpecial265 b := by
  unfold alphaPart alphaSpecial265
  simp only [specialized_correct_265]

theorem alpha_part_265_0 : alphaPart 265 0 = 6943357915059497954950146 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_1 : alphaPart 265 1 = 7682411234118512407870801 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_2 : alphaPart 265 2 = 5640809305939221243733402 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_3 : alphaPart 265 3 = 6647680857042633096281140 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_4 : alphaPart 265 4 = 6173484507149194704016180 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_5 : alphaPart 265 5 = 6474419214365542778155032 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_6 : alphaPart 265 6 = 7452110192084085052955860 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_7 : alphaPart 265 7 = 4997402805132206606012484 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_8 : alphaPart 265 8 = 5674373287029357730731178 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_9 : alphaPart 265 9 = 6581582715251402957959573 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_10 : alphaPart 265 10 = 6056138800077486979512925 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_11 : alphaPart 265 11 = 5197262429232308024556144 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_12 : alphaPart 265 12 = 6617526633382810105458331 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_13 : alphaPart 265 13 = 4691301950645915001557991 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_14 : alphaPart 265 14 = 4209464851689610388481334 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_15 : alphaPart 265 15 = 6340368260760519086001198 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_16 : alphaPart 265 16 = 5637322277309869918311663 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_17 : alphaPart 265 17 = 4856719200326293090246017 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_18 : alphaPart 265 18 = 8344974610978279320079180 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_19 : alphaPart 265 19 = 5189643548776874694232976 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_20 : alphaPart 265 20 = 5571465075518806835714411 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_21 : alphaPart 265 21 = 4923967106796189729854578 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_22 : alphaPart 265 22 = 6299208576903891432953026 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_23 : alphaPart 265 23 = 5985359989889556463423676 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_24 : alphaPart 265 24 = 7772561362821471614565941 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_25 : alphaPart 265 25 = 7248095998109484887103486 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_26 : alphaPart 265 26 = 6525638655654832945142477 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_27 : alphaPart 265 27 = 6975674819235337954742133 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_28 : alphaPart 265 28 = 7685460625965785628492339 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_29 : alphaPart 265 29 = 5903105905249863514189737 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_30 : alphaPart 265 30 = 6465728990058444317432050 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_31 : alphaPart 265 31 = 4507436994403389663568377 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_32 : alphaPart 265 32 = 5683640586223370226329221 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_33 : alphaPart 265 33 = 6524527438212936720942796 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_34 : alphaPart 265 34 = 6979096317148368819673232 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_35 : alphaPart 265 35 = 4238213654419725304388739 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_36 : alphaPart 265 36 = 5391004950277268017331128 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_37 : alphaPart 265 37 = 5390773268832231601084870 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_38 : alphaPart 265 38 = 5055265220232990668032556 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_39 : alphaPart 265 39 = 6209885271336102913444215 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_40 : alphaPart 265 40 = 4924194722091380225660969 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_41 : alphaPart 265 41 = 6812973097011504771260626 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_42 : alphaPart 265 42 = 5015583404718793521938664 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_43 : alphaPart 265 43 = 4934590186554351197747901 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_44 : alphaPart 265 44 = 4870346250631195525928718 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_45 : alphaPart 265 45 = 7401939852526759370868059 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_46 : alphaPart 265 46 = 7577633136765101649626807 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_47 : alphaPart 265 47 = 4671445078056052708783872 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_48 : alphaPart 265 48 = 3686039011167992164814152 := by
  rw [alpha_special_eq_265]
  decide +kernel
theorem alpha_part_265_49 : alphaPart 265 49 = 5515911331348916656045256 := by
  rw [alpha_special_eq_265]
  decide +kernel

def alphaValues265 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6943357915059497954950146 else (if b < 2 then 7682411234118512407870801 else 5640809305939221243733402)) else (if b < 4 then 6647680857042633096281140 else (if b < 5 then 6173484507149194704016180 else 6474419214365542778155032))) else (if b < 9 then (if b < 7 then 7452110192084085052955860 else (if b < 8 then 4997402805132206606012484 else 5674373287029357730731178)) else (if b < 10 then 6581582715251402957959573 else (if b < 11 then 6056138800077486979512925 else 5197262429232308024556144)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6617526633382810105458331 else (if b < 14 then 4691301950645915001557991 else 4209464851689610388481334)) else (if b < 16 then 6340368260760519086001198 else (if b < 17 then 5637322277309869918311663 else 4856719200326293090246017))) else (if b < 21 then (if b < 19 then 8344974610978279320079180 else (if b < 20 then 5189643548776874694232976 else 5571465075518806835714411)) else (if b < 23 then (if b < 22 then 4923967106796189729854578 else 6299208576903891432953026) else (if b < 24 then 5985359989889556463423676 else 7772561362821471614565941))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7248095998109484887103486 else (if b < 27 then 6525638655654832945142477 else 6975674819235337954742133)) else (if b < 29 then 7685460625965785628492339 else (if b < 30 then 5903105905249863514189737 else 6465728990058444317432050))) else (if b < 34 then (if b < 32 then 4507436994403389663568377 else (if b < 33 then 5683640586223370226329221 else 6524527438212936720942796)) else (if b < 35 then 6979096317148368819673232 else (if b < 36 then 4238213654419725304388739 else 5391004950277268017331128)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5390773268832231601084870 else (if b < 39 then 5055265220232990668032556 else 6209885271336102913444215)) else (if b < 41 then 4924194722091380225660969 else (if b < 42 then 6812973097011504771260626 else 5015583404718793521938664))) else (if b < 46 then (if b < 44 then 4934590186554351197747901 else (if b < 45 then 4870346250631195525928718 else 7401939852526759370868059)) else (if b < 48 then (if b < 47 then 7577633136765101649626807 else 4671445078056052708783872) else (if b < 49 then 3686039011167992164814152 else 5515911331348916656045256))))))

theorem alpha_row_265 : alphaRow 265 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 265 380000000000000000000000000 alphaValues265
  · intro b
    fin_cases b
    · exact alpha_part_265_0
    · exact alpha_part_265_1
    · exact alpha_part_265_2
    · exact alpha_part_265_3
    · exact alpha_part_265_4
    · exact alpha_part_265_5
    · exact alpha_part_265_6
    · exact alpha_part_265_7
    · exact alpha_part_265_8
    · exact alpha_part_265_9
    · exact alpha_part_265_10
    · exact alpha_part_265_11
    · exact alpha_part_265_12
    · exact alpha_part_265_13
    · exact alpha_part_265_14
    · exact alpha_part_265_15
    · exact alpha_part_265_16
    · exact alpha_part_265_17
    · exact alpha_part_265_18
    · exact alpha_part_265_19
    · exact alpha_part_265_20
    · exact alpha_part_265_21
    · exact alpha_part_265_22
    · exact alpha_part_265_23
    · exact alpha_part_265_24
    · exact alpha_part_265_25
    · exact alpha_part_265_26
    · exact alpha_part_265_27
    · exact alpha_part_265_28
    · exact alpha_part_265_29
    · exact alpha_part_265_30
    · exact alpha_part_265_31
    · exact alpha_part_265_32
    · exact alpha_part_265_33
    · exact alpha_part_265_34
    · exact alpha_part_265_35
    · exact alpha_part_265_36
    · exact alpha_part_265_37
    · exact alpha_part_265_38
    · exact alpha_part_265_39
    · exact alpha_part_265_40
    · exact alpha_part_265_41
    · exact alpha_part_265_42
    · exact alpha_part_265_43
    · exact alpha_part_265_44
    · exact alpha_part_265_45
    · exact alpha_part_265_46
    · exact alpha_part_265_47
    · exact alpha_part_265_48
    · exact alpha_part_265_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
