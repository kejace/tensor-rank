module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized812 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176330274325448176289389283 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_812 (col : Nat) : specialized812 col = jrNat 812 col := by
  rfl

def alphaSpecial812 (b : Nat) : Nat :=
  sumNat (fun j => (specialized812 (20*b+j) - if 812 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_812 (b : Nat) : alphaPart 812 b = alphaSpecial812 b := by
  unfold alphaPart alphaSpecial812
  simp only [specialized_correct_812]

theorem alpha_part_812_0 : alphaPart 812 0 = 5231477509026086549612132 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_1 : alphaPart 812 1 = 5762748765620872208889283 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_2 : alphaPart 812 2 = 5456924235015524797870561 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_3 : alphaPart 812 3 = 5357467014773406073841863 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_4 : alphaPart 812 4 = 3307082440882597020678889 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_5 : alphaPart 812 5 = 4943037331934947286697013 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_6 : alphaPart 812 6 = 5950577410897953187039067 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_7 : alphaPart 812 7 = 4689521107011592363471289 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_8 : alphaPart 812 8 = 5504295586901788507682968 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_9 : alphaPart 812 9 = 5221694983703362592958518 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_10 : alphaPart 812 10 = 6289469741962075431961744 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_11 : alphaPart 812 11 = 5474236593652408673589330 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_12 : alphaPart 812 12 = 4920926633028867408633189 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_13 : alphaPart 812 13 = 6015531881385689264233848 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_14 : alphaPart 812 14 = 3905503974236159310540275 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_15 : alphaPart 812 15 = 5694076785400005393216876 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_16 : alphaPart 812 16 = 5296988690755957102447076 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_17 : alphaPart 812 17 = 3879659230582043337138960 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_18 : alphaPart 812 18 = 5604646473855763939505729 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_19 : alphaPart 812 19 = 6022164312859652775298648 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_20 : alphaPart 812 20 = 5157230120680330818911529 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_21 : alphaPart 812 21 = 5974803970946355919988092 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_22 : alphaPart 812 22 = 5238453997577059714501194 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_23 : alphaPart 812 23 = 4335739300425408596916869 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_24 : alphaPart 812 24 = 5324761284769043804526181 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_25 : alphaPart 812 25 = 4670074980332351917407353 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_26 : alphaPart 812 26 = 4626584460390443588568016 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_27 : alphaPart 812 27 = 6188041325102587222417622 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_28 : alphaPart 812 28 = 4476871869793601089835344 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_29 : alphaPart 812 29 = 4943162123236917891238956 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_30 : alphaPart 812 30 = 4982339015943735091209974 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_31 : alphaPart 812 31 = 5349840316687260796848000 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_32 : alphaPart 812 32 = 5639129055049399440766034 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_33 : alphaPart 812 33 = 5553571376103657606671915 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_34 : alphaPart 812 34 = 5386668513807598801901920 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_35 : alphaPart 812 35 = 4930200983733890938079147 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_36 : alphaPart 812 36 = 4719810838441753329665961 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_37 : alphaPart 812 37 = 6403017678514454696038494 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_38 : alphaPart 812 38 = 4275857144196848985831682 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_39 : alphaPart 812 39 = 5094109423583411291988532 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_40 : alphaPart 812 40 = 5254443491594089524955852 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_41 : alphaPart 812 41 = 3205591862750597133158275 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_42 : alphaPart 812 42 = 7283685379768245030802052 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_43 : alphaPart 812 43 = 5682181375879006761682984 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_44 : alphaPart 812 44 = 3962820672746625057572712 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_45 : alphaPart 812 45 = 5086108670535720257563638 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_46 : alphaPart 812 46 = 5842167007631869945932255 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_47 : alphaPart 812 47 = 4660027046763814396768335 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_48 : alphaPart 812 48 = 7141353574770613906867784 := by
  rw [alpha_special_eq_812]
  decide +kernel
theorem alpha_part_812_49 : alphaPart 812 49 = 5007004468636846241857045 := by
  rw [alpha_special_eq_812]
  decide +kernel

def alphaValues812 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5231477509026086549612132 else (if b < 2 then 5762748765620872208889283 else 5456924235015524797870561)) else (if b < 4 then 5357467014773406073841863 else (if b < 5 then 3307082440882597020678889 else 4943037331934947286697013))) else (if b < 9 then (if b < 7 then 5950577410897953187039067 else (if b < 8 then 4689521107011592363471289 else 5504295586901788507682968)) else (if b < 10 then 5221694983703362592958518 else (if b < 11 then 6289469741962075431961744 else 5474236593652408673589330)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4920926633028867408633189 else (if b < 14 then 6015531881385689264233848 else 3905503974236159310540275)) else (if b < 16 then 5694076785400005393216876 else (if b < 17 then 5296988690755957102447076 else 3879659230582043337138960))) else (if b < 21 then (if b < 19 then 5604646473855763939505729 else (if b < 20 then 6022164312859652775298648 else 5157230120680330818911529)) else (if b < 23 then (if b < 22 then 5974803970946355919988092 else 5238453997577059714501194) else (if b < 24 then 4335739300425408596916869 else 5324761284769043804526181))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4670074980332351917407353 else (if b < 27 then 4626584460390443588568016 else 6188041325102587222417622)) else (if b < 29 then 4476871869793601089835344 else (if b < 30 then 4943162123236917891238956 else 4982339015943735091209974))) else (if b < 34 then (if b < 32 then 5349840316687260796848000 else (if b < 33 then 5639129055049399440766034 else 5553571376103657606671915)) else (if b < 35 then 5386668513807598801901920 else (if b < 36 then 4930200983733890938079147 else 4719810838441753329665961)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6403017678514454696038494 else (if b < 39 then 4275857144196848985831682 else 5094109423583411291988532)) else (if b < 41 then 5254443491594089524955852 else (if b < 42 then 3205591862750597133158275 else 7283685379768245030802052))) else (if b < 46 then (if b < 44 then 5682181375879006761682984 else (if b < 45 then 3962820672746625057572712 else 5086108670535720257563638)) else (if b < 48 then (if b < 47 then 5842167007631869945932255 else 4660027046763814396768335) else (if b < 49 then 7141353574770613906867784 else 5007004468636846241857045))))))

theorem alpha_row_812 : alphaRow 812 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 812 380000000000000000000000000 alphaValues812
  · intro b
    fin_cases b
    · exact alpha_part_812_0
    · exact alpha_part_812_1
    · exact alpha_part_812_2
    · exact alpha_part_812_3
    · exact alpha_part_812_4
    · exact alpha_part_812_5
    · exact alpha_part_812_6
    · exact alpha_part_812_7
    · exact alpha_part_812_8
    · exact alpha_part_812_9
    · exact alpha_part_812_10
    · exact alpha_part_812_11
    · exact alpha_part_812_12
    · exact alpha_part_812_13
    · exact alpha_part_812_14
    · exact alpha_part_812_15
    · exact alpha_part_812_16
    · exact alpha_part_812_17
    · exact alpha_part_812_18
    · exact alpha_part_812_19
    · exact alpha_part_812_20
    · exact alpha_part_812_21
    · exact alpha_part_812_22
    · exact alpha_part_812_23
    · exact alpha_part_812_24
    · exact alpha_part_812_25
    · exact alpha_part_812_26
    · exact alpha_part_812_27
    · exact alpha_part_812_28
    · exact alpha_part_812_29
    · exact alpha_part_812_30
    · exact alpha_part_812_31
    · exact alpha_part_812_32
    · exact alpha_part_812_33
    · exact alpha_part_812_34
    · exact alpha_part_812_35
    · exact alpha_part_812_36
    · exact alpha_part_812_37
    · exact alpha_part_812_38
    · exact alpha_part_812_39
    · exact alpha_part_812_40
    · exact alpha_part_812_41
    · exact alpha_part_812_42
    · exact alpha_part_812_43
    · exact alpha_part_812_44
    · exact alpha_part_812_45
    · exact alpha_part_812_46
    · exact alpha_part_812_47
    · exact alpha_part_812_48
    · exact alpha_part_812_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
