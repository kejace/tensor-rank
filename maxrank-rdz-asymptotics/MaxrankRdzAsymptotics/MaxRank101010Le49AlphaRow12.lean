module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized12 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176096234760800663127988894 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_12 (col : Nat) : specialized12 col = jrNat 12 col := by
  rfl

def alphaSpecial12 (b : Nat) : Nat :=
  sumNat (fun j => (specialized12 (20*b+j) - if 12 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_12 (b : Nat) : alphaPart 12 b = alphaSpecial12 b := by
  unfold alphaPart alphaSpecial12
  simp only [specialized_correct_12]

theorem alpha_part_12_0 : alphaPart 12 0 = 4196452573570052842463368 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_1 : alphaPart 12 1 = 10031323963387911414518116 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_2 : alphaPart 12 2 = 8224622026853959775137863 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_3 : alphaPart 12 3 = 7243824016211485283135659 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_4 : alphaPart 12 4 = 6617112199685052901246690 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_5 : alphaPart 12 5 = 6330315860468679406428625 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_6 : alphaPart 12 6 = 8380521674100061010377691 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_7 : alphaPart 12 7 = 5131645692668365297224655 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_8 : alphaPart 12 8 = 3249077600353649739753846 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_9 : alphaPart 12 9 = 5352259800746085546983734 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_10 : alphaPart 12 10 = 6047038701186573894920103 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_11 : alphaPart 12 11 = 5813165982648718033027303 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_12 : alphaPart 12 12 = 5885776018682991907046884 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_13 : alphaPart 12 13 = 6844435930902945314329916 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_14 : alphaPart 12 14 = 5976502991549127932476455 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_15 : alphaPart 12 15 = 6963760031579824877493895 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_16 : alphaPart 12 16 = 7966692357093790542679833 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_17 : alphaPart 12 17 = 8096105622229617342567423 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_18 : alphaPart 12 18 = 8854873046557279112411372 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_19 : alphaPart 12 19 = 6679703109398685315131575 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_20 : alphaPart 12 20 = 5141938926545958340442504 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_21 : alphaPart 12 21 = 6963929153310724250142452 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_22 : alphaPart 12 22 = 6976545363725613816392456 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_23 : alphaPart 12 23 = 7480597290355689136292936 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_24 : alphaPart 12 24 = 3442792844966542764272183 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_25 : alphaPart 12 25 = 6511368606867695699850817 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_26 : alphaPart 12 26 = 5385436388965490587487223 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_27 : alphaPart 12 27 = 5564711472034915911041347 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_28 : alphaPart 12 28 = 5071172449242446994636419 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_29 : alphaPart 12 29 = 6453461659940024223937406 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_30 : alphaPart 12 30 = 5563185081204079330451309 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_31 : alphaPart 12 31 = 5904988141598034345143674 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_32 : alphaPart 12 32 = 7316234846060125091747991 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_33 : alphaPart 12 33 = 5875763528330063499169143 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_34 : alphaPart 12 34 = 6362913955864005420275964 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_35 : alphaPart 12 35 = 6270451304611377560941543 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_36 : alphaPart 12 36 = 6327898303672582086837748 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_37 : alphaPart 12 37 = 7864147638061675750165112 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_38 : alphaPart 12 38 = 5429874303615181663791470 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_39 : alphaPart 12 39 = 5065932250141494357434721 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_40 : alphaPart 12 40 = 4863423751199887716296295 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_41 : alphaPart 12 41 = 6793045730250096486523504 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_42 : alphaPart 12 42 = 5943187784533680572073601 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_43 : alphaPart 12 43 = 6032534857889539134608981 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_44 : alphaPart 12 44 = 5730491533660734653133865 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_45 : alphaPart 12 45 = 7261992693475757494634225 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_46 : alphaPart 12 46 = 6591129677621446476957411 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_47 : alphaPart 12 47 = 5127235891412243918887332 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_48 : alphaPart 12 48 = 6475154017573088976666611 := by
  rw [alpha_special_eq_12]
  decide +kernel
theorem alpha_part_12_49 : alphaPart 12 49 = 6208708245804132038382540 := by
  rw [alpha_special_eq_12]
  decide +kernel

def alphaValues12 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4196452573570052842463368 else (if b < 2 then 10031323963387911414518116 else 8224622026853959775137863)) else (if b < 4 then 7243824016211485283135659 else (if b < 5 then 6617112199685052901246690 else 6330315860468679406428625))) else (if b < 9 then (if b < 7 then 8380521674100061010377691 else (if b < 8 then 5131645692668365297224655 else 3249077600353649739753846)) else (if b < 10 then 5352259800746085546983734 else (if b < 11 then 6047038701186573894920103 else 5813165982648718033027303)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5885776018682991907046884 else (if b < 14 then 6844435930902945314329916 else 5976502991549127932476455)) else (if b < 16 then 6963760031579824877493895 else (if b < 17 then 7966692357093790542679833 else 8096105622229617342567423))) else (if b < 21 then (if b < 19 then 8854873046557279112411372 else (if b < 20 then 6679703109398685315131575 else 5141938926545958340442504)) else (if b < 23 then (if b < 22 then 6963929153310724250142452 else 6976545363725613816392456) else (if b < 24 then 7480597290355689136292936 else 3442792844966542764272183))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6511368606867695699850817 else (if b < 27 then 5385436388965490587487223 else 5564711472034915911041347)) else (if b < 29 then 5071172449242446994636419 else (if b < 30 then 6453461659940024223937406 else 5563185081204079330451309))) else (if b < 34 then (if b < 32 then 5904988141598034345143674 else (if b < 33 then 7316234846060125091747991 else 5875763528330063499169143)) else (if b < 35 then 6362913955864005420275964 else (if b < 36 then 6270451304611377560941543 else 6327898303672582086837748)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7864147638061675750165112 else (if b < 39 then 5429874303615181663791470 else 5065932250141494357434721)) else (if b < 41 then 4863423751199887716296295 else (if b < 42 then 6793045730250096486523504 else 5943187784533680572073601))) else (if b < 46 then (if b < 44 then 6032534857889539134608981 else (if b < 45 then 5730491533660734653133865 else 7261992693475757494634225)) else (if b < 48 then (if b < 47 then 6591129677621446476957411 else 5127235891412243918887332) else (if b < 49 then 6475154017573088976666611 else 6208708245804132038382540))))))

theorem alpha_row_12 : alphaRow 12 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 12 380000000000000000000000000 alphaValues12
  · intro b
    fin_cases b
    · exact alpha_part_12_0
    · exact alpha_part_12_1
    · exact alpha_part_12_2
    · exact alpha_part_12_3
    · exact alpha_part_12_4
    · exact alpha_part_12_5
    · exact alpha_part_12_6
    · exact alpha_part_12_7
    · exact alpha_part_12_8
    · exact alpha_part_12_9
    · exact alpha_part_12_10
    · exact alpha_part_12_11
    · exact alpha_part_12_12
    · exact alpha_part_12_13
    · exact alpha_part_12_14
    · exact alpha_part_12_15
    · exact alpha_part_12_16
    · exact alpha_part_12_17
    · exact alpha_part_12_18
    · exact alpha_part_12_19
    · exact alpha_part_12_20
    · exact alpha_part_12_21
    · exact alpha_part_12_22
    · exact alpha_part_12_23
    · exact alpha_part_12_24
    · exact alpha_part_12_25
    · exact alpha_part_12_26
    · exact alpha_part_12_27
    · exact alpha_part_12_28
    · exact alpha_part_12_29
    · exact alpha_part_12_30
    · exact alpha_part_12_31
    · exact alpha_part_12_32
    · exact alpha_part_12_33
    · exact alpha_part_12_34
    · exact alpha_part_12_35
    · exact alpha_part_12_36
    · exact alpha_part_12_37
    · exact alpha_part_12_38
    · exact alpha_part_12_39
    · exact alpha_part_12_40
    · exact alpha_part_12_41
    · exact alpha_part_12_42
    · exact alpha_part_12_43
    · exact alpha_part_12_44
    · exact alpha_part_12_45
    · exact alpha_part_12_46
    · exact alpha_part_12_47
    · exact alpha_part_12_48
    · exact alpha_part_12_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
