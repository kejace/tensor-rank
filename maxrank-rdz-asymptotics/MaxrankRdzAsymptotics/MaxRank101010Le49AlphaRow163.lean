module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized163 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177738757983563544478302998 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_163 (col : Nat) : specialized163 col = jrNat 163 col := by
  rfl

def alphaSpecial163 (b : Nat) : Nat :=
  sumNat (fun j => (specialized163 (20*b+j) - if 163 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_163 (b : Nat) : alphaPart 163 b = alphaSpecial163 b := by
  unfold alphaPart alphaSpecial163
  simp only [specialized_correct_163]

theorem alpha_part_163_0 : alphaPart 163 0 = 4931278771462691241901060 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_1 : alphaPart 163 1 = 5045567375356391887665385 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_2 : alphaPart 163 2 = 4638539237565917074226267 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_3 : alphaPart 163 3 = 5910215458898483421944576 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_4 : alphaPart 163 4 = 5238934963368885337874182 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_5 : alphaPart 163 5 = 6288692472213833090961716 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_6 : alphaPart 163 6 = 3344325106071714303670869 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_7 : alphaPart 163 7 = 5816121605849560081564635 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_8 : alphaPart 163 8 = 4119391580524096809968217 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_9 : alphaPart 163 9 = 5039435542504840892830408 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_10 : alphaPart 163 10 = 4993042987746618831748345 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_11 : alphaPart 163 11 = 6250990447329334518618370 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_12 : alphaPart 163 12 = 5209744806452852894656896 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_13 : alphaPart 163 13 = 3665274016801772558218353 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_14 : alphaPart 163 14 = 5636733256103134408179892 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_15 : alphaPart 163 15 = 4214033458597664529833465 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_16 : alphaPart 163 16 = 8203711820024559796626577 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_17 : alphaPart 163 17 = 6119583168718427336503914 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_18 : alphaPart 163 18 = 4651891647980043018424993 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_19 : alphaPart 163 19 = 7325759532859841580875500 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_20 : alphaPart 163 20 = 4911095979258907123349504 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_21 : alphaPart 163 21 = 5030494479887906879216466 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_22 : alphaPart 163 22 = 6535548746921946540975988 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_23 : alphaPart 163 23 = 5142543528462263201543952 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_24 : alphaPart 163 24 = 6955081568315693763282262 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_25 : alphaPart 163 25 = 5129360591620306717502997 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_26 : alphaPart 163 26 = 4425981408202499539303017 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_27 : alphaPart 163 27 = 7137914583398511037836853 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_28 : alphaPart 163 28 = 5807662596989988965086757 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_29 : alphaPart 163 29 = 5171257004617483986675774 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_30 : alphaPart 163 30 = 5282263383602531456628042 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_31 : alphaPart 163 31 = 5256796238377789020237405 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_32 : alphaPart 163 32 = 6278002327472274665076374 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_33 : alphaPart 163 33 = 5202725319730046662343168 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_34 : alphaPart 163 34 = 5312175029704077580921989 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_35 : alphaPart 163 35 = 5534411044000815167867582 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_36 : alphaPart 163 36 = 6127290950063331333131727 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_37 : alphaPart 163 37 = 3106591604387090329190652 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_38 : alphaPart 163 38 = 5175776818998387326743221 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_39 : alphaPart 163 39 = 6203399944067020736948844 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_40 : alphaPart 163 40 = 5015165790264078009698758 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_41 : alphaPart 163 41 = 4663008686815483084868811 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_42 : alphaPart 163 42 = 5225626692364841509643550 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_43 : alphaPart 163 43 = 5309525707147217523152459 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_44 : alphaPart 163 44 = 5686985026102373812318305 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_45 : alphaPart 163 45 = 6556446627758984263596574 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_46 : alphaPart 163 46 = 6539048470123759014292885 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_47 : alphaPart 163 47 = 3346292480678019749552126 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_48 : alphaPart 163 48 = 5749207161870250734500732 := by
  rw [alpha_special_eq_163]
  decide +kernel
theorem alpha_part_163_49 : alphaPart 163 49 = 5576163411281181154239342 := by
  rw [alpha_special_eq_163]
  decide +kernel

def alphaValues163 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4931278771462691241901060 else (if b < 2 then 5045567375356391887665385 else 4638539237565917074226267)) else (if b < 4 then 5910215458898483421944576 else (if b < 5 then 5238934963368885337874182 else 6288692472213833090961716))) else (if b < 9 then (if b < 7 then 3344325106071714303670869 else (if b < 8 then 5816121605849560081564635 else 4119391580524096809968217)) else (if b < 10 then 5039435542504840892830408 else (if b < 11 then 4993042987746618831748345 else 6250990447329334518618370)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5209744806452852894656896 else (if b < 14 then 3665274016801772558218353 else 5636733256103134408179892)) else (if b < 16 then 4214033458597664529833465 else (if b < 17 then 8203711820024559796626577 else 6119583168718427336503914))) else (if b < 21 then (if b < 19 then 4651891647980043018424993 else (if b < 20 then 7325759532859841580875500 else 4911095979258907123349504)) else (if b < 23 then (if b < 22 then 5030494479887906879216466 else 6535548746921946540975988) else (if b < 24 then 5142543528462263201543952 else 6955081568315693763282262))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5129360591620306717502997 else (if b < 27 then 4425981408202499539303017 else 7137914583398511037836853)) else (if b < 29 then 5807662596989988965086757 else (if b < 30 then 5171257004617483986675774 else 5282263383602531456628042))) else (if b < 34 then (if b < 32 then 5256796238377789020237405 else (if b < 33 then 6278002327472274665076374 else 5202725319730046662343168)) else (if b < 35 then 5312175029704077580921989 else (if b < 36 then 5534411044000815167867582 else 6127290950063331333131727)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3106591604387090329190652 else (if b < 39 then 5175776818998387326743221 else 6203399944067020736948844)) else (if b < 41 then 5015165790264078009698758 else (if b < 42 then 4663008686815483084868811 else 5225626692364841509643550))) else (if b < 46 then (if b < 44 then 5309525707147217523152459 else (if b < 45 then 5686985026102373812318305 else 6556446627758984263596574)) else (if b < 48 then (if b < 47 then 6539048470123759014292885 else 3346292480678019749552126) else (if b < 49 then 5749207161870250734500732 else 5576163411281181154239342))))))

theorem alpha_row_163 : alphaRow 163 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 163 380000000000000000000000000 alphaValues163
  · intro b
    fin_cases b
    · exact alpha_part_163_0
    · exact alpha_part_163_1
    · exact alpha_part_163_2
    · exact alpha_part_163_3
    · exact alpha_part_163_4
    · exact alpha_part_163_5
    · exact alpha_part_163_6
    · exact alpha_part_163_7
    · exact alpha_part_163_8
    · exact alpha_part_163_9
    · exact alpha_part_163_10
    · exact alpha_part_163_11
    · exact alpha_part_163_12
    · exact alpha_part_163_13
    · exact alpha_part_163_14
    · exact alpha_part_163_15
    · exact alpha_part_163_16
    · exact alpha_part_163_17
    · exact alpha_part_163_18
    · exact alpha_part_163_19
    · exact alpha_part_163_20
    · exact alpha_part_163_21
    · exact alpha_part_163_22
    · exact alpha_part_163_23
    · exact alpha_part_163_24
    · exact alpha_part_163_25
    · exact alpha_part_163_26
    · exact alpha_part_163_27
    · exact alpha_part_163_28
    · exact alpha_part_163_29
    · exact alpha_part_163_30
    · exact alpha_part_163_31
    · exact alpha_part_163_32
    · exact alpha_part_163_33
    · exact alpha_part_163_34
    · exact alpha_part_163_35
    · exact alpha_part_163_36
    · exact alpha_part_163_37
    · exact alpha_part_163_38
    · exact alpha_part_163_39
    · exact alpha_part_163_40
    · exact alpha_part_163_41
    · exact alpha_part_163_42
    · exact alpha_part_163_43
    · exact alpha_part_163_44
    · exact alpha_part_163_45
    · exact alpha_part_163_46
    · exact alpha_part_163_47
    · exact alpha_part_163_48
    · exact alpha_part_163_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
