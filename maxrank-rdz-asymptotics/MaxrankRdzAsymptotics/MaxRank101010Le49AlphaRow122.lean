module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized122 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196900440794005903244757 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r982 col / rDen col % 65536))) + (991324471942041775414076 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r992 col / rDen col % 65536))) + (1105347626074836773744956 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1002 col / rDen col % 65536))) + (1204418766526897109791746 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1012 col / rDen col % 65536))) + (1257569277926918732196376 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1022 col / rDen col % 65536))) + (1052815122323845410228692 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1032 col / rDen col % 65536))) + (1150843945180003522406814 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1042 col / rDen col % 65536))) + (1246068087133801828956736 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1052 col / rDen col % 65536))) + (1227217322305843665996832 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1062 col / rDen col % 65536))) + (1251106539034141706840905 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1072 col / rDen col % 65536))) + (1096872381272420359926736 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1082 col / rDen col % 65536))) + (1236137427739525606442320 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1092 col / rDen col % 65536))) + (1347702983646046760126565 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1102 col / rDen col % 65536))) + (1216474266913275652796576 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1112 col / rDen col % 65536))) + (1428944207780192222653088 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1122 col / rDen col % 65536))) + (1237185950417459153703169 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1132 col / rDen col % 65536))) + (1238219026088665330563849 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1142 col / rDen col % 65536))) + (1281709273724470368890564 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1152 col / rDen col % 65536))) + (1089600084716631842060781 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1162 col / rDen col % 65536))) + (1132687445614076298407056 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1172 col / rDen col % 65536))) + (1172731090361436855337030 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1182 col / rDen col % 65536))) + (1229489579025386937578686 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1192 col / rDen col % 65536))) + (1110412962125393538330086 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1202 col / rDen col % 65536))) + (1462879631663803744587524 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1212 col / rDen col % 65536))) + (1370940751137476451102277 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1222 col / rDen col % 65536))) + (1087113716549390421046567 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1232 col / rDen col % 65536))) + (1212215469143112959754036 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1242 col / rDen col % 65536))) + (1326620308648236835080217 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1252 col / rDen col % 65536))) + (1034152009821788528503858 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1262 col / rDen col % 65536))) + (1194614427598864125302021 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1272 col / rDen col % 65536))) + (1127277536899583085856936 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1282 col / rDen col % 65536))) + (1064835756758274430913897 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1292 col / rDen col % 65536))) + (1363063531399439156255623 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1302 col / rDen col % 65536))) + (1232378984814885136530976 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1312 col / rDen col % 65536))) + (1208461683705652477251872 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1322 col / rDen col % 65536))) + (1115390818276547214167716 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1332 col / rDen col % 65536))) + (1102590966891072018760032 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1342 col / rDen col % 65536))) + (1299213833330842586105008 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1352 col / rDen col % 65536))) + (1208204512491465576184951 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1362 col / rDen col % 65536))) + (1199694407042452297624274 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1372 col / rDen col % 65536))) + (1168388892694347204034525 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1382 col / rDen col % 65536))) + (1302854792381109699719704 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1392 col / rDen col % 65536))) + (1255796072535085932256192 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1402 col / rDen col % 65536))) + (1230275685917665970172876 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1412 col / rDen col % 65536))) + (1245494956607108422544032 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1422 col / rDen col % 65536))) + (1215533348966198043824896 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1432 col / rDen col % 65536))) + (1195222246463893312002176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1442 col / rDen col % 65536))) + (1209649763611780073422068 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1452 col / rDen col % 65536))) + (1190197179031074590711116 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176371536063144257996610831 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_122 (col : Nat) : specialized122 col = jrNat 122 col := by
  rfl

def alphaSpecial122 (b : Nat) : Nat :=
  sumNat (fun j => (specialized122 (20*b+j) - if 122 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_122 (b : Nat) : alphaPart 122 b = alphaSpecial122 b := by
  unfold alphaPart alphaSpecial122
  simp only [specialized_correct_122]

theorem alpha_part_122_0 : alphaPart 122 0 = 5619201630847253530641444 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_1 : alphaPart 122 1 = 5574894110834978715720422 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_2 : alphaPart 122 2 = 5838340555858570782566724 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_3 : alphaPart 122 3 = 3883479650248837909788647 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_4 : alphaPart 122 4 = 4556859940963176005454509 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_5 : alphaPart 122 5 = 6005044943642284195333781 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_6 : alphaPart 122 6 = 3884293756855635781684340 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_7 : alphaPart 122 7 = 4100298208460106296545602 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_8 : alphaPart 122 8 = 5774067298805631450919616 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_9 : alphaPart 122 9 = 4373567417526866755169493 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_10 : alphaPart 122 10 = 5146940205626132327189745 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_11 : alphaPart 122 11 = 5092019289540002318872229 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_12 : alphaPart 122 12 = 4104404180538319130836810 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_13 : alphaPart 122 13 = 4795647560491335916607994 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_14 : alphaPart 122 14 = 4095860113394593796470938 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_15 : alphaPart 122 15 = 6099392617305310576606901 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_16 : alphaPart 122 16 = 6041501345946980451493269 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_17 : alphaPart 122 17 = 5005196397374570171725023 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_18 : alphaPart 122 18 = 3751626200566736651929966 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_19 : alphaPart 122 19 = 5840010513903305232378673 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_20 : alphaPart 122 20 = 4896978334586006734829971 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_21 : alphaPart 122 21 = 5607468725677587274359148 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_22 : alphaPart 122 22 = 7204739047582529160017103 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_23 : alphaPart 122 23 = 4836076760688638692519471 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_24 : alphaPart 122 24 = 4147208286533311723911837 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_25 : alphaPart 122 25 = 5457332628278357736635794 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_26 : alphaPart 122 26 = 5136495467836569756448113 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_27 : alphaPart 122 27 = 6239596061011625517044251 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_28 : alphaPart 122 28 = 6145443183848207179016890 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_29 : alphaPart 122 29 = 5092131636891036725906254 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_30 : alphaPart 122 30 = 3651264143027164466513000 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_31 : alphaPart 122 31 = 5006103645238140525695582 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_32 : alphaPart 122 32 = 5306483500665455673555918 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_33 : alphaPart 122 33 = 4648664545204634515809575 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_34 : alphaPart 122 34 = 3235052763398921429724385 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_35 : alphaPart 122 35 = 5947865572502040433519521 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_36 : alphaPart 122 36 = 5579406093972836372978398 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_37 : alphaPart 122 37 = 4431174268828929878241624 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_38 : alphaPart 122 38 = 4504538079129574803638099 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_39 : alphaPart 122 39 = 4579989209480099977281032 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_40 : alphaPart 122 40 = 6464616889415805333121222 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_41 : alphaPart 122 41 = 4896305620670758198849138 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_42 : alphaPart 122 42 = 4374473674229304891396264 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_43 : alphaPart 122 43 = 4458100220661845295952925 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_44 : alphaPart 122 44 = 5827736123343396571475987 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_45 : alphaPart 122 45 = 5234463784752786567489479 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_46 : alphaPart 122 46 = 4751284908476363262806459 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_47 : alphaPart 122 47 = 4995961909595597859583401 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_48 : alphaPart 122 48 = 5148642711007328590684705 := by
  rw [alpha_special_eq_122]
  decide +kernel
theorem alpha_part_122_49 : alphaPart 122 49 = 4823550604645173908977749 := by
  rw [alpha_special_eq_122]
  decide +kernel

def alphaValues122 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5619201630847253530641444 else (if b < 2 then 5574894110834978715720422 else 5838340555858570782566724)) else (if b < 4 then 3883479650248837909788647 else (if b < 5 then 4556859940963176005454509 else 6005044943642284195333781))) else (if b < 9 then (if b < 7 then 3884293756855635781684340 else (if b < 8 then 4100298208460106296545602 else 5774067298805631450919616)) else (if b < 10 then 4373567417526866755169493 else (if b < 11 then 5146940205626132327189745 else 5092019289540002318872229)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4104404180538319130836810 else (if b < 14 then 4795647560491335916607994 else 4095860113394593796470938)) else (if b < 16 then 6099392617305310576606901 else (if b < 17 then 6041501345946980451493269 else 5005196397374570171725023))) else (if b < 21 then (if b < 19 then 3751626200566736651929966 else (if b < 20 then 5840010513903305232378673 else 4896978334586006734829971)) else (if b < 23 then (if b < 22 then 5607468725677587274359148 else 7204739047582529160017103) else (if b < 24 then 4836076760688638692519471 else 4147208286533311723911837))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5457332628278357736635794 else (if b < 27 then 5136495467836569756448113 else 6239596061011625517044251)) else (if b < 29 then 6145443183848207179016890 else (if b < 30 then 5092131636891036725906254 else 3651264143027164466513000))) else (if b < 34 then (if b < 32 then 5006103645238140525695582 else (if b < 33 then 5306483500665455673555918 else 4648664545204634515809575)) else (if b < 35 then 3235052763398921429724385 else (if b < 36 then 5947865572502040433519521 else 5579406093972836372978398)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4431174268828929878241624 else (if b < 39 then 4504538079129574803638099 else 4579989209480099977281032)) else (if b < 41 then 6464616889415805333121222 else (if b < 42 then 4896305620670758198849138 else 4374473674229304891396264))) else (if b < 46 then (if b < 44 then 4458100220661845295952925 else (if b < 45 then 5827736123343396571475987 else 5234463784752786567489479)) else (if b < 48 then (if b < 47 then 4751284908476363262806459 else 4995961909595597859583401) else (if b < 49 then 5148642711007328590684705 else 4823550604645173908977749))))))

theorem alpha_row_122 : alphaRow 122 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 122 380000000000000000000000000 alphaValues122
  · intro b
    fin_cases b
    · exact alpha_part_122_0
    · exact alpha_part_122_1
    · exact alpha_part_122_2
    · exact alpha_part_122_3
    · exact alpha_part_122_4
    · exact alpha_part_122_5
    · exact alpha_part_122_6
    · exact alpha_part_122_7
    · exact alpha_part_122_8
    · exact alpha_part_122_9
    · exact alpha_part_122_10
    · exact alpha_part_122_11
    · exact alpha_part_122_12
    · exact alpha_part_122_13
    · exact alpha_part_122_14
    · exact alpha_part_122_15
    · exact alpha_part_122_16
    · exact alpha_part_122_17
    · exact alpha_part_122_18
    · exact alpha_part_122_19
    · exact alpha_part_122_20
    · exact alpha_part_122_21
    · exact alpha_part_122_22
    · exact alpha_part_122_23
    · exact alpha_part_122_24
    · exact alpha_part_122_25
    · exact alpha_part_122_26
    · exact alpha_part_122_27
    · exact alpha_part_122_28
    · exact alpha_part_122_29
    · exact alpha_part_122_30
    · exact alpha_part_122_31
    · exact alpha_part_122_32
    · exact alpha_part_122_33
    · exact alpha_part_122_34
    · exact alpha_part_122_35
    · exact alpha_part_122_36
    · exact alpha_part_122_37
    · exact alpha_part_122_38
    · exact alpha_part_122_39
    · exact alpha_part_122_40
    · exact alpha_part_122_41
    · exact alpha_part_122_42
    · exact alpha_part_122_43
    · exact alpha_part_122_44
    · exact alpha_part_122_45
    · exact alpha_part_122_46
    · exact alpha_part_122_47
    · exact alpha_part_122_48
    · exact alpha_part_122_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
