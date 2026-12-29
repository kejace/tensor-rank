module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized15 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 175223781404773273304811347 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_15 (col : Nat) : specialized15 col = jrNat 15 col := by
  rfl

def alphaSpecial15 (b : Nat) : Nat :=
  sumNat (fun j => (specialized15 (20*b+j) - if 15 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_15 (b : Nat) : alphaPart 15 b = alphaSpecial15 b := by
  unfold alphaPart alphaSpecial15
  simp only [specialized_correct_15]

theorem alpha_part_15_0 : alphaPart 15 0 = 5797719754009867352655503 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_1 : alphaPart 15 1 = 6019835798345322616160698 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_2 : alphaPart 15 2 = 6142498442881458476157662 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_3 : alphaPart 15 3 = 5088367496276252941135429 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_4 : alphaPart 15 4 = 5608565295569091017930239 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_5 : alphaPart 15 5 = 5730362014796166999273774 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_6 : alphaPart 15 6 = 8211228096421545736886842 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_7 : alphaPart 15 7 = 8110144434485553270840552 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_8 : alphaPart 15 8 = 5848330042892690297120844 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_9 : alphaPart 15 9 = 5807403125949627367002128 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_10 : alphaPart 15 10 = 6716320651880911069334994 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_11 : alphaPart 15 11 = 7358721262801813245753628 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_12 : alphaPart 15 12 = 5775983482318254163174158 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_13 : alphaPart 15 13 = 6679230318121080011356734 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_14 : alphaPart 15 14 = 6681209150553468453903964 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_15 : alphaPart 15 15 = 6540187756375116774689899 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_16 : alphaPart 15 16 = 5983469124064441253607812 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_17 : alphaPart 15 17 = 7479600888787666058665378 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_18 : alphaPart 15 18 = 7006852620952781763955376 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_19 : alphaPart 15 19 = 5541567348891194599851376 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_20 : alphaPart 15 20 = 5121390333386942478869869 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_21 : alphaPart 15 21 = 6079764887297046023568430 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_22 : alphaPart 15 22 = 6585158480061358745684750 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_23 : alphaPart 15 23 = 6478994658565711370479528 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_24 : alphaPart 15 24 = 5960865301579706487926628 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_25 : alphaPart 15 25 = 7030748360805440380252688 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_26 : alphaPart 15 26 = 4938782034501016297713642 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_27 : alphaPart 15 27 = 6515352590763980751874134 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_28 : alphaPart 15 28 = 5585810173693868610196826 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_29 : alphaPart 15 29 = 4833186585145999353581672 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_30 : alphaPart 15 30 = 6296359514335378163330000 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_31 : alphaPart 15 31 = 4875755444927053365175800 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_32 : alphaPart 15 32 = 6097627731886855308536639 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_33 : alphaPart 15 33 = 4406991802477373578882452 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_34 : alphaPart 15 34 = 4856661259956711658602335 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_35 : alphaPart 15 35 = 6044864183069925711552160 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_36 : alphaPart 15 36 = 5322494181700986147654694 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_37 : alphaPart 15 37 = 6072861673376770489305933 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_38 : alphaPart 15 38 = 6758579971515131756814313 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_39 : alphaPart 15 39 = 5974299979503867831429747 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_40 : alphaPart 15 40 = 6051571294795663307703439 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_41 : alphaPart 15 41 = 6234895336374965612212979 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_42 : alphaPart 15 42 = 7335600012993675132727204 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_43 : alphaPart 15 43 = 6614903824609841604326755 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_44 : alphaPart 15 44 = 5409753648827327514538835 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_45 : alphaPart 15 45 = 5349390549661636440543835 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_46 : alphaPart 15 46 = 6150840759323427078028429 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_47 : alphaPart 15 47 = 5658029779868822023076582 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_48 : alphaPart 15 48 = 7360411356129357379958536 := by
  rw [alpha_special_eq_15]
  decide +kernel
theorem alpha_part_15_49 : alphaPart 15 49 = 4455717086474839328759643 := by
  rw [alpha_special_eq_15]
  decide +kernel

def alphaValues15 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5797719754009867352655503 else (if b < 2 then 6019835798345322616160698 else 6142498442881458476157662)) else (if b < 4 then 5088367496276252941135429 else (if b < 5 then 5608565295569091017930239 else 5730362014796166999273774))) else (if b < 9 then (if b < 7 then 8211228096421545736886842 else (if b < 8 then 8110144434485553270840552 else 5848330042892690297120844)) else (if b < 10 then 5807403125949627367002128 else (if b < 11 then 6716320651880911069334994 else 7358721262801813245753628)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5775983482318254163174158 else (if b < 14 then 6679230318121080011356734 else 6681209150553468453903964)) else (if b < 16 then 6540187756375116774689899 else (if b < 17 then 5983469124064441253607812 else 7479600888787666058665378))) else (if b < 21 then (if b < 19 then 7006852620952781763955376 else (if b < 20 then 5541567348891194599851376 else 5121390333386942478869869)) else (if b < 23 then (if b < 22 then 6079764887297046023568430 else 6585158480061358745684750) else (if b < 24 then 6478994658565711370479528 else 5960865301579706487926628))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7030748360805440380252688 else (if b < 27 then 4938782034501016297713642 else 6515352590763980751874134)) else (if b < 29 then 5585810173693868610196826 else (if b < 30 then 4833186585145999353581672 else 6296359514335378163330000))) else (if b < 34 then (if b < 32 then 4875755444927053365175800 else (if b < 33 then 6097627731886855308536639 else 4406991802477373578882452)) else (if b < 35 then 4856661259956711658602335 else (if b < 36 then 6044864183069925711552160 else 5322494181700986147654694)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6072861673376770489305933 else (if b < 39 then 6758579971515131756814313 else 5974299979503867831429747)) else (if b < 41 then 6051571294795663307703439 else (if b < 42 then 6234895336374965612212979 else 7335600012993675132727204))) else (if b < 46 then (if b < 44 then 6614903824609841604326755 else (if b < 45 then 5409753648827327514538835 else 5349390549661636440543835)) else (if b < 48 then (if b < 47 then 6150840759323427078028429 else 5658029779868822023076582) else (if b < 49 then 7360411356129357379958536 else 4455717086474839328759643))))))

theorem alpha_row_15 : alphaRow 15 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 15 380000000000000000000000000 alphaValues15
  · intro b
    fin_cases b
    · exact alpha_part_15_0
    · exact alpha_part_15_1
    · exact alpha_part_15_2
    · exact alpha_part_15_3
    · exact alpha_part_15_4
    · exact alpha_part_15_5
    · exact alpha_part_15_6
    · exact alpha_part_15_7
    · exact alpha_part_15_8
    · exact alpha_part_15_9
    · exact alpha_part_15_10
    · exact alpha_part_15_11
    · exact alpha_part_15_12
    · exact alpha_part_15_13
    · exact alpha_part_15_14
    · exact alpha_part_15_15
    · exact alpha_part_15_16
    · exact alpha_part_15_17
    · exact alpha_part_15_18
    · exact alpha_part_15_19
    · exact alpha_part_15_20
    · exact alpha_part_15_21
    · exact alpha_part_15_22
    · exact alpha_part_15_23
    · exact alpha_part_15_24
    · exact alpha_part_15_25
    · exact alpha_part_15_26
    · exact alpha_part_15_27
    · exact alpha_part_15_28
    · exact alpha_part_15_29
    · exact alpha_part_15_30
    · exact alpha_part_15_31
    · exact alpha_part_15_32
    · exact alpha_part_15_33
    · exact alpha_part_15_34
    · exact alpha_part_15_35
    · exact alpha_part_15_36
    · exact alpha_part_15_37
    · exact alpha_part_15_38
    · exact alpha_part_15_39
    · exact alpha_part_15_40
    · exact alpha_part_15_41
    · exact alpha_part_15_42
    · exact alpha_part_15_43
    · exact alpha_part_15_44
    · exact alpha_part_15_45
    · exact alpha_part_15_46
    · exact alpha_part_15_47
    · exact alpha_part_15_48
    · exact alpha_part_15_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
