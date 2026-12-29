module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized294 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1051491981992069303268034 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r984 col / rDen col % 65536))) + (1345747026471934186283984 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r994 col / rDen col % 65536))) + (1225035611230574459815258 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1004 col / rDen col % 65536))) + (1235154218166579578866240 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1014 col / rDen col % 65536))) + (1192436091585017130541433 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1024 col / rDen col % 65536))) + (1198603143983414860438063 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1034 col / rDen col % 65536))) + (1462583747454841057515449 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1044 col / rDen col % 65536))) + (1438203636002633776683640 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1054 col / rDen col % 65536))) + (1396043122775023744813297 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1064 col / rDen col % 65536))) + (1160339175433373707734724 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1074 col / rDen col % 65536))) + (987877379021325735256816 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1084 col / rDen col % 65536))) + (1208177293201076657803418 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1094 col / rDen col % 65536))) + (1174266719811525664327084 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1104 col / rDen col % 65536))) + (1121559425446630338262440 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1114 col / rDen col % 65536))) + (1182365241535429073014351 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1124 col / rDen col % 65536))) + (1333104114768011884656234 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1134 col / rDen col % 65536))) + (1214333735054911363491136 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1144 col / rDen col % 65536))) + (1185904406874319860218052 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1154 col / rDen col % 65536))) + (1212860770146001370373996 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1164 col / rDen col % 65536))) + (1059606943440423307184146 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1174 col / rDen col % 65536))) + (1128799840634469452279893 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1184 col / rDen col % 65536))) + (1210462502623552890532411 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1194 col / rDen col % 65536))) + (1141487581987930017311888 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1204 col / rDen col % 65536))) + (1181543675322157725699595 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1214 col / rDen col % 65536))) + (1213307543833404386240724 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1224 col / rDen col % 65536))) + (995582463006562532153101 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1234 col / rDen col % 65536))) + (1384474299508424544057217 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1244 col / rDen col % 65536))) + (1341265318489855649492356 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1254 col / rDen col % 65536))) + (1037177715744793444341019 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1264 col / rDen col % 65536))) + (1224217827981576646175638 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1274 col / rDen col % 65536))) + (1072030123788045006922266 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1284 col / rDen col % 65536))) + (1193060437055414919745789 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1294 col / rDen col % 65536))) + (1276709277321793580578960 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1304 col / rDen col % 65536))) + (1250056249120547966776471 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1314 col / rDen col % 65536))) + (1214056557826686500809141 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1324 col / rDen col % 65536))) + (991032043986921228923851 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1334 col / rDen col % 65536))) + (1277234182683357824164576 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1344 col / rDen col % 65536))) + (1233608885439274916610944 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1354 col / rDen col % 65536))) + (1180199069593453113130000 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1364 col / rDen col % 65536))) + (1246936422187183085085604 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1374 col / rDen col % 65536))) + (1459729071371954592063036 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1384 col / rDen col % 65536))) + (1209034670070632286155053 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1394 col / rDen col % 65536))) + (1209793247134509511072306 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1404 col / rDen col % 65536))) + (1266355971652956622032760 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1414 col / rDen col % 65536))) + (1237043343707282117736025 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1424 col / rDen col % 65536))) + (1059927816499666459482050 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1434 col / rDen col % 65536))) + (1214526760823012231175982 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1444 col / rDen col % 65536))) + (1442751396183340149293829 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1454 col / rDen col % 65536))) + (1170798911552357633328192 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177520923196954053493410599 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_294 (col : Nat) : specialized294 col = jrNat 294 col := by
  rfl

def alphaSpecial294 (b : Nat) : Nat :=
  sumNat (fun j => (specialized294 (20*b+j) - if 294 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_294 (b : Nat) : alphaPart 294 b = alphaSpecial294 b := by
  unfold alphaPart alphaSpecial294
  simp only [specialized_correct_294]

theorem alpha_part_294_0 : alphaPart 294 0 = 5259510797527350205870452 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_1 : alphaPart 294 1 = 5082927460136904317686491 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_2 : alphaPart 294 2 = 4631942771312350723770663 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_3 : alphaPart 294 3 = 4236574452706836471054079 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_4 : alphaPart 294 4 = 6145245345734550765693422 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_5 : alphaPart 294 5 = 7242879888336437352171658 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_6 : alphaPart 294 6 = 5751670144687031157608521 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_7 : alphaPart 294 7 = 5488601029108077476964061 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_8 : alphaPart 294 8 = 5340406124656606781096474 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_9 : alphaPart 294 9 = 6077360341861504583808233 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_10 : alphaPart 294 10 = 5403733305867402397091350 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_11 : alphaPart 294 11 = 4131692363642001452529508 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_12 : alphaPart 294 12 = 5123531018777753501327181 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_13 : alphaPart 294 13 = 5152443279388080903335637 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_14 : alphaPart 294 14 = 5105176859820588838609339 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_15 : alphaPart 294 15 = 6824301087559596415268972 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_16 : alphaPart 294 16 = 6470339993778936314521680 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_17 : alphaPart 294 17 = 6442210346314782302266721 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_18 : alphaPart 294 18 = 5535578136641214564860699 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_19 : alphaPart 294 19 = 6358740094081936905102812 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_20 : alphaPart 294 20 = 5703423376068169371758315 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_21 : alphaPart 294 21 = 5400664792201182406207512 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_22 : alphaPart 294 22 = 6785428986627302993503368 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_23 : alphaPart 294 23 = 4841369066408137618578938 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_24 : alphaPart 294 24 = 4907166385340433885684197 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_25 : alphaPart 294 25 = 5980327721965427377910992 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_26 : alphaPart 294 26 = 4786960666305011824409174 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_27 : alphaPart 294 27 = 5059177993119102954717420 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_28 : alphaPart 294 28 = 5401290601577279900852543 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_29 : alphaPart 294 29 = 8415229623250904889340344 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_30 : alphaPart 294 30 = 7003804894309944144717555 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_31 : alphaPart 294 31 = 6155605006220390010757839 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_32 : alphaPart 294 32 = 6067901546973677931982480 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_33 : alphaPart 294 33 = 7174586199737697376329451 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_34 : alphaPart 294 34 = 5891955033667223728577455 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_35 : alphaPart 294 35 = 5419567824623208790661075 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_36 : alphaPart 294 36 = 8058833583068553651321601 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_37 : alphaPart 294 37 = 6631536076192798622332511 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_38 : alphaPart 294 38 = 5169249510959562866734892 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_39 : alphaPart 294 39 = 5705039073724483844600592 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_40 : alphaPart 294 40 = 5713788602282120379207362 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_41 : alphaPart 294 41 = 5017860929837082404019367 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_42 : alphaPart 294 42 = 6586093828737114562410622 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_43 : alphaPart 294 43 = 5549468533621590533548107 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_44 : alphaPart 294 44 = 5945424950143601836060047 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_45 : alphaPart 294 45 = 6119959978751424049688072 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_46 : alphaPart 294 46 = 4069676601698679527030454 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_47 : alphaPart 294 47 = 6852517967848971204992667 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_48 : alphaPart 294 48 = 6044040449057245637917948 := by
  rw [alpha_special_eq_294]
  decide +kernel
theorem alpha_part_294_49 : alphaPart 294 49 = 5269960813043696891672801 := by
  rw [alpha_special_eq_294]
  decide +kernel

def alphaValues294 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5259510797527350205870452 else (if b < 2 then 5082927460136904317686491 else 4631942771312350723770663)) else (if b < 4 then 4236574452706836471054079 else (if b < 5 then 6145245345734550765693422 else 7242879888336437352171658))) else (if b < 9 then (if b < 7 then 5751670144687031157608521 else (if b < 8 then 5488601029108077476964061 else 5340406124656606781096474)) else (if b < 10 then 6077360341861504583808233 else (if b < 11 then 5403733305867402397091350 else 4131692363642001452529508)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5123531018777753501327181 else (if b < 14 then 5152443279388080903335637 else 5105176859820588838609339)) else (if b < 16 then 6824301087559596415268972 else (if b < 17 then 6470339993778936314521680 else 6442210346314782302266721))) else (if b < 21 then (if b < 19 then 5535578136641214564860699 else (if b < 20 then 6358740094081936905102812 else 5703423376068169371758315)) else (if b < 23 then (if b < 22 then 5400664792201182406207512 else 6785428986627302993503368) else (if b < 24 then 4841369066408137618578938 else 4907166385340433885684197))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5980327721965427377910992 else (if b < 27 then 4786960666305011824409174 else 5059177993119102954717420)) else (if b < 29 then 5401290601577279900852543 else (if b < 30 then 8415229623250904889340344 else 7003804894309944144717555))) else (if b < 34 then (if b < 32 then 6155605006220390010757839 else (if b < 33 then 6067901546973677931982480 else 7174586199737697376329451)) else (if b < 35 then 5891955033667223728577455 else (if b < 36 then 5419567824623208790661075 else 8058833583068553651321601)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6631536076192798622332511 else (if b < 39 then 5169249510959562866734892 else 5705039073724483844600592)) else (if b < 41 then 5713788602282120379207362 else (if b < 42 then 5017860929837082404019367 else 6586093828737114562410622))) else (if b < 46 then (if b < 44 then 5549468533621590533548107 else (if b < 45 then 5945424950143601836060047 else 6119959978751424049688072)) else (if b < 48 then (if b < 47 then 4069676601698679527030454 else 6852517967848971204992667) else (if b < 49 then 6044040449057245637917948 else 5269960813043696891672801))))))

theorem alpha_row_294 : alphaRow 294 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 294 380000000000000000000000000 alphaValues294
  · intro b
    fin_cases b
    · exact alpha_part_294_0
    · exact alpha_part_294_1
    · exact alpha_part_294_2
    · exact alpha_part_294_3
    · exact alpha_part_294_4
    · exact alpha_part_294_5
    · exact alpha_part_294_6
    · exact alpha_part_294_7
    · exact alpha_part_294_8
    · exact alpha_part_294_9
    · exact alpha_part_294_10
    · exact alpha_part_294_11
    · exact alpha_part_294_12
    · exact alpha_part_294_13
    · exact alpha_part_294_14
    · exact alpha_part_294_15
    · exact alpha_part_294_16
    · exact alpha_part_294_17
    · exact alpha_part_294_18
    · exact alpha_part_294_19
    · exact alpha_part_294_20
    · exact alpha_part_294_21
    · exact alpha_part_294_22
    · exact alpha_part_294_23
    · exact alpha_part_294_24
    · exact alpha_part_294_25
    · exact alpha_part_294_26
    · exact alpha_part_294_27
    · exact alpha_part_294_28
    · exact alpha_part_294_29
    · exact alpha_part_294_30
    · exact alpha_part_294_31
    · exact alpha_part_294_32
    · exact alpha_part_294_33
    · exact alpha_part_294_34
    · exact alpha_part_294_35
    · exact alpha_part_294_36
    · exact alpha_part_294_37
    · exact alpha_part_294_38
    · exact alpha_part_294_39
    · exact alpha_part_294_40
    · exact alpha_part_294_41
    · exact alpha_part_294_42
    · exact alpha_part_294_43
    · exact alpha_part_294_44
    · exact alpha_part_294_45
    · exact alpha_part_294_46
    · exact alpha_part_294_47
    · exact alpha_part_294_48
    · exact alpha_part_294_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
