module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized712 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r7 col / rDen col % 65536) + 1289742754490434434092230 * (r491 col / rDen col % 65536) + 1340131824096675042316540 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r17 col / rDen col % 65536) + 1150172004214148253514446 * (r501 col / rDen col % 65536) + 1192625449618627123809474 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r27 col / rDen col % 65536) + 1115311881797341111722068 * (r511 col / rDen col % 65536) + 1234101961522844757647164 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r37 col / rDen col % 65536) + 1219203403252092196534104 * (r521 col / rDen col % 65536) + 1165938362356579485847404 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r47 col / rDen col % 65536) + 1317151975578572611113934 * (r531 col / rDen col % 65536) + 1065896724037740006584745 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r57 col / rDen col % 65536) + 1104560122335359331244956 * (r541 col / rDen col % 65536) + 1117853768177660110478311 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r67 col / rDen col % 65536) + 1297995081366691513035862 * (r551 col / rDen col % 65536) + 1180630516441819610458384 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r77 col / rDen col % 65536) + 1180851931204857656837504 * (r561 col / rDen col % 65536) + 1167715347229497476150152 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r87 col / rDen col % 65536) + 1297745978239633921067552 * (r571 col / rDen col % 65536) + 1077920756484856586002128 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r97 col / rDen col % 65536) + 1202771075185853894256514 * (r581 col / rDen col % 65536) + 1217485750460006156464390 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r107 col / rDen col % 65536) + 1218883865525931071410024 * (r591 col / rDen col % 65536) + 1207521926627755973256850 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r117 col / rDen col % 65536) + 1223265143710520152563250 * (r601 col / rDen col % 65536) + 1200765594309208247835092 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r127 col / rDen col % 65536) + 1207088094004305347024750 * (r611 col / rDen col % 65536) + 1207781479778061980837554 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r137 col / rDen col % 65536) + 1254746659326409153609052 * (r621 col / rDen col % 65536) + 1230073131903522875117946 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r147 col / rDen col % 65536) + 830027549963049832850556 * (r631 col / rDen col % 65536) + 1660027958916636752652331 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r157 col / rDen col % 65536) + 1214786116930901086979390 * (r641 col / rDen col % 65536) + 1216587318762921572957590 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r167 col / rDen col % 65536) + 1189099051073383496089409 * (r651 col / rDen col % 65536) + 1168059945864855939136629 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r177 col / rDen col % 65536) + 1220559565544277614152304 * (r661 col / rDen col % 65536) + 1211362385798245721199132 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r187 col / rDen col % 65536) + 1276478887209676341564811 * (r671 col / rDen col % 65536) + 1199554419444180814606441 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r197 col / rDen col % 65536) + 1288590456474231682492816 * (r681 col / rDen col % 65536) + 1163149955210916846996904 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r207 col / rDen col % 65536) + 1226152479444828290876194 * (r691 col / rDen col % 65536) + 1206900265628663316644817 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r217 col / rDen col % 65536) + 1218335033815668859870748 * (r701 col / rDen col % 65536) + 1128794133585834871959948 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r227 col / rDen col % 65536) + 1317749570786784722634576 * (r711 col / rDen col % 65536) + 1099436212922649236796976 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r237 col / rDen col % 65536) + 1551963882621256228930250 * (r721 col / rDen col % 65536) + 975233245957809279603796 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r247 col / rDen col % 65536) + 1315620265914089822009173 * (r731 col / rDen col % 65536) + 1347637189132853024479609 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r257 col / rDen col % 65536) + 1151228284690478022785272 * (r741 col / rDen col % 65536) + 1275428257768797158459944 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r267 col / rDen col % 65536) + 1225965334875650762858421 * (r751 col / rDen col % 65536) + 1252824144748562897638123 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r277 col / rDen col % 65536) + 1229191270826600846433675 * (r761 col / rDen col % 65536) + 1231077574384878822354847 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r287 col / rDen col % 65536) + 1195242410263704065005765 * (r771 col / rDen col % 65536) + 1214743780891036549528579 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r297 col / rDen col % 65536) + 1299562154325511600129024 * (r781 col / rDen col % 65536) + 1222388126968094415855616 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r307 col / rDen col % 65536) + 1309882245208813352147776 * (r791 col / rDen col % 65536) + 1172952992531143750536776 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r317 col / rDen col % 65536) + 1071085184479543043621185 * (r801 col / rDen col % 65536) + 1056121517905015173197422 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r327 col / rDen col % 65536) + 988766233315292575075027 * (r811 col / rDen col % 65536) + 1035236793880048679240879 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r337 col / rDen col % 65536) + 1247729285448509669618476 * (r821 col / rDen col % 65536) + 1187467744519665721857001 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r347 col / rDen col % 65536) + 1161469200632765969412608 * (r831 col / rDen col % 65536) + 1175204786620053488945984 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r357 col / rDen col % 65536) + 1260947083846627825633296 * (r841 col / rDen col % 65536) + 1173245893268724481933472 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r367 col / rDen col % 65536) + 1252061928426583054549446 * (r851 col / rDen col % 65536) + 1248965749849289893989086 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r377 col / rDen col % 65536) + 1281742270772351339223220 * (r861 col / rDen col % 65536) + 1198334883972220757080672 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r387 col / rDen col % 65536) + 1199007301987622396402376 * (r871 col / rDen col % 65536) + 1151770046433892491835560 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r397 col / rDen col % 65536) + 1216194921215789897132118 * (r881 col / rDen col % 65536) + 1190807605676975725080534 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r407 col / rDen col % 65536) + 1041064562682591052940320 * (r891 col / rDen col % 65536) + 1245693020715107066266336 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r417 col / rDen col % 65536) + 1529200463244767504619532 * (r901 col / rDen col % 65536) + 1372271147334887586244582 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r427 col / rDen col % 65536) + 1195119168363606246403783 * (r911 col / rDen col % 65536) + 1254277029160054494256639 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r437 col / rDen col % 65536) + 1222637733841706353796324 * (r921 col / rDen col % 65536) + 1281724141313289467669051 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r447 col / rDen col % 65536) + 1418866174696863363172990 * (r931 col / rDen col % 65536) + 1025239702211686765120909 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r457 col / rDen col % 65536) + 1205225947637716180825346 * (r941 col / rDen col % 65536) + 1214146377069144833082500 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r467 col / rDen col % 65536) + 1155723210244183472530176 * (r951 col / rDen col % 65536) + 1262983379457128157029594 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r477 col / rDen col % 65536) + 1216193324345312642047652 * (r961 col / rDen col % 65536) + 1193300976054002273709837 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r487 col / rDen col % 65536) + 1169935482891900881079724 * (r971 col / rDen col % 65536) + 1195457080797987895031620 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177084027552673334351084336 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_712 (col : Nat) : specialized712 col = jrNat 712 col := by
  rfl

def alphaSpecial712 (b : Nat) : Nat :=
  sumNat (fun j => (specialized712 (20*b+j) - if 712 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_712 (b : Nat) : alphaPart 712 b = alphaSpecial712 b := by
  unfold alphaPart alphaSpecial712
  simp only [specialized_correct_712]

theorem alpha_part_712_0 : alphaPart 712 0 = 5402481371390347267670407 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_1 : alphaPart 712 1 = 4760342968361644815496927 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_2 : alphaPart 712 2 = 7517446588971836452462338 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_3 : alphaPart 712 3 = 6268717274622960663318169 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_4 : alphaPart 712 4 = 5565298856316952010284415 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_5 : alphaPart 712 5 = 7084849458129646819012726 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_6 : alphaPart 712 6 = 5803759103699001566101180 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_7 : alphaPart 712 7 = 6567110762416244219744842 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_8 : alphaPart 712 8 = 5554005237172516857485621 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_9 : alphaPart 712 9 = 6194405801269405031794535 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_10 : alphaPart 712 10 = 8506325713960821313527593 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_11 : alphaPart 712 11 = 6875915579581793081716233 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_12 : alphaPart 712 12 = 6663513748649071501776902 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_13 : alphaPart 712 13 = 5771540091225253378206079 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_14 : alphaPart 712 14 = 6707249198087955011053666 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_15 : alphaPart 712 15 = 6471359970458095799484312 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_16 : alphaPart 712 16 = 6194691201461600049226144 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_17 : alphaPart 712 17 = 5177641003125089308149294 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_18 : alphaPart 712 18 = 5002405921583536460067399 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_19 : alphaPart 712 19 = 6454375402780163254319261 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_20 : alphaPart 712 20 = 6076516773933937507326892 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_21 : alphaPart 712 21 = 8556914874932711069809132 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_22 : alphaPart 712 22 = 4919855462127708954304249 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_23 : alphaPart 712 23 = 6263558355799774596456269 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_24 : alphaPart 712 24 = 6037459294455951589870364 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_25 : alphaPart 712 25 = 5095000310779444515861504 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_26 : alphaPart 712 26 = 5093144783313879572960935 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_27 : alphaPart 712 27 = 7601139053366676123212072 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_28 : alphaPart 712 28 = 5757873437667890581199213 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_29 : alphaPart 712 29 = 7780812570647310638542895 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_30 : alphaPart 712 30 = 5204687088920148707826567 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_31 : alphaPart 712 31 = 6463701123364603721663257 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_32 : alphaPart 712 32 = 5336312880371035736797834 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_33 : alphaPart 712 33 = 6093063159382473038342968 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_34 : alphaPart 712 34 = 5474708341371961577054740 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_35 : alphaPart 712 35 = 5335769596586410266731569 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_36 : alphaPart 712 36 = 6644892389800181056135686 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_37 : alphaPart 712 37 = 5757785213433058984043333 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_38 : alphaPart 712 38 = 5695693436553335660899957 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_39 : alphaPart 712 39 = 5242518576312142439272553 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_40 : alphaPart 712 40 = 5756966958240760924222707 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_41 : alphaPart 712 41 = 4038778270581053748622550 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_42 : alphaPart 712 42 = 4871576328544904611308855 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_43 : alphaPart 712 43 = 4953585748036857978529041 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_44 : alphaPart 712 44 = 5648194016089746661925055 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_45 : alphaPart 712 45 = 7288001112908578032665772 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_46 : alphaPart 712 46 = 5673923566366475701815167 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_47 : alphaPart 712 47 = 6960133402650377399395311 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_48 : alphaPart 712 48 = 8083181148645314563922108 := by
  rw [alpha_special_eq_712]
  decide +kernel
theorem alpha_part_712_49 : alphaPart 712 49 = 6214465193518312965382895 := by
  rw [alpha_special_eq_712]
  decide +kernel

def alphaValues712 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5402481371390347267670407 else (if b < 2 then 4760342968361644815496927 else 7517446588971836452462338)) else (if b < 4 then 6268717274622960663318169 else (if b < 5 then 5565298856316952010284415 else 7084849458129646819012726))) else (if b < 9 then (if b < 7 then 5803759103699001566101180 else (if b < 8 then 6567110762416244219744842 else 5554005237172516857485621)) else (if b < 10 then 6194405801269405031794535 else (if b < 11 then 8506325713960821313527593 else 6875915579581793081716233)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6663513748649071501776902 else (if b < 14 then 5771540091225253378206079 else 6707249198087955011053666)) else (if b < 16 then 6471359970458095799484312 else (if b < 17 then 6194691201461600049226144 else 5177641003125089308149294))) else (if b < 21 then (if b < 19 then 5002405921583536460067399 else (if b < 20 then 6454375402780163254319261 else 6076516773933937507326892)) else (if b < 23 then (if b < 22 then 8556914874932711069809132 else 4919855462127708954304249) else (if b < 24 then 6263558355799774596456269 else 6037459294455951589870364))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5095000310779444515861504 else (if b < 27 then 5093144783313879572960935 else 7601139053366676123212072)) else (if b < 29 then 5757873437667890581199213 else (if b < 30 then 7780812570647310638542895 else 5204687088920148707826567))) else (if b < 34 then (if b < 32 then 6463701123364603721663257 else (if b < 33 then 5336312880371035736797834 else 6093063159382473038342968)) else (if b < 35 then 5474708341371961577054740 else (if b < 36 then 5335769596586410266731569 else 6644892389800181056135686)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5757785213433058984043333 else (if b < 39 then 5695693436553335660899957 else 5242518576312142439272553)) else (if b < 41 then 5756966958240760924222707 else (if b < 42 then 4038778270581053748622550 else 4871576328544904611308855))) else (if b < 46 then (if b < 44 then 4953585748036857978529041 else (if b < 45 then 5648194016089746661925055 else 7288001112908578032665772)) else (if b < 48 then (if b < 47 then 5673923566366475701815167 else 6960133402650377399395311) else (if b < 49 then 8083181148645314563922108 else 6214465193518312965382895))))))

theorem alpha_row_712 : alphaRow 712 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 712 380000000000000000000000000 alphaValues712
  · intro b
    fin_cases b
    · exact alpha_part_712_0
    · exact alpha_part_712_1
    · exact alpha_part_712_2
    · exact alpha_part_712_3
    · exact alpha_part_712_4
    · exact alpha_part_712_5
    · exact alpha_part_712_6
    · exact alpha_part_712_7
    · exact alpha_part_712_8
    · exact alpha_part_712_9
    · exact alpha_part_712_10
    · exact alpha_part_712_11
    · exact alpha_part_712_12
    · exact alpha_part_712_13
    · exact alpha_part_712_14
    · exact alpha_part_712_15
    · exact alpha_part_712_16
    · exact alpha_part_712_17
    · exact alpha_part_712_18
    · exact alpha_part_712_19
    · exact alpha_part_712_20
    · exact alpha_part_712_21
    · exact alpha_part_712_22
    · exact alpha_part_712_23
    · exact alpha_part_712_24
    · exact alpha_part_712_25
    · exact alpha_part_712_26
    · exact alpha_part_712_27
    · exact alpha_part_712_28
    · exact alpha_part_712_29
    · exact alpha_part_712_30
    · exact alpha_part_712_31
    · exact alpha_part_712_32
    · exact alpha_part_712_33
    · exact alpha_part_712_34
    · exact alpha_part_712_35
    · exact alpha_part_712_36
    · exact alpha_part_712_37
    · exact alpha_part_712_38
    · exact alpha_part_712_39
    · exact alpha_part_712_40
    · exact alpha_part_712_41
    · exact alpha_part_712_42
    · exact alpha_part_712_43
    · exact alpha_part_712_44
    · exact alpha_part_712_45
    · exact alpha_part_712_46
    · exact alpha_part_712_47
    · exact alpha_part_712_48
    · exact alpha_part_712_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
