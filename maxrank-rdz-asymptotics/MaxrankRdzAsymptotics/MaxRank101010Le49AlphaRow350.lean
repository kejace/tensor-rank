module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized350 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1231273212570628142573272 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r980 col / rDen col % 65536))) + (1147281519188393142183292 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r990 col / rDen col % 65536))) + (1195309154374412762038171 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1000 col / rDen col % 65536))) + (1251673268872075887520594 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1010 col / rDen col % 65536))) + (1202012513726515218685916 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1020 col / rDen col % 65536))) + (1191904928889169091903301 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1030 col / rDen col % 65536))) + (1168110873473065262110353 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1040 col / rDen col % 65536))) + (1178742132755341167675338 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1050 col / rDen col % 65536))) + (1156289437990523526380381 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1060 col / rDen col % 65536))) + (1210093443765515655225600 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1070 col / rDen col % 65536))) + (1316310864127065014683976 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1080 col / rDen col % 65536))) + (1174719941869472061243016 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1090 col / rDen col % 65536))) + (1213803104688171827804886 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1100 col / rDen col % 65536))) + (1187213961556990600001549 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1110 col / rDen col % 65536))) + (1269442952162796819115120 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1120 col / rDen col % 65536))) + (1219601564354629762741880 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1130 col / rDen col % 65536))) + (1220059439108427015033502 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1140 col / rDen col % 65536))) + (1205614120849112789026692 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1150 col / rDen col % 65536))) + (1268194904118645862916176 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1160 col / rDen col % 65536))) + (1234629286784505818810080 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1170 col / rDen col % 65536))) + (1174961998609646846816201 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1180 col / rDen col % 65536))) + (1260273457027710320472758 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1190 col / rDen col % 65536))) + (1116905881192594445510109 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1200 col / rDen col % 65536))) + (1169102794801259744311712 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1210 col / rDen col % 65536))) + (1200961068443608143448567 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1220 col / rDen col % 65536))) + (1228427731729564031976484 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1230 col / rDen col % 65536))) + (1257680370442110658775256 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1240 col / rDen col % 65536))) + (1170261766106016814229458 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1250 col / rDen col % 65536))) + (1345876257443476042699861 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1260 col / rDen col % 65536))) + (1200125658534154271274338 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1270 col / rDen col % 65536))) + (1193969534748967082511770 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1280 col / rDen col % 65536))) + (1204901649370284282995048 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1290 col / rDen col % 65536))) + (1343345572221644941172290 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1300 col / rDen col % 65536))) + (1250788144691525917360874 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1310 col / rDen col % 65536))) + (1287672821543978344862756 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1320 col / rDen col % 65536))) + (1285107189691148395529376 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1330 col / rDen col % 65536))) + (1189654904465448519686144 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1340 col / rDen col % 65536))) + (1045919294373231867170277 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1350 col / rDen col % 65536))) + (1475206717123345599322399 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1360 col / rDen col % 65536))) + (1020650871194405561475520 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1370 col / rDen col % 65536))) + (1172299655010158293837068 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1380 col / rDen col % 65536))) + (1220074294003379060121984 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1390 col / rDen col % 65536))) + (1249173145733818653478898 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1400 col / rDen col % 65536))) + (1215768062250540572207836 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1410 col / rDen col % 65536))) + (1209152388330382345125103 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1420 col / rDen col % 65536))) + (1055787992848680149392885 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1430 col / rDen col % 65536))) + (1154934666336388994845555 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1440 col / rDen col % 65536))) + (1232808555613774322956077 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1450 col / rDen col % 65536))) + (1184849379304044275109698 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177642589420590423291630232 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_350 (col : Nat) : specialized350 col = jrNat 350 col := by
  rfl

def alphaSpecial350 (b : Nat) : Nat :=
  sumNat (fun j => (specialized350 (20*b+j) - if 350 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_350 (b : Nat) : alphaPart 350 b = alphaSpecial350 b := by
  unfold alphaPart alphaSpecial350
  simp only [specialized_correct_350]

theorem alpha_part_350_0 : alphaPart 350 0 = 5259183875376506382056949 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_1 : alphaPart 350 1 = 4318471734614340357018815 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_2 : alphaPart 350 2 = 6182233466526279744715439 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_3 : alphaPart 350 3 = 4363955800058717670566235 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_4 : alphaPart 350 4 = 5308328696663026717185445 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_5 : alphaPart 350 5 = 5082210971785827055571788 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_6 : alphaPart 350 6 = 4711134644866101355170103 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_7 : alphaPart 350 7 = 4796171101348522138281148 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_8 : alphaPart 350 8 = 4020871617026489994995511 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_9 : alphaPart 350 9 = 4295992668616502817777177 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_10 : alphaPart 350 10 = 4384992223036130942998374 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_11 : alphaPart 350 11 = 5988545670780138080422178 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_12 : alphaPart 350 12 = 4343806486683265461663631 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_13 : alphaPart 350 13 = 4611790211418456379279595 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_14 : alphaPart 350 14 = 6980440331608980027232677 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_15 : alphaPart 350 15 = 4963351985033440184717595 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_16 : alphaPart 350 16 = 5027728865423830791412959 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_17 : alphaPart 350 17 = 4358988802654275415672530 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_18 : alphaPart 350 18 = 4823349771900239879203782 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_19 : alphaPart 350 19 = 3188569992890130379759434 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_20 : alphaPart 350 20 = 7698283468312206289099055 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_21 : alphaPart 350 21 = 4676834790679208882297715 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_22 : alphaPart 350 22 = 4724104127209208569790716 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_23 : alphaPart 350 23 = 2995886715404618385112547 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_24 : alphaPart 350 24 = 5562296979828210200107569 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_25 : alphaPart 350 25 = 4482992439592807633641387 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_26 : alphaPart 350 26 = 4034880106037289432697763 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_27 : alphaPart 350 27 = 5125952189547547707255799 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_28 : alphaPart 350 28 = 3758315723139054169417584 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_29 : alphaPart 350 29 = 5695279238811617110512699 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_30 : alphaPart 350 30 = 4007199730414522283058807 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_31 : alphaPart 350 31 = 4933479685438377412011034 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_32 : alphaPart 350 32 = 4887209495299671985674847 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_33 : alphaPart 350 33 = 5123023270854241322910361 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_34 : alphaPart 350 34 = 3879360828603402577820195 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_35 : alphaPart 350 35 = 4905082272465543173129676 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_36 : alphaPart 350 36 = 5765607443022450774668666 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_37 : alphaPart 350 37 = 3612745357506668521616237 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_38 : alphaPart 350 38 = 4053321491288715923657297 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_39 : alphaPart 350 39 = 4988619960529306970124092 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_40 : alphaPart 350 40 = 4302580914340135148331133 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_41 : alphaPart 350 41 = 4370324259626828913598483 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_42 : alphaPart 350 42 = 4637425691036779484395956 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_43 : alphaPart 350 43 = 5244406854609639217891935 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_44 : alphaPart 350 44 = 5488946976886944326342797 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_45 : alphaPart 350 45 = 4265722165018630209897425 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_46 : alphaPart 350 46 = 4587446925887451784924620 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_47 : alphaPart 350 47 = 4277500743139112794797745 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_48 : alphaPart 350 48 = 3991709148814472809268583 := by
  rw [alpha_special_eq_350]
  decide +kernel
theorem alpha_part_350_49 : alphaPart 350 49 = 3917820709706006298541962 := by
  rw [alpha_special_eq_350]
  decide +kernel

def alphaValues350 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5259183875376506382056949 else (if b < 2 then 4318471734614340357018815 else 6182233466526279744715439)) else (if b < 4 then 4363955800058717670566235 else (if b < 5 then 5308328696663026717185445 else 5082210971785827055571788))) else (if b < 9 then (if b < 7 then 4711134644866101355170103 else (if b < 8 then 4796171101348522138281148 else 4020871617026489994995511)) else (if b < 10 then 4295992668616502817777177 else (if b < 11 then 4384992223036130942998374 else 5988545670780138080422178)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4343806486683265461663631 else (if b < 14 then 4611790211418456379279595 else 6980440331608980027232677)) else (if b < 16 then 4963351985033440184717595 else (if b < 17 then 5027728865423830791412959 else 4358988802654275415672530))) else (if b < 21 then (if b < 19 then 4823349771900239879203782 else (if b < 20 then 3188569992890130379759434 else 7698283468312206289099055)) else (if b < 23 then (if b < 22 then 4676834790679208882297715 else 4724104127209208569790716) else (if b < 24 then 2995886715404618385112547 else 5562296979828210200107569))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4482992439592807633641387 else (if b < 27 then 4034880106037289432697763 else 5125952189547547707255799)) else (if b < 29 then 3758315723139054169417584 else (if b < 30 then 5695279238811617110512699 else 4007199730414522283058807))) else (if b < 34 then (if b < 32 then 4933479685438377412011034 else (if b < 33 then 4887209495299671985674847 else 5123023270854241322910361)) else (if b < 35 then 3879360828603402577820195 else (if b < 36 then 4905082272465543173129676 else 5765607443022450774668666)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3612745357506668521616237 else (if b < 39 then 4053321491288715923657297 else 4988619960529306970124092)) else (if b < 41 then 4302580914340135148331133 else (if b < 42 then 4370324259626828913598483 else 4637425691036779484395956))) else (if b < 46 then (if b < 44 then 5244406854609639217891935 else (if b < 45 then 5488946976886944326342797 else 4265722165018630209897425)) else (if b < 48 then (if b < 47 then 4587446925887451784924620 else 4277500743139112794797745) else (if b < 49 then 3991709148814472809268583 else 3917820709706006298541962))))))

theorem alpha_row_350 : alphaRow 350 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 350 380000000000000000000000000 alphaValues350
  · intro b
    fin_cases b
    · exact alpha_part_350_0
    · exact alpha_part_350_1
    · exact alpha_part_350_2
    · exact alpha_part_350_3
    · exact alpha_part_350_4
    · exact alpha_part_350_5
    · exact alpha_part_350_6
    · exact alpha_part_350_7
    · exact alpha_part_350_8
    · exact alpha_part_350_9
    · exact alpha_part_350_10
    · exact alpha_part_350_11
    · exact alpha_part_350_12
    · exact alpha_part_350_13
    · exact alpha_part_350_14
    · exact alpha_part_350_15
    · exact alpha_part_350_16
    · exact alpha_part_350_17
    · exact alpha_part_350_18
    · exact alpha_part_350_19
    · exact alpha_part_350_20
    · exact alpha_part_350_21
    · exact alpha_part_350_22
    · exact alpha_part_350_23
    · exact alpha_part_350_24
    · exact alpha_part_350_25
    · exact alpha_part_350_26
    · exact alpha_part_350_27
    · exact alpha_part_350_28
    · exact alpha_part_350_29
    · exact alpha_part_350_30
    · exact alpha_part_350_31
    · exact alpha_part_350_32
    · exact alpha_part_350_33
    · exact alpha_part_350_34
    · exact alpha_part_350_35
    · exact alpha_part_350_36
    · exact alpha_part_350_37
    · exact alpha_part_350_38
    · exact alpha_part_350_39
    · exact alpha_part_350_40
    · exact alpha_part_350_41
    · exact alpha_part_350_42
    · exact alpha_part_350_43
    · exact alpha_part_350_44
    · exact alpha_part_350_45
    · exact alpha_part_350_46
    · exact alpha_part_350_47
    · exact alpha_part_350_48
    · exact alpha_part_350_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
