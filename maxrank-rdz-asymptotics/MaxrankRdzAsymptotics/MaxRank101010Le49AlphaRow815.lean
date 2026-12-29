module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized815 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176624789176271722888251428 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_815 (col : Nat) : specialized815 col = jrNat 815 col := by
  rfl

def alphaSpecial815 (b : Nat) : Nat :=
  sumNat (fun j => (specialized815 (20*b+j) - if 815 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_815 (b : Nat) : alphaPart 815 b = alphaSpecial815 b := by
  unfold alphaPart alphaSpecial815
  simp only [specialized_correct_815]

theorem alpha_part_815_0 : alphaPart 815 0 = 5160541453669529509413712 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_1 : alphaPart 815 1 = 6445191353617385144843789 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_2 : alphaPart 815 2 = 5043845221636095587352067 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_3 : alphaPart 815 3 = 4562879011195644490257284 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_4 : alphaPart 815 4 = 4338499202251345031733058 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_5 : alphaPart 815 5 = 5104243944504003004625386 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_6 : alphaPart 815 6 = 4707297520502862434431996 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_7 : alphaPart 815 7 = 3318073275572763280668026 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_8 : alphaPart 815 8 = 5304361385406897568419563 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_9 : alphaPart 815 9 = 4036021843431935156451961 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_10 : alphaPart 815 10 = 4377570017022149863086460 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_11 : alphaPart 815 11 = 6878019573855514837841299 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_12 : alphaPart 815 12 = 6225946103668791922756075 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_13 : alphaPart 815 13 = 5480803266358048988547957 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_14 : alphaPart 815 14 = 7086369805365252485682244 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_15 : alphaPart 815 15 = 5455458835315009765711667 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_16 : alphaPart 815 16 = 7698490891066481571621012 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_17 : alphaPart 815 17 = 6764470317447205402048045 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_18 : alphaPart 815 18 = 6183058558332585801313926 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_19 : alphaPart 815 19 = 4835116095467639327952713 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_20 : alphaPart 815 20 = 4901452102833381153733886 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_21 : alphaPart 815 21 = 3212138084456879099229765 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_22 : alphaPart 815 22 = 5763835041859269085280249 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_23 : alphaPart 815 23 = 4431921011196947770729838 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_24 : alphaPart 815 24 = 5829117477649844352553817 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_25 : alphaPart 815 25 = 6371188471262066280771937 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_26 : alphaPart 815 26 = 4330626599888744135005386 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_27 : alphaPart 815 27 = 3767119539938089017537528 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_28 : alphaPart 815 28 = 4929462881148203828576072 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_29 : alphaPart 815 29 = 5299607869082682301737103 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_30 : alphaPart 815 30 = 4729746597457133703192606 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_31 : alphaPart 815 31 = 7255272615655087948770325 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_32 : alphaPart 815 32 = 7390562942453614148516005 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_33 : alphaPart 815 33 = 5566901861672071108014286 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_34 : alphaPart 815 34 = 5790230126450910179757178 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_35 : alphaPart 815 35 = 4359192382681173472025164 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_36 : alphaPart 815 36 = 4493758051299008039845097 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_37 : alphaPart 815 37 = 5217427235561174719138726 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_38 : alphaPart 815 38 = 5894258511062708832668073 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_39 : alphaPart 815 39 = 5159877641835132877803297 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_40 : alphaPart 815 40 = 4704571373465543295133363 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_41 : alphaPart 815 41 = 6955004108179177993083723 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_42 : alphaPart 815 42 = 4935275421106154346615073 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_43 : alphaPart 815 43 = 5220320080192260565460736 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_44 : alphaPart 815 44 = 4446677364079241605993693 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_45 : alphaPart 815 45 = 5774197549809598818432927 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_46 : alphaPart 815 46 = 4604789915796498735481684 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_47 : alphaPart 815 47 = 6229196596341807518520475 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_48 : alphaPart 815 48 = 6584627434300917963447464 := by
  rw [alpha_special_eq_815]
  decide +kernel
theorem alpha_part_815_49 : alphaPart 815 49 = 4789504221414168727348660 := by
  rw [alpha_special_eq_815]
  decide +kernel

def alphaValues815 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5160541453669529509413712 else (if b < 2 then 6445191353617385144843789 else 5043845221636095587352067)) else (if b < 4 then 4562879011195644490257284 else (if b < 5 then 4338499202251345031733058 else 5104243944504003004625386))) else (if b < 9 then (if b < 7 then 4707297520502862434431996 else (if b < 8 then 3318073275572763280668026 else 5304361385406897568419563)) else (if b < 10 then 4036021843431935156451961 else (if b < 11 then 4377570017022149863086460 else 6878019573855514837841299)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6225946103668791922756075 else (if b < 14 then 5480803266358048988547957 else 7086369805365252485682244)) else (if b < 16 then 5455458835315009765711667 else (if b < 17 then 7698490891066481571621012 else 6764470317447205402048045))) else (if b < 21 then (if b < 19 then 6183058558332585801313926 else (if b < 20 then 4835116095467639327952713 else 4901452102833381153733886)) else (if b < 23 then (if b < 22 then 3212138084456879099229765 else 5763835041859269085280249) else (if b < 24 then 4431921011196947770729838 else 5829117477649844352553817))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6371188471262066280771937 else (if b < 27 then 4330626599888744135005386 else 3767119539938089017537528)) else (if b < 29 then 4929462881148203828576072 else (if b < 30 then 5299607869082682301737103 else 4729746597457133703192606))) else (if b < 34 then (if b < 32 then 7255272615655087948770325 else (if b < 33 then 7390562942453614148516005 else 5566901861672071108014286)) else (if b < 35 then 5790230126450910179757178 else (if b < 36 then 4359192382681173472025164 else 4493758051299008039845097)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5217427235561174719138726 else (if b < 39 then 5894258511062708832668073 else 5159877641835132877803297)) else (if b < 41 then 4704571373465543295133363 else (if b < 42 then 6955004108179177993083723 else 4935275421106154346615073))) else (if b < 46 then (if b < 44 then 5220320080192260565460736 else (if b < 45 then 4446677364079241605993693 else 5774197549809598818432927)) else (if b < 48 then (if b < 47 then 4604789915796498735481684 else 6229196596341807518520475) else (if b < 49 then 6584627434300917963447464 else 4789504221414168727348660))))))

theorem alpha_row_815 : alphaRow 815 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 815 380000000000000000000000000 alphaValues815
  · intro b
    fin_cases b
    · exact alpha_part_815_0
    · exact alpha_part_815_1
    · exact alpha_part_815_2
    · exact alpha_part_815_3
    · exact alpha_part_815_4
    · exact alpha_part_815_5
    · exact alpha_part_815_6
    · exact alpha_part_815_7
    · exact alpha_part_815_8
    · exact alpha_part_815_9
    · exact alpha_part_815_10
    · exact alpha_part_815_11
    · exact alpha_part_815_12
    · exact alpha_part_815_13
    · exact alpha_part_815_14
    · exact alpha_part_815_15
    · exact alpha_part_815_16
    · exact alpha_part_815_17
    · exact alpha_part_815_18
    · exact alpha_part_815_19
    · exact alpha_part_815_20
    · exact alpha_part_815_21
    · exact alpha_part_815_22
    · exact alpha_part_815_23
    · exact alpha_part_815_24
    · exact alpha_part_815_25
    · exact alpha_part_815_26
    · exact alpha_part_815_27
    · exact alpha_part_815_28
    · exact alpha_part_815_29
    · exact alpha_part_815_30
    · exact alpha_part_815_31
    · exact alpha_part_815_32
    · exact alpha_part_815_33
    · exact alpha_part_815_34
    · exact alpha_part_815_35
    · exact alpha_part_815_36
    · exact alpha_part_815_37
    · exact alpha_part_815_38
    · exact alpha_part_815_39
    · exact alpha_part_815_40
    · exact alpha_part_815_41
    · exact alpha_part_815_42
    · exact alpha_part_815_43
    · exact alpha_part_815_44
    · exact alpha_part_815_45
    · exact alpha_part_815_46
    · exact alpha_part_815_47
    · exact alpha_part_815_48
    · exact alpha_part_815_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
