module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized962 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r9 col / rDen col % 65536) + 1210411796787080968769000 * (r496 col / rDen col % 65536) + 1211716976247427308506656 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r19 col / rDen col % 65536) + 988481276420279139886336 * (r506 col / rDen col % 65536) + 1188526669536698956271872 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r29 col / rDen col % 65536) + 1231145222396331845134359 * (r516 col / rDen col % 65536) + 1189514736569777416349345 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r39 col / rDen col % 65536) + 1220780323705206852747018 * (r526 col / rDen col % 65536) + 1278827635581586463397339 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r49 col / rDen col % 65536) + 1290615283036868785704670 * (r536 col / rDen col % 65536) + 1142022811300306262049729 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r59 col / rDen col % 65536) + 1239774785332398231184700 * (r546 col / rDen col % 65536) + 1177884096896866288569904 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r69 col / rDen col % 65536) + 1290007070553723511154036 * (r556 col / rDen col % 65536) + 1301045520724209142056206 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r79 col / rDen col % 65536) + 1066346984054745008589568 * (r566 col / rDen col % 65536) + 1170298670079652521058696 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r89 col / rDen col % 65536) + 1183636229638426896998944 * (r576 col / rDen col % 65536) + 1256060222223257324853856 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r99 col / rDen col % 65536) + 1118650961627012451839872 * (r586 col / rDen col % 65536) + 1192802396219704612720768 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r109 col / rDen col % 65536) + 975248633014817421146800 * (r596 col / rDen col % 65536) + 930807659510371210886374 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r119 col / rDen col % 65536) + 1178632967234477409522091 * (r606 col / rDen col % 65536) + 1226473576983675872556706 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r129 col / rDen col % 65536) + 1221007215675551685140774 * (r616 col / rDen col % 65536) + 1217694315731116974195274 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r139 col / rDen col % 65536) + 1230712993604119768668480 * (r626 col / rDen col % 65536) + 1145967636571689706327328 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r149 col / rDen col % 65536) + 1324659840530138284552532 * (r636 col / rDen col % 65536) + 1189456480880236866296892 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r159 col / rDen col % 65536) + 1203165380733880415441993 * (r646 col / rDen col % 65536) + 1168948062031425271995928 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r169 col / rDen col % 65536) + 1151174027119400207424520 * (r656 col / rDen col % 65536) + 1040226805175918985185080 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r179 col / rDen col % 65536) + 1249003145321439586526304 * (r666 col / rDen col % 65536) + 1260096899833438649187184 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r189 col / rDen col % 65536) + 1260330205521411317223641 * (r676 col / rDen col % 65536) + 1264283348018998153977448 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r199 col / rDen col % 65536) + 1093021774816572079661156 * (r686 col / rDen col % 65536) + 934958371316223926498990 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r209 col / rDen col % 65536) + 1221224009554965773462614 * (r696 col / rDen col % 65536) + 1208893958588177346022825 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r219 col / rDen col % 65536) + 1194140822493406942966553 * (r706 col / rDen col % 65536) + 1109394085475738860096706 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r229 col / rDen col % 65536) + 1268822123880945126012286 * (r716 col / rDen col % 65536) + 1248433385478446541939817 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r239 col / rDen col % 65536) + 1075587743757795280545066 * (r726 col / rDen col % 65536) + 1293902889137656086773416 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r249 col / rDen col % 65536) + 1359387027044309570854477 * (r736 col / rDen col % 65536) + 1249021741810280719615757 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r259 col / rDen col % 65536) + 1022099753422163795630377 * (r746 col / rDen col % 65536) + 1234201780072669004652337 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r269 col / rDen col % 65536) + 1150074717777439946577726 * (r756 col / rDen col % 65536) + 1210180085599440011409056 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r279 col / rDen col % 65536) + 1271001933470803880199680 * (r766 col / rDen col % 65536) + 1196179801448737953135616 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r289 col / rDen col % 65536) + 999774653824537988501755 * (r776 col / rDen col % 65536) + 941028428548682537332811 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r299 col / rDen col % 65536) + 1145225748762499268795745 * (r786 col / rDen col % 65536) + 1202657989714284443739538 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r309 col / rDen col % 65536) + 1041737778250951171955296 * (r796 col / rDen col % 65536) + 928579685591538197922352 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r319 col / rDen col % 65536) + 1241357738659644623839152 * (r806 col / rDen col % 65536) + 1174834771930143067290464 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r329 col / rDen col % 65536) + 1181172017976335221744723 * (r816 col / rDen col % 65536) + 1216627453160512865482538 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r339 col / rDen col % 65536) + 1205254518856631160966976 * (r826 col / rDen col % 65536) + 1202952451708982820693264 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r349 col / rDen col % 65536) + 1323350106816401573642016 * (r836 col / rDen col % 65536) + 1015250955196385362887506 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r359 col / rDen col % 65536) + 1319560875250334020996726 * (r846 col / rDen col % 65536) + 1219825531511404375165411 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r369 col / rDen col % 65536) + 1413449602903917159671488 * (r856 col / rDen col % 65536) + 1256471479009768671419584 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r379 col / rDen col % 65536) + 1257624675940178178374060 * (r866 col / rDen col % 65536) + 1184410017273685099762552 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r389 col / rDen col % 65536) + 1205188973095211256514826 * (r876 col / rDen col % 65536) + 1161767735259614823386250 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r399 col / rDen col % 65536) + 1223927023194189407949202 * (r886 col / rDen col % 65536) + 1086631189217867203231876 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r409 col / rDen col % 65536) + 1143558858561644785518184 * (r896 col / rDen col % 65536) + 1167187691286133548048680 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r419 col / rDen col % 65536) + 1020249391243284892923976 * (r906 col / rDen col % 65536) + 1357736948780197600482026 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r429 col / rDen col % 65536) + 1181585965307969905357636 * (r916 col / rDen col % 65536) + 1143525849481528514588416 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r439 col / rDen col % 65536) + 1207018668514266922748288 * (r926 col / rDen col % 65536) + 1192987403302800203389152 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r449 col / rDen col % 65536) + 1363136449910985439870046 * (r936 col / rDen col % 65536) + 1126737694915765886199021 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r459 col / rDen col % 65536) + 1259014317625986083739261 * (r946 col / rDen col % 65536) + 1212322635126510087979080 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r469 col / rDen col % 65536) + 1324396329032762193906176 * (r956 col / rDen col % 65536) + 1225459876602836162022576 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r479 col / rDen col % 65536) + 1216192662791030194611720 * (r966 col / rDen col % 65536) + 1253316660298871816213334 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r489 col / rDen col % 65536) + 1214304087782033513336833 * (r976 col / rDen col % 65536) + 1182498020639770352218053 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 175635437262646151085526796 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_962 (col : Nat) : specialized962 col = jrNat 962 col := by
  rfl

def alphaSpecial962 (b : Nat) : Nat :=
  sumNat (fun j => (specialized962 (20*b+j) - if 962 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_962 (b : Nat) : alphaPart 962 b = alphaSpecial962 b := by
  unfold alphaPart alphaSpecial962
  simp only [specialized_correct_962]

theorem alpha_part_962_0 : alphaPart 962 0 = 5230700135848864911698614 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_1 : alphaPart 962 1 = 4290976341442101253205063 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_2 : alphaPart 962 2 = 6104273162682541055156514 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_3 : alphaPart 962 3 = 5876794000577814858346330 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_4 : alphaPart 962 4 = 2959439738647039905001444 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_5 : alphaPart 962 5 = 5515960898106554249446585 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_6 : alphaPart 962 6 = 5865020860249545498384994 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_7 : alphaPart 962 7 = 5190555532683048435094586 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_8 : alphaPart 962 8 = 4954901164877809134656443 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_9 : alphaPart 962 9 = 4278602928308924909700993 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_10 : alphaPart 962 10 = 5593991159209482006701691 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_11 : alphaPart 962 11 = 5974391897729787135121800 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_12 : alphaPart 962 12 = 4437067827406126097307990 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_13 : alphaPart 962 13 = 4509413683554675357398191 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_14 : alphaPart 962 14 = 4703780204209790407912786 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_15 : alphaPart 962 15 = 4540059608695421311104665 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_16 : alphaPart 962 16 = 3857812238403712386737252 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_17 : alphaPart 962 17 = 4710903717006869600149491 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_18 : alphaPart 962 18 = 4131315262370160412931817 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_19 : alphaPart 962 19 = 4511969575903907949752278 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_20 : alphaPart 962 20 = 5378078475095211561196356 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_21 : alphaPart 962 21 = 4145527126932677834881225 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_22 : alphaPart 962 22 = 3413501995557839512212346 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_23 : alphaPart 962 23 = 4063987365289524878787037 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_24 : alphaPart 962 24 = 4837962896413605312727813 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_25 : alphaPart 962 25 = 5724119460011725947004907 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_26 : alphaPart 962 26 = 2384618948253518744891500 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_27 : alphaPart 962 27 = 5786681780370786708978096 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_28 : alphaPart 962 28 = 5765462825474053280381058 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_29 : alphaPart 962 29 = 4822276002483977253159494 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_30 : alphaPart 962 30 = 5055876587987726180904396 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_31 : alphaPart 962 31 = 5370060720900051192003812 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_32 : alphaPart 962 32 = 4822413785745702448603671 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_33 : alphaPart 962 33 = 6990970589693587058053845 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_34 : alphaPart 962 34 = 5366529877680447052759499 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_35 : alphaPart 962 35 = 4502348545020766015532896 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_36 : alphaPart 962 36 = 4801107704303456241784285 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_37 : alphaPart 962 37 = 4832086738025565086742922 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_38 : alphaPart 962 38 = 5596609033152733214148115 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_39 : alphaPart 962 39 = 5284301990516992284062234 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_40 : alphaPart 962 40 = 6100479619749524934747383 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_41 : alphaPart 962 41 = 4891186977143209018816805 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_42 : alphaPart 962 42 = 3998396635877781629086245 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_43 : alphaPart 962 43 = 4619728193526395494069111 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_44 : alphaPart 962 44 = 6079130411842317220660733 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_45 : alphaPart 962 45 = 6855870988254609465340810 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_46 : alphaPart 962 46 = 5980682194824048209033508 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_47 : alphaPart 962 47 = 4594933772300671110370304 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_48 : alphaPart 962 48 = 5340308423702325945156905 := by
  rw [alpha_special_eq_962]
  decide +kernel
theorem alpha_part_962_49 : alphaPart 962 49 = 5810938196792109041113421 := by
  rw [alpha_special_eq_962]
  decide +kernel

def alphaValues962 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5230700135848864911698614 else (if b < 2 then 4290976341442101253205063 else 6104273162682541055156514)) else (if b < 4 then 5876794000577814858346330 else (if b < 5 then 2959439738647039905001444 else 5515960898106554249446585))) else (if b < 9 then (if b < 7 then 5865020860249545498384994 else (if b < 8 then 5190555532683048435094586 else 4954901164877809134656443)) else (if b < 10 then 4278602928308924909700993 else (if b < 11 then 5593991159209482006701691 else 5974391897729787135121800)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4437067827406126097307990 else (if b < 14 then 4509413683554675357398191 else 4703780204209790407912786)) else (if b < 16 then 4540059608695421311104665 else (if b < 17 then 3857812238403712386737252 else 4710903717006869600149491))) else (if b < 21 then (if b < 19 then 4131315262370160412931817 else (if b < 20 then 4511969575903907949752278 else 5378078475095211561196356)) else (if b < 23 then (if b < 22 then 4145527126932677834881225 else 3413501995557839512212346) else (if b < 24 then 4063987365289524878787037 else 4837962896413605312727813))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5724119460011725947004907 else (if b < 27 then 2384618948253518744891500 else 5786681780370786708978096)) else (if b < 29 then 5765462825474053280381058 else (if b < 30 then 4822276002483977253159494 else 5055876587987726180904396))) else (if b < 34 then (if b < 32 then 5370060720900051192003812 else (if b < 33 then 4822413785745702448603671 else 6990970589693587058053845)) else (if b < 35 then 5366529877680447052759499 else (if b < 36 then 4502348545020766015532896 else 4801107704303456241784285)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4832086738025565086742922 else (if b < 39 then 5596609033152733214148115 else 5284301990516992284062234)) else (if b < 41 then 6100479619749524934747383 else (if b < 42 then 4891186977143209018816805 else 3998396635877781629086245))) else (if b < 46 then (if b < 44 then 4619728193526395494069111 else (if b < 45 then 6079130411842317220660733 else 6855870988254609465340810)) else (if b < 48 then (if b < 47 then 5980682194824048209033508 else 4594933772300671110370304) else (if b < 49 then 5340308423702325945156905 else 5810938196792109041113421))))))

theorem alpha_row_962 : alphaRow 962 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 962 380000000000000000000000000 alphaValues962
  · intro b
    fin_cases b
    · exact alpha_part_962_0
    · exact alpha_part_962_1
    · exact alpha_part_962_2
    · exact alpha_part_962_3
    · exact alpha_part_962_4
    · exact alpha_part_962_5
    · exact alpha_part_962_6
    · exact alpha_part_962_7
    · exact alpha_part_962_8
    · exact alpha_part_962_9
    · exact alpha_part_962_10
    · exact alpha_part_962_11
    · exact alpha_part_962_12
    · exact alpha_part_962_13
    · exact alpha_part_962_14
    · exact alpha_part_962_15
    · exact alpha_part_962_16
    · exact alpha_part_962_17
    · exact alpha_part_962_18
    · exact alpha_part_962_19
    · exact alpha_part_962_20
    · exact alpha_part_962_21
    · exact alpha_part_962_22
    · exact alpha_part_962_23
    · exact alpha_part_962_24
    · exact alpha_part_962_25
    · exact alpha_part_962_26
    · exact alpha_part_962_27
    · exact alpha_part_962_28
    · exact alpha_part_962_29
    · exact alpha_part_962_30
    · exact alpha_part_962_31
    · exact alpha_part_962_32
    · exact alpha_part_962_33
    · exact alpha_part_962_34
    · exact alpha_part_962_35
    · exact alpha_part_962_36
    · exact alpha_part_962_37
    · exact alpha_part_962_38
    · exact alpha_part_962_39
    · exact alpha_part_962_40
    · exact alpha_part_962_41
    · exact alpha_part_962_42
    · exact alpha_part_962_43
    · exact alpha_part_962_44
    · exact alpha_part_962_45
    · exact alpha_part_962_46
    · exact alpha_part_962_47
    · exact alpha_part_962_48
    · exact alpha_part_962_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
