module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized95 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r499 col / rDen col % 65536) + 1066845473502380593426978 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r509 col / rDen col % 65536) + 1155402952879269085199616 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r519 col / rDen col % 65536) + 1194744712615596488197072 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r529 col / rDen col % 65536) + 1312880136970306869794848 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r539 col / rDen col % 65536) + 1232673813788721280202336 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r549 col / rDen col % 65536) + 1229938759513125230670649 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r559 col / rDen col % 65536) + 1014685193568580922480267 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r569 col / rDen col % 65536) + 1042354253226881723050912 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r579 col / rDen col % 65536) + 1362523044610456368990250 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r589 col / rDen col % 65536) + 1078400307523262018607160 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r599 col / rDen col % 65536) + 1245463675250111100650872 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r609 col / rDen col % 65536) + 1217653207939422083016625 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r619 col / rDen col % 65536) + 1275342283392023200448035 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r629 col / rDen col % 65536) + 1373915985140038036913328 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r639 col / rDen col % 65536) + 1208785784310194298523522 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r649 col / rDen col % 65536) + 1257231964486586051285096 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r659 col / rDen col % 65536) + 1201648587323955094310336 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r669 col / rDen col % 65536) + 1152897634718579684581120 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r679 col / rDen col % 65536) + 1197511009849929863902168 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r689 col / rDen col % 65536) + 1201370227836230169148036 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r699 col / rDen col % 65536) + 1085138936225323732166485 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r709 col / rDen col % 65536) + 1204867857412168805645106 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r719 col / rDen col % 65536) + 1147127511553857214262340 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r729 col / rDen col % 65536) + 1230689402950986054879406 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r739 col / rDen col % 65536) + 1216300170013709879311968 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r749 col / rDen col % 65536) + 1406685619378961401285531 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r759 col / rDen col % 65536) + 1117878227191208598741904 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r769 col / rDen col % 65536) + 1216422059559835986520276 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r779 col / rDen col % 65536) + 1218426399284336165535805 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r789 col / rDen col % 65536) + 1230192372959833736992023 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r799 col / rDen col % 65536) + 1262623377941574532682043 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r809 col / rDen col % 65536) + 1239631149812878173584437 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r819 col / rDen col % 65536) + 1144088229051608984752936 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r829 col / rDen col % 65536) + 1323656150026922127400766 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r839 col / rDen col % 65536) + 1206724120883419867291821 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r849 col / rDen col % 65536) + 1264054571686915542488226 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r859 col / rDen col % 65536) + 1251141086718316868992160 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r869 col / rDen col % 65536) + 1147917154485024237683001 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r879 col / rDen col % 65536) + 1199116273310468641578160 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r889 col / rDen col % 65536) + 1176914521888419057386104 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r899 col / rDen col % 65536) + 1330953224923214361772764 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r909 col / rDen col % 65536) + 1211759301436931644253716 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r919 col / rDen col % 65536) + 1205755947717993612030082 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r929 col / rDen col % 65536) + 1224891620688770944635436 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r939 col / rDen col % 65536) + 1174670134309679188344553 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r949 col / rDen col % 65536) + 1024842509504606762440020 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r959 col / rDen col % 65536) + 1170441806702966596517736 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r969 col / rDen col % 65536) + 1009300592312010523318877 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r979 col / rDen col % 65536) + 1245854712063623462341776 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176197520743500720957433169 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_95 (col : Nat) : specialized95 col = jrNat 95 col := by
  rfl

def alphaSpecial95 (b : Nat) : Nat :=
  sumNat (fun j => (specialized95 (20*b+j) - if 95 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_95 (b : Nat) : alphaPart 95 b = alphaSpecial95 b := by
  unfold alphaPart alphaSpecial95
  simp only [specialized_correct_95]

theorem alpha_part_95_0 : alphaPart 95 0 = 5575570596745293632276154 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_1 : alphaPart 95 1 = 4259581027547180718427882 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_2 : alphaPart 95 2 = 6053004586597729023945482 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_3 : alphaPart 95 3 = 4517969991995087842604415 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_4 : alphaPart 95 4 = 5557831806268892791942154 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_5 : alphaPart 95 5 = 4747533945830700333269147 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_6 : alphaPart 95 6 = 5342243775348534502035796 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_7 : alphaPart 95 7 = 5864727444619000164426367 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_8 : alphaPart 95 8 = 5738191176260469661095872 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_9 : alphaPart 95 9 = 5167538719522391689844588 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_10 : alphaPart 95 10 = 6048563128620959520541681 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_11 : alphaPart 95 11 = 4557130042707143774382595 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_12 : alphaPart 95 12 = 6123165441005437342912429 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_13 : alphaPart 95 13 = 4534835516977192760051435 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_14 : alphaPart 95 14 = 5907287769987335718970312 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_15 : alphaPart 95 15 = 5437700614075675585972454 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_16 : alphaPart 95 16 = 4106931969125078485178367 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_17 : alphaPart 95 17 = 4973990069754263371472785 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_18 : alphaPart 95 18 = 7550619876265823473311912 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_19 : alphaPart 95 19 = 4430007641471381426210939 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_20 : alphaPart 95 20 = 5745394324272091487823062 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_21 : alphaPart 95 21 = 5391830130915692797681160 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_22 : alphaPart 95 22 = 6580349445824996378546716 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_23 : alphaPart 95 23 = 5244392284346665042781370 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_24 : alphaPart 95 24 = 5570407584373427841661080 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_25 : alphaPart 95 25 = 4492018691598168070059000 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_26 : alphaPart 95 26 = 5236504667545644027595042 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_27 : alphaPart 95 27 = 6561505301425733125800023 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_28 : alphaPart 95 28 = 5320781200119549884439056 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_29 : alphaPart 95 29 = 5014404999925234848298845 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_30 : alphaPart 95 30 = 5047826470866262279169674 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_31 : alphaPart 95 31 = 4178620587539295788743709 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_32 : alphaPart 95 32 = 5720784294539558127983232 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_33 : alphaPart 95 33 = 5300812339429819996322916 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_34 : alphaPart 95 34 = 5737822287283118751682520 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_35 : alphaPart 95 35 = 5541837544669716254059238 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_36 : alphaPart 95 36 = 5886718283573600564559866 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_37 : alphaPart 95 37 = 6673845078481013986699157 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_38 : alphaPart 95 38 = 7118740393718937320435048 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_39 : alphaPart 95 39 = 5493490484728216306906675 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_40 : alphaPart 95 40 = 4743067407263756780198899 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_41 : alphaPart 95 41 = 4545829423972356796369108 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_42 : alphaPart 95 42 = 4842196567507213842920875 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_43 : alphaPart 95 43 = 4276644440109156435532782 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_44 : alphaPart 95 44 = 6608725777170699788564135 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_45 : alphaPart 95 45 = 4091663606356968001123347 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_46 : alphaPart 95 46 = 5363270083561267351912708 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_47 : alphaPart 95 47 = 5062255190925097702549153 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_48 : alphaPart 95 48 = 5212221690020403797294548 := by
  rw [alpha_special_eq_95]
  decide +kernel
theorem alpha_part_95_49 : alphaPart 95 49 = 4295624268062319550558291 := by
  rw [alpha_special_eq_95]
  decide +kernel

def alphaValues95 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5575570596745293632276154 else (if b < 2 then 4259581027547180718427882 else 6053004586597729023945482)) else (if b < 4 then 4517969991995087842604415 else (if b < 5 then 5557831806268892791942154 else 4747533945830700333269147))) else (if b < 9 then (if b < 7 then 5342243775348534502035796 else (if b < 8 then 5864727444619000164426367 else 5738191176260469661095872)) else (if b < 10 then 5167538719522391689844588 else (if b < 11 then 6048563128620959520541681 else 4557130042707143774382595)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6123165441005437342912429 else (if b < 14 then 4534835516977192760051435 else 5907287769987335718970312)) else (if b < 16 then 5437700614075675585972454 else (if b < 17 then 4106931969125078485178367 else 4973990069754263371472785))) else (if b < 21 then (if b < 19 then 7550619876265823473311912 else (if b < 20 then 4430007641471381426210939 else 5745394324272091487823062)) else (if b < 23 then (if b < 22 then 5391830130915692797681160 else 6580349445824996378546716) else (if b < 24 then 5244392284346665042781370 else 5570407584373427841661080))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4492018691598168070059000 else (if b < 27 then 5236504667545644027595042 else 6561505301425733125800023)) else (if b < 29 then 5320781200119549884439056 else (if b < 30 then 5014404999925234848298845 else 5047826470866262279169674))) else (if b < 34 then (if b < 32 then 4178620587539295788743709 else (if b < 33 then 5720784294539558127983232 else 5300812339429819996322916)) else (if b < 35 then 5737822287283118751682520 else (if b < 36 then 5541837544669716254059238 else 5886718283573600564559866)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6673845078481013986699157 else (if b < 39 then 7118740393718937320435048 else 5493490484728216306906675)) else (if b < 41 then 4743067407263756780198899 else (if b < 42 then 4545829423972356796369108 else 4842196567507213842920875))) else (if b < 46 then (if b < 44 then 4276644440109156435532782 else (if b < 45 then 6608725777170699788564135 else 4091663606356968001123347)) else (if b < 48 then (if b < 47 then 5363270083561267351912708 else 5062255190925097702549153) else (if b < 49 then 5212221690020403797294548 else 4295624268062319550558291))))))

theorem alpha_row_95 : alphaRow 95 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 95 380000000000000000000000000 alphaValues95
  · intro b
    fin_cases b
    · exact alpha_part_95_0
    · exact alpha_part_95_1
    · exact alpha_part_95_2
    · exact alpha_part_95_3
    · exact alpha_part_95_4
    · exact alpha_part_95_5
    · exact alpha_part_95_6
    · exact alpha_part_95_7
    · exact alpha_part_95_8
    · exact alpha_part_95_9
    · exact alpha_part_95_10
    · exact alpha_part_95_11
    · exact alpha_part_95_12
    · exact alpha_part_95_13
    · exact alpha_part_95_14
    · exact alpha_part_95_15
    · exact alpha_part_95_16
    · exact alpha_part_95_17
    · exact alpha_part_95_18
    · exact alpha_part_95_19
    · exact alpha_part_95_20
    · exact alpha_part_95_21
    · exact alpha_part_95_22
    · exact alpha_part_95_23
    · exact alpha_part_95_24
    · exact alpha_part_95_25
    · exact alpha_part_95_26
    · exact alpha_part_95_27
    · exact alpha_part_95_28
    · exact alpha_part_95_29
    · exact alpha_part_95_30
    · exact alpha_part_95_31
    · exact alpha_part_95_32
    · exact alpha_part_95_33
    · exact alpha_part_95_34
    · exact alpha_part_95_35
    · exact alpha_part_95_36
    · exact alpha_part_95_37
    · exact alpha_part_95_38
    · exact alpha_part_95_39
    · exact alpha_part_95_40
    · exact alpha_part_95_41
    · exact alpha_part_95_42
    · exact alpha_part_95_43
    · exact alpha_part_95_44
    · exact alpha_part_95_45
    · exact alpha_part_95_46
    · exact alpha_part_95_47
    · exact alpha_part_95_48
    · exact alpha_part_95_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
