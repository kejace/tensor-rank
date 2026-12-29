module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized550 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1231273212570628142573272 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r980 col / rDen col % 65536))) + (1147281519188393142183292 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r990 col / rDen col % 65536))) + (1195309154374412762038171 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1000 col / rDen col % 65536))) + (1251673268872075887520594 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1010 col / rDen col % 65536))) + (1202012513726515218685916 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1020 col / rDen col % 65536))) + (1191904928889169091903301 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1030 col / rDen col % 65536))) + (1168110873473065262110353 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1040 col / rDen col % 65536))) + (1178742132755341167675338 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1050 col / rDen col % 65536))) + (1156289437990523526380381 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1060 col / rDen col % 65536))) + (1210093443765515655225600 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1070 col / rDen col % 65536))) + (1316310864127065014683976 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1080 col / rDen col % 65536))) + (1174719941869472061243016 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1090 col / rDen col % 65536))) + (1213803104688171827804886 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1100 col / rDen col % 65536))) + (1187213961556990600001549 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1110 col / rDen col % 65536))) + (1269442952162796819115120 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1120 col / rDen col % 65536))) + (1219601564354629762741880 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1130 col / rDen col % 65536))) + (1220059439108427015033502 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1140 col / rDen col % 65536))) + (1205614120849112789026692 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1150 col / rDen col % 65536))) + (1268194904118645862916176 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1160 col / rDen col % 65536))) + (1234629286784505818810080 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1170 col / rDen col % 65536))) + (1174961998609646846816201 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1180 col / rDen col % 65536))) + (1260273457027710320472758 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1190 col / rDen col % 65536))) + (1116905881192594445510109 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1200 col / rDen col % 65536))) + (1169102794801259744311712 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1210 col / rDen col % 65536))) + (1200961068443608143448567 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1220 col / rDen col % 65536))) + (1228427731729564031976484 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1230 col / rDen col % 65536))) + (1257680370442110658775256 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1240 col / rDen col % 65536))) + (1170261766106016814229458 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1250 col / rDen col % 65536))) + (1345876257443476042699861 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1260 col / rDen col % 65536))) + (1200125658534154271274338 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1270 col / rDen col % 65536))) + (1193969534748967082511770 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1280 col / rDen col % 65536))) + (1204901649370284282995048 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1290 col / rDen col % 65536))) + (1343345572221644941172290 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1300 col / rDen col % 65536))) + (1250788144691525917360874 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1310 col / rDen col % 65536))) + (1287672821543978344862756 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1320 col / rDen col % 65536))) + (1285107189691148395529376 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1330 col / rDen col % 65536))) + (1189654904465448519686144 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1340 col / rDen col % 65536))) + (1045919294373231867170277 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1350 col / rDen col % 65536))) + (1475206717123345599322399 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1360 col / rDen col % 65536))) + (1020650871194405561475520 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1370 col / rDen col % 65536))) + (1172299655010158293837068 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1380 col / rDen col % 65536))) + (1220074294003379060121984 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1390 col / rDen col % 65536))) + (1249173145733818653478898 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1400 col / rDen col % 65536))) + (1215768062250540572207836 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1410 col / rDen col % 65536))) + (1209152388330382345125103 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1420 col / rDen col % 65536))) + (1055787992848680149392885 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1430 col / rDen col % 65536))) + (1154934666336388994845555 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1440 col / rDen col % 65536))) + (1232808555613774322956077 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1450 col / rDen col % 65536))) + (1184849379304044275109698 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177150116447866890418730908 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_550 (col : Nat) : specialized550 col = jrNat 550 col := by
  rfl

def alphaSpecial550 (b : Nat) : Nat :=
  sumNat (fun j => (specialized550 (20*b+j) - if 550 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_550 (b : Nat) : alphaPart 550 b = alphaSpecial550 b := by
  unfold alphaPart alphaSpecial550
  simp only [specialized_correct_550]

theorem alpha_part_550_0 : alphaPart 550 0 = 4056522421145259208498673 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_1 : alphaPart 550 1 = 3510795629821374510407442 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_2 : alphaPart 550 2 = 4241268534018974518716378 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_3 : alphaPart 550 3 = 4333129436984029581183261 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_4 : alphaPart 550 4 = 3711380523838474839468130 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_5 : alphaPart 550 5 = 5070611204489957569286012 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_6 : alphaPart 550 6 = 3861681951672503541805953 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_7 : alphaPart 550 7 = 4708798186972523592421050 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_8 : alphaPart 550 8 = 5787749427636667608058763 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_9 : alphaPart 550 9 = 4182960769132397613590789 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_10 : alphaPart 550 10 = 5053016012571362477421192 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_11 : alphaPart 550 11 = 5795059774613867229717739 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_12 : alphaPart 550 12 = 3620900008771721491251575 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_13 : alphaPart 550 13 = 4115612441493606970594010 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_14 : alphaPart 550 14 = 4047678042429542877281469 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_15 : alphaPart 550 15 = 3559048213179522594415688 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_16 : alphaPart 550 16 = 3517213774821037955798001 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_17 : alphaPart 550 17 = 5453740953759377129134972 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_18 : alphaPart 550 18 = 3701661506824373612353708 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_19 : alphaPart 550 19 = 3694199121073865359707835 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_20 : alphaPart 550 20 = 4183321048758556623261253 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_21 : alphaPart 550 21 = 4257531451485907153867256 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_22 : alphaPart 550 22 = 4983375911151668867590072 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_23 : alphaPart 550 23 = 4167134717268145908794783 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_24 : alphaPart 550 24 = 4198405798945698861519552 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_25 : alphaPart 550 25 = 3798110652641113123170783 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_26 : alphaPart 550 26 = 3336823431409093002352716 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_27 : alphaPart 550 27 = 4165377245591756970561598 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_28 : alphaPart 550 28 = 3663162797180373694410898 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_29 : alphaPart 550 29 = 4953895688895768973867021 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_30 : alphaPart 550 30 = 2922944277066301788412069 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_31 : alphaPart 550 31 = 4673566130815631198939393 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_32 : alphaPart 550 32 = 2919129933735848005431014 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_33 : alphaPart 550 33 = 4057296628971380312085126 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_34 : alphaPart 550 34 = 3622894189953045442883494 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_35 : alphaPart 550 35 = 4152622977063754331923498 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_36 : alphaPart 550 36 = 3804519009618559716519044 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_37 : alphaPart 550 37 = 5363030331769497440399884 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_38 : alphaPart 550 38 = 5581165943226391805806836 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_39 : alphaPart 550 39 = 4033015216020322839965393 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_40 : alphaPart 550 40 = 3392716902759357680028983 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_41 : alphaPart 550 41 = 3783279781428209344889110 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_42 : alphaPart 550 42 = 3247114956664104250560396 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_43 : alphaPart 550 43 = 4024028839926481346376866 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_44 : alphaPart 550 44 = 4037536902204699996355392 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_45 : alphaPart 550 45 = 4604833067003617359521042 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_46 : alphaPart 550 46 = 4266152524693180536109202 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_47 : alphaPart 550 47 = 5139949890207798963081842 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_48 : alphaPart 550 48 = 4187651840667754076164463 := by
  rw [alpha_special_eq_550]
  decide +kernel
theorem alpha_part_550_49 : alphaPart 550 49 = 2950966655201735277401108 := by
  rw [alpha_special_eq_550]
  decide +kernel

def alphaValues550 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4056522421145259208498673 else (if b < 2 then 3510795629821374510407442 else 4241268534018974518716378)) else (if b < 4 then 4333129436984029581183261 else (if b < 5 then 3711380523838474839468130 else 5070611204489957569286012))) else (if b < 9 then (if b < 7 then 3861681951672503541805953 else (if b < 8 then 4708798186972523592421050 else 5787749427636667608058763)) else (if b < 10 then 4182960769132397613590789 else (if b < 11 then 5053016012571362477421192 else 5795059774613867229717739)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3620900008771721491251575 else (if b < 14 then 4115612441493606970594010 else 4047678042429542877281469)) else (if b < 16 then 3559048213179522594415688 else (if b < 17 then 3517213774821037955798001 else 5453740953759377129134972))) else (if b < 21 then (if b < 19 then 3701661506824373612353708 else (if b < 20 then 3694199121073865359707835 else 4183321048758556623261253)) else (if b < 23 then (if b < 22 then 4257531451485907153867256 else 4983375911151668867590072) else (if b < 24 then 4167134717268145908794783 else 4198405798945698861519552))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3798110652641113123170783 else (if b < 27 then 3336823431409093002352716 else 4165377245591756970561598)) else (if b < 29 then 3663162797180373694410898 else (if b < 30 then 4953895688895768973867021 else 2922944277066301788412069))) else (if b < 34 then (if b < 32 then 4673566130815631198939393 else (if b < 33 then 2919129933735848005431014 else 4057296628971380312085126)) else (if b < 35 then 3622894189953045442883494 else (if b < 36 then 4152622977063754331923498 else 3804519009618559716519044)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5363030331769497440399884 else (if b < 39 then 5581165943226391805806836 else 4033015216020322839965393)) else (if b < 41 then 3392716902759357680028983 else (if b < 42 then 3783279781428209344889110 else 3247114956664104250560396))) else (if b < 46 then (if b < 44 then 4024028839926481346376866 else (if b < 45 then 4037536902204699996355392 else 4604833067003617359521042)) else (if b < 48 then (if b < 47 then 4266152524693180536109202 else 5139949890207798963081842) else (if b < 49 then 4187651840667754076164463 else 2950966655201735277401108))))))

theorem alpha_row_550 : alphaRow 550 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 550 380000000000000000000000000 alphaValues550
  · intro b
    fin_cases b
    · exact alpha_part_550_0
    · exact alpha_part_550_1
    · exact alpha_part_550_2
    · exact alpha_part_550_3
    · exact alpha_part_550_4
    · exact alpha_part_550_5
    · exact alpha_part_550_6
    · exact alpha_part_550_7
    · exact alpha_part_550_8
    · exact alpha_part_550_9
    · exact alpha_part_550_10
    · exact alpha_part_550_11
    · exact alpha_part_550_12
    · exact alpha_part_550_13
    · exact alpha_part_550_14
    · exact alpha_part_550_15
    · exact alpha_part_550_16
    · exact alpha_part_550_17
    · exact alpha_part_550_18
    · exact alpha_part_550_19
    · exact alpha_part_550_20
    · exact alpha_part_550_21
    · exact alpha_part_550_22
    · exact alpha_part_550_23
    · exact alpha_part_550_24
    · exact alpha_part_550_25
    · exact alpha_part_550_26
    · exact alpha_part_550_27
    · exact alpha_part_550_28
    · exact alpha_part_550_29
    · exact alpha_part_550_30
    · exact alpha_part_550_31
    · exact alpha_part_550_32
    · exact alpha_part_550_33
    · exact alpha_part_550_34
    · exact alpha_part_550_35
    · exact alpha_part_550_36
    · exact alpha_part_550_37
    · exact alpha_part_550_38
    · exact alpha_part_550_39
    · exact alpha_part_550_40
    · exact alpha_part_550_41
    · exact alpha_part_550_42
    · exact alpha_part_550_43
    · exact alpha_part_550_44
    · exact alpha_part_550_45
    · exact alpha_part_550_46
    · exact alpha_part_550_47
    · exact alpha_part_550_48
    · exact alpha_part_550_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
