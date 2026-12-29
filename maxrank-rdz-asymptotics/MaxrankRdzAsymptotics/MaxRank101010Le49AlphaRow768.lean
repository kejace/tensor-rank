module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized768 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r7 col / rDen col % 65536) + 1113441038593346002054096 * (r496 col / rDen col % 65536) + 1360726754381906953851256 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r17 col / rDen col % 65536) + 1279525803649766941974164 * (r506 col / rDen col % 65536) + 1203488951545054131730838 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r27 col / rDen col % 65536) + 1051382803087971910462688 * (r516 col / rDen col % 65536) + 1290707852146275792390732 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r37 col / rDen col % 65536) + 1181373246916899836189384 * (r526 col / rDen col % 65536) + 1269529093654744879699668 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r47 col / rDen col % 65536) + 1122112713175801380648693 * (r536 col / rDen col % 65536) + 1120289475232525200861897 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r57 col / rDen col % 65536) + 1071092929403127654037356 * (r546 col / rDen col % 65536) + 1313943636608182621948336 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r67 col / rDen col % 65536) + 1172036374752090484254193 * (r556 col / rDen col % 65536) + 1310121024123921792970129 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r77 col / rDen col % 65536) + 1231985427600038835449410 * (r566 col / rDen col % 65536) + 1201320102529241488764356 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r87 col / rDen col % 65536) + 1105237348671612499272112 * (r576 col / rDen col % 65536) + 1043383985194509733859936 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r97 col / rDen col % 65536) + 1203405074960464544704774 * (r586 col / rDen col % 65536) + 1207826559504728925304702 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r107 col / rDen col % 65536) + 1199278039929879891002746 * (r596 col / rDen col % 65536) + 1220777697187205373207397 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r117 col / rDen col % 65536) + 1217506995390711217104456 * (r606 col / rDen col % 65536) + 1200619471407033968696044 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r127 col / rDen col % 65536) + 1210131823246960880558370 * (r616 col / rDen col % 65536) + 1207592025920917239933250 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r137 col / rDen col % 65536) + 1297362512766931123686426 * (r626 col / rDen col % 65536) + 1076517788396493062692614 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r147 col / rDen col % 65536) + 1241042346353398855992771 * (r636 col / rDen col % 65536) + 1272665925586642137378356 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r157 col / rDen col % 65536) + 1251456732005195182397446 * (r646 col / rDen col % 65536) + 1249596600144630440334160 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r167 col / rDen col % 65536) + 1269871967338966707618389 * (r656 col / rDen col % 65536) + 1151009759040597829815079 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r177 col / rDen col % 65536) + 1206139878733064375303100 * (r666 col / rDen col % 65536) + 1223779888236032378148184 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r187 col / rDen col % 65536) + 1188045266877688023882409 * (r676 col / rDen col % 65536) + 1281673908950362164777784 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r197 col / rDen col % 65536) + 1181942141900850250483504 * (r686 col / rDen col % 65536) + 1397232598019745207903928 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r207 col / rDen col % 65536) + 1227643972649337135886359 * (r696 col / rDen col % 65536) + 1208881190358845245375915 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r217 col / rDen col % 65536) + 1210062136418825106661828 * (r706 col / rDen col % 65536) + 1272268098184943447755256 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r227 col / rDen col % 65536) + 1295393615110182492186096 * (r716 col / rDen col % 65536) + 1280705899698793089352216 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r237 col / rDen col % 65536) + 1219294844509606336569745 * (r726 col / rDen col % 65536) + 990305825724379801048360 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r247 col / rDen col % 65536) + 1040470945632021191185279 * (r736 col / rDen col % 65536) + 1237358478707376847437333 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r257 col / rDen col % 65536) + 1252132433970387856405120 * (r746 col / rDen col % 65536) + 1216731800016565356661432 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r267 col / rDen col % 65536) + 1227641562541326267460663 * (r756 col / rDen col % 65536) + 1208562664402196787222128 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r277 col / rDen col % 65536) + 1169473578520348138596038 * (r766 col / rDen col % 65536) + 1204764737464959785507566 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r287 col / rDen col % 65536) + 1221071933281508650018777 * (r776 col / rDen col % 65536) + 1191399024331645937753461 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r297 col / rDen col % 65536) + 1290025277391618059607040 * (r786 col / rDen col % 65536) + 1217844069173209168660480 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r307 col / rDen col % 65536) + 1181191795106178384395736 * (r796 col / rDen col % 65536) + 1378212709928473161597856 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r317 col / rDen col % 65536) + 1037495215930064943855409 * (r806 col / rDen col % 65536) + 1353818006189456448314818 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r327 col / rDen col % 65536) + 1211060709405526561143629 * (r816 col / rDen col % 65536) + 1270019736671070140858922 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r337 col / rDen col % 65536) + 1142489309345682711794230 * (r826 col / rDen col % 65536) + 1272060766250366498910679 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r347 col / rDen col % 65536) + 1200523949643325030436880 * (r836 col / rDen col % 65536) + 1289251023920715021699360 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r357 col / rDen col % 65536) + 1128372126799840188992160 * (r846 col / rDen col % 65536) + 1214050929276993828089800 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r367 col / rDen col % 65536) + 1171816070594864844401821 * (r856 col / rDen col % 65536) + 1218953674097957877871606 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r377 col / rDen col % 65536) + 1209700306650646713001324 * (r866 col / rDen col % 65536) + 1172268824801073866590792 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r387 col / rDen col % 65536) + 1237672540494708293134072 * (r876 col / rDen col % 65536) + 1083756565672687463129288 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r397 col / rDen col % 65536) + 1197535823361313590117142 * (r886 col / rDen col % 65536) + 1149665768318363665168076 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r407 col / rDen col % 65536) + 1274097723029244188432896 * (r896 col / rDen col % 65536) + 1101743007834026931305248 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r417 col / rDen col % 65536) + 1158704468774517525045453 * (r906 col / rDen col % 65536) + 956321762112025619195943 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r427 col / rDen col % 65536) + 1213515648446085239307826 * (r916 col / rDen col % 65536) + 1175898775310479375633984 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r437 col / rDen col % 65536) + 1386822620792784099481463 * (r926 col / rDen col % 65536) + 1323518836047220754942805 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r447 col / rDen col % 65536) + 1047479759066542022340337 * (r936 col / rDen col % 65536) + 1097035970972787539219485 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r457 col / rDen col % 65536) + 1205884311647065111676494 * (r946 col / rDen col % 65536) + 1208674908067624870879184 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r467 col / rDen col % 65536) + 1171675824379068187430162 * (r956 col / rDen col % 65536) + 1201307814119676998906984 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r477 col / rDen col % 65536) + 1265240309686979631304794 * (r966 col / rDen col % 65536) + 1253320701524207663749283 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r487 col / rDen col % 65536) + 1075751120720137736520760 * (r976 col / rDen col % 65536) + 1400517006367896805267804 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176755957670680030340291604 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_768 (col : Nat) : specialized768 col = jrNat 768 col := by
  rfl

def alphaSpecial768 (b : Nat) : Nat :=
  sumNat (fun j => (specialized768 (20*b+j) - if 768 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_768 (b : Nat) : alphaPart 768 b = alphaSpecial768 b := by
  unfold alphaPart alphaSpecial768
  simp only [specialized_correct_768]

theorem alpha_part_768_0 : alphaPart 768 0 = 5665738185609872126701036 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_1 : alphaPart 768 1 = 3600994403804534334817985 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_2 : alphaPart 768 2 = 4390875325400264574592963 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_3 : alphaPart 768 3 = 5353795424562851458330467 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_4 : alphaPart 768 4 = 4714176515855459570363302 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_5 : alphaPart 768 5 = 4860433520411147524035123 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_6 : alphaPart 768 6 = 7338396742009749500501068 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_7 : alphaPart 768 7 = 5189112928566299390307071 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_8 : alphaPart 768 8 = 4928437640081028984350621 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_9 : alphaPart 768 9 = 5476876947739283039052747 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_10 : alphaPart 768 10 = 4724260343649268715637219 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_11 : alphaPart 768 11 = 5238772798472502935762723 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_12 : alphaPart 768 12 = 4660353657216975040673208 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_13 : alphaPart 768 13 = 5608917859115411237388616 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_14 : alphaPart 768 14 = 4150703585765404970678042 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_15 : alphaPart 768 15 = 5860828663738233989485958 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_16 : alphaPart 768 16 = 3902618904484242215698164 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_17 : alphaPart 768 17 = 4382213011891166150074510 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_18 : alphaPart 768 18 = 4979617955633591557522336 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_19 : alphaPart 768 19 = 5858440208051683221396285 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_20 : alphaPart 768 20 = 5640991796431635575747249 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_21 : alphaPart 768 21 = 5413557796426321899428988 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_22 : alphaPart 768 22 = 3240436750794606087045375 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_23 : alphaPart 768 23 = 6065957437412352910795381 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_24 : alphaPart 768 24 = 5900594005277483417055858 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_25 : alphaPart 768 25 = 5439920403251167936420189 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_26 : alphaPart 768 26 = 6009095556649875251551405 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_27 : alphaPart 768 27 = 4439966967300876230376022 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_28 : alphaPart 768 28 = 7220856257078807493554100 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_29 : alphaPart 768 29 = 4075661270599815123330032 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_30 : alphaPart 768 30 = 4957760262525427084865328 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_31 : alphaPart 768 31 = 5131483749321084306174252 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_32 : alphaPart 768 32 = 4934330821780949241829307 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_33 : alphaPart 768 33 = 4724690844060644652552046 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_34 : alphaPart 768 34 = 2885760449870531892784742 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_35 : alphaPart 768 35 = 4623727017394242585398658 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_36 : alphaPart 768 36 = 4498090660062830827487261 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_37 : alphaPart 768 37 = 5072642506450486255880109 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_38 : alphaPart 768 38 = 5010744381408023955521923 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_39 : alphaPart 768 39 = 7657350530078640970563928 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_40 : alphaPart 768 40 = 3525140952315914061003748 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_41 : alphaPart 768 41 = 5102613779231968701589536 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_42 : alphaPart 768 42 = 6224632434251991261170720 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_43 : alphaPart 768 43 = 4250296415496354194620752 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_44 : alphaPart 768 44 = 5287876335348663609522390 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_45 : alphaPart 768 45 = 5198559667726019033663287 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_46 : alphaPart 768 46 = 4105115112047558203854265 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_47 : alphaPart 768 47 = 5719471930207735782818862 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_48 : alphaPart 768 48 = 3518680889136249317627338 := by
  rw [alpha_special_eq_768]
  decide +kernel
theorem alpha_part_768_49 : alphaPart 768 49 = 6692469473595547948878650 := by
  rw [alpha_special_eq_768]
  decide +kernel

def alphaValues768 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5665738185609872126701036 else (if b < 2 then 3600994403804534334817985 else 4390875325400264574592963)) else (if b < 4 then 5353795424562851458330467 else (if b < 5 then 4714176515855459570363302 else 4860433520411147524035123))) else (if b < 9 then (if b < 7 then 7338396742009749500501068 else (if b < 8 then 5189112928566299390307071 else 4928437640081028984350621)) else (if b < 10 then 5476876947739283039052747 else (if b < 11 then 4724260343649268715637219 else 5238772798472502935762723)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4660353657216975040673208 else (if b < 14 then 5608917859115411237388616 else 4150703585765404970678042)) else (if b < 16 then 5860828663738233989485958 else (if b < 17 then 3902618904484242215698164 else 4382213011891166150074510))) else (if b < 21 then (if b < 19 then 4979617955633591557522336 else (if b < 20 then 5858440208051683221396285 else 5640991796431635575747249)) else (if b < 23 then (if b < 22 then 5413557796426321899428988 else 3240436750794606087045375) else (if b < 24 then 6065957437412352910795381 else 5900594005277483417055858))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5439920403251167936420189 else (if b < 27 then 6009095556649875251551405 else 4439966967300876230376022)) else (if b < 29 then 7220856257078807493554100 else (if b < 30 then 4075661270599815123330032 else 4957760262525427084865328))) else (if b < 34 then (if b < 32 then 5131483749321084306174252 else (if b < 33 then 4934330821780949241829307 else 4724690844060644652552046)) else (if b < 35 then 2885760449870531892784742 else (if b < 36 then 4623727017394242585398658 else 4498090660062830827487261)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5072642506450486255880109 else (if b < 39 then 5010744381408023955521923 else 7657350530078640970563928)) else (if b < 41 then 3525140952315914061003748 else (if b < 42 then 5102613779231968701589536 else 6224632434251991261170720))) else (if b < 46 then (if b < 44 then 4250296415496354194620752 else (if b < 45 then 5287876335348663609522390 else 5198559667726019033663287)) else (if b < 48 then (if b < 47 then 4105115112047558203854265 else 5719471930207735782818862) else (if b < 49 then 3518680889136249317627338 else 6692469473595547948878650))))))

theorem alpha_row_768 : alphaRow 768 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 768 380000000000000000000000000 alphaValues768
  · intro b
    fin_cases b
    · exact alpha_part_768_0
    · exact alpha_part_768_1
    · exact alpha_part_768_2
    · exact alpha_part_768_3
    · exact alpha_part_768_4
    · exact alpha_part_768_5
    · exact alpha_part_768_6
    · exact alpha_part_768_7
    · exact alpha_part_768_8
    · exact alpha_part_768_9
    · exact alpha_part_768_10
    · exact alpha_part_768_11
    · exact alpha_part_768_12
    · exact alpha_part_768_13
    · exact alpha_part_768_14
    · exact alpha_part_768_15
    · exact alpha_part_768_16
    · exact alpha_part_768_17
    · exact alpha_part_768_18
    · exact alpha_part_768_19
    · exact alpha_part_768_20
    · exact alpha_part_768_21
    · exact alpha_part_768_22
    · exact alpha_part_768_23
    · exact alpha_part_768_24
    · exact alpha_part_768_25
    · exact alpha_part_768_26
    · exact alpha_part_768_27
    · exact alpha_part_768_28
    · exact alpha_part_768_29
    · exact alpha_part_768_30
    · exact alpha_part_768_31
    · exact alpha_part_768_32
    · exact alpha_part_768_33
    · exact alpha_part_768_34
    · exact alpha_part_768_35
    · exact alpha_part_768_36
    · exact alpha_part_768_37
    · exact alpha_part_768_38
    · exact alpha_part_768_39
    · exact alpha_part_768_40
    · exact alpha_part_768_41
    · exact alpha_part_768_42
    · exact alpha_part_768_43
    · exact alpha_part_768_44
    · exact alpha_part_768_45
    · exact alpha_part_768_46
    · exact alpha_part_768_47
    · exact alpha_part_768_48
    · exact alpha_part_768_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
