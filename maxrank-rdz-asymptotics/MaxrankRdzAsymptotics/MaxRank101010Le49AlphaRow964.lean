module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized964 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r9 col / rDen col % 65536) + 1206996541785930195428272 * (r496 col / rDen col % 65536) + 1211716976247427308506656 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r19 col / rDen col % 65536) + 1541876697440858828053504 * (r506 col / rDen col % 65536) + 1188526669536698956271872 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r29 col / rDen col % 65536) + 1195107804843962711579593 * (r516 col / rDen col % 65536) + 1189514736569777416349345 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r39 col / rDen col % 65536) + 1240318337402720816540980 * (r526 col / rDen col % 65536) + 1278827635581586463397339 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r49 col / rDen col % 65536) + 1248331740689244572167563 * (r536 col / rDen col % 65536) + 1142022811300306262049729 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r59 col / rDen col % 65536) + 1195891967785201174180813 * (r546 col / rDen col % 65536) + 1177884096896866288569904 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r69 col / rDen col % 65536) + 1363532304134075713570706 * (r556 col / rDen col % 65536) + 1301045520724209142056206 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r79 col / rDen col % 65536) + 1382155472864155754223328 * (r566 col / rDen col % 65536) + 1170298670079652521058696 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r89 col / rDen col % 65536) + 1249434099366078359618800 * (r576 col / rDen col % 65536) + 1256060222223257324853856 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r99 col / rDen col % 65536) + 1178916476901833539789312 * (r586 col / rDen col % 65536) + 1192802396219704612720768 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r109 col / rDen col % 65536) + 776682147872973278319736 * (r596 col / rDen col % 65536) + 930807659510371210886374 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r119 col / rDen col % 65536) + 1207347250867198257967586 * (r606 col / rDen col % 65536) + 1226473576983675872556706 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r129 col / rDen col % 65536) + 1218247358414720468335768 * (r616 col / rDen col % 65536) + 1217694315731116974195274 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r139 col / rDen col % 65536) + 1233109624851626572277600 * (r626 col / rDen col % 65536) + 1145967636571689706327328 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r149 col / rDen col % 65536) + 1182518959741857208531651 * (r636 col / rDen col % 65536) + 1189456480880236866296892 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r159 col / rDen col % 65536) + 1236406100825211359714682 * (r646 col / rDen col % 65536) + 1168948062031425271995928 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r169 col / rDen col % 65536) + 1129174922872174447662016 * (r656 col / rDen col % 65536) + 1040226805175918985185080 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r179 col / rDen col % 65536) + 1242076407098328932520624 * (r666 col / rDen col % 65536) + 1260096899833438649187184 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r189 col / rDen col % 65536) + 1159743188625164731589931 * (r676 col / rDen col % 65536) + 1264283348018998153977448 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r199 col / rDen col % 65536) + 1046687345307664428332449 * (r686 col / rDen col % 65536) + 934958371316223926498990 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r209 col / rDen col % 65536) + 1200295486650220064240893 * (r696 col / rDen col % 65536) + 1208893958588177346022825 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r219 col / rDen col % 65536) + 1228888613680673118884431 * (r706 col / rDen col % 65536) + 1109394085475738860096706 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r229 col / rDen col % 65536) + 1324002815514580835360980 * (r716 col / rDen col % 65536) + 1248433385478446541939817 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r239 col / rDen col % 65536) + 1241372567453775860529911 * (r726 col / rDen col % 65536) + 1293902889137656086773416 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r249 col / rDen col % 65536) + 1267699634432511465391910 * (r736 col / rDen col % 65536) + 1249021741810280719615757 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r259 col / rDen col % 65536) + 1356054968666323939371511 * (r746 col / rDen col % 65536) + 1234201780072669004652337 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r269 col / rDen col % 65536) + 1114505109598425958293766 * (r756 col / rDen col % 65536) + 1210180085599440011409056 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r279 col / rDen col % 65536) + 1002521842741591842466816 * (r766 col / rDen col % 65536) + 1196179801448737953135616 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r289 col / rDen col % 65536) + 782839326837396306578437 * (r776 col / rDen col % 65536) + 941028428548682537332811 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r299 col / rDen col % 65536) + 1238186059679415901163482 * (r786 col / rDen col % 65536) + 1202657989714284443739538 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r309 col / rDen col % 65536) + 1021385275073347713363496 * (r796 col / rDen col % 65536) + 928579685591538197922352 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r319 col / rDen col % 65536) + 1195329220732824306876784 * (r806 col / rDen col % 65536) + 1174834771930143067290464 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r329 col / rDen col % 65536) + 1182340291481739686290500 * (r816 col / rDen col % 65536) + 1216627453160512865482538 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r339 col / rDen col % 65536) + 1204280513995522675576624 * (r826 col / rDen col % 65536) + 1202952451708982820693264 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r349 col / rDen col % 65536) + 1190415082790033243802271 * (r836 col / rDen col % 65536) + 1015250955196385362887506 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r359 col / rDen col % 65536) + 1073544569742468762375691 * (r846 col / rDen col % 65536) + 1219825531511404375165411 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r369 col / rDen col % 65536) + 1028864634700891417449376 * (r856 col / rDen col % 65536) + 1256471479009768671419584 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r379 col / rDen col % 65536) + 1157847308949007391175168 * (r866 col / rDen col % 65536) + 1184410017273685099762552 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r389 col / rDen col % 65536) + 1235659291320368740821030 * (r876 col / rDen col % 65536) + 1161767735259614823386250 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r399 col / rDen col % 65536) + 1161312355203176126097832 * (r886 col / rDen col % 65536) + 1086631189217867203231876 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r409 col / rDen col % 65536) + 1123736785775138508167816 * (r896 col / rDen col % 65536) + 1167187691286133548048680 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r419 col / rDen col % 65536) + 1206765417758173514279526 * (r906 col / rDen col % 65536) + 1357736948780197600482026 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r429 col / rDen col % 65536) + 1228835144578113319197976 * (r916 col / rDen col % 65536) + 1143525849481528514588416 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r439 col / rDen col % 65536) + 1224542036238135991313024 * (r926 col / rDen col % 65536) + 1192987403302800203389152 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r449 col / rDen col % 65536) + 1265736179862734448221011 * (r936 col / rDen col % 65536) + 1126737694915765886199021 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r459 col / rDen col % 65536) + 1256228317857487695063630 * (r946 col / rDen col % 65536) + 1212322635126510087979080 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r469 col / rDen col % 65536) + 1225563685035496477055476 * (r956 col / rDen col % 65536) + 1225459876602836162022576 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r479 col / rDen col % 65536) + 1275960739340749759226390 * (r966 col / rDen col % 65536) + 1253316660298871816213334 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r489 col / rDen col % 65536) + 1198716651349691748988284 * (r976 col / rDen col % 65536) + 1182498020639770352218053 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 176462896942327462327453844 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_964 (col : Nat) : specialized964 col = jrNat 964 col := by
  rfl

def alphaSpecial964 (b : Nat) : Nat :=
  sumNat (fun j => (specialized964 (20*b+j) - if 964 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_964 (b : Nat) : alphaPart 964 b = alphaSpecial964 b := by
  unfold alphaPart alphaSpecial964
  simp only [specialized_correct_964]

theorem alpha_part_964_0 : alphaPart 964 0 = 4989698910340494721894666 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_1 : alphaPart 964 1 = 6334199864327371150834842 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_2 : alphaPart 964 2 = 6326341824094839289481071 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_3 : alphaPart 964 3 = 6016551172138558082232905 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_4 : alphaPart 964 4 = 5372034225294464213535771 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_5 : alphaPart 964 5 = 4663056063615944256112800 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_6 : alphaPart 964 6 = 5519511300548869595858555 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_7 : alphaPart 964 7 = 4646025985475682799156947 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_8 : alphaPart 964 8 = 3977758281850925252953776 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_9 : alphaPart 964 9 = 6998981331652950364421775 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_10 : alphaPart 964 10 = 5585689007483251410143573 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_11 : alphaPart 964 11 = 5690626427945676452327297 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_12 : alphaPart 964 12 = 6225069371246339222769483 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_13 : alphaPart 964 13 = 5975141438131924738779457 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_14 : alphaPart 964 14 = 7011576207370006908378960 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_15 : alphaPart 964 15 = 6592045816494813506698893 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_16 : alphaPart 964 16 = 6435778313818412043683071 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_17 : alphaPart 964 17 = 8062204915613276321190769 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_18 : alphaPart 964 18 = 5125586312410687789828034 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_19 : alphaPart 964 19 = 8442357537196041738386518 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_20 : alphaPart 964 20 = 7937577112519454736923691 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_21 : alphaPart 964 21 = 7668896299530175039608709 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_22 : alphaPart 964 22 = 5282949015274830782481902 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_23 : alphaPart 964 23 = 4249261659275715295711516 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_24 : alphaPart 964 24 = 7995473601143171713575364 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_25 : alphaPart 964 25 = 5201546513760305173150752 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_26 : alphaPart 964 26 = 6368866110274630808500867 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_27 : alphaPart 964 27 = 7425238480914439543082900 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_28 : alphaPart 964 28 = 9191137652365112360090532 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_29 : alphaPart 964 29 = 5032948277220883987493992 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_30 : alphaPart 964 30 = 5925762545654245476695813 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_31 : alphaPart 964 31 = 7086314399239980033505216 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_32 : alphaPart 964 32 = 7616793741610205628931288 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_33 : alphaPart 964 33 = 6240534454868248792292641 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_34 : alphaPart 964 34 = 5646656936900021698470833 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_35 : alphaPart 964 35 = 5558677470075334479292286 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_36 : alphaPart 964 36 = 6005688557312911872474119 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_37 : alphaPart 964 37 = 4600579126639813460604636 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_38 : alphaPart 964 38 = 3797285046852352541252071 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_39 : alphaPart 964 39 = 5103935814265364792518481 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_40 : alphaPart 964 40 = 4796358727317692564306792 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_41 : alphaPart 964 41 = 6043501361015485704718521 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_42 : alphaPart 964 42 = 5375256896671572001408514 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_43 : alphaPart 964 43 = 4742884255479354381559082 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_44 : alphaPart 964 44 = 5847609538580790970491424 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_45 : alphaPart 964 45 = 5301201806309810407592023 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_46 : alphaPart 964 46 = 7386628473765675846130483 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_47 : alphaPart 964 47 = 5564118011630998133665816 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_48 : alphaPart 964 48 = 6649646038684428128147178 := by
  rw [alpha_special_eq_964]
  decide +kernel
theorem alpha_part_964_49 : alphaPart 964 49 = 4928857364015475855910672 := by
  rw [alpha_special_eq_964]
  decide +kernel

def alphaValues964 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4989698910340494721894666 else (if b < 2 then 6334199864327371150834842 else 6326341824094839289481071)) else (if b < 4 then 6016551172138558082232905 else (if b < 5 then 5372034225294464213535771 else 4663056063615944256112800))) else (if b < 9 then (if b < 7 then 5519511300548869595858555 else (if b < 8 then 4646025985475682799156947 else 3977758281850925252953776)) else (if b < 10 then 6998981331652950364421775 else (if b < 11 then 5585689007483251410143573 else 5690626427945676452327297)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6225069371246339222769483 else (if b < 14 then 5975141438131924738779457 else 7011576207370006908378960)) else (if b < 16 then 6592045816494813506698893 else (if b < 17 then 6435778313818412043683071 else 8062204915613276321190769))) else (if b < 21 then (if b < 19 then 5125586312410687789828034 else (if b < 20 then 8442357537196041738386518 else 7937577112519454736923691)) else (if b < 23 then (if b < 22 then 7668896299530175039608709 else 5282949015274830782481902) else (if b < 24 then 4249261659275715295711516 else 7995473601143171713575364))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5201546513760305173150752 else (if b < 27 then 6368866110274630808500867 else 7425238480914439543082900)) else (if b < 29 then 9191137652365112360090532 else (if b < 30 then 5032948277220883987493992 else 5925762545654245476695813))) else (if b < 34 then (if b < 32 then 7086314399239980033505216 else (if b < 33 then 7616793741610205628931288 else 6240534454868248792292641)) else (if b < 35 then 5646656936900021698470833 else (if b < 36 then 5558677470075334479292286 else 6005688557312911872474119)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4600579126639813460604636 else (if b < 39 then 3797285046852352541252071 else 5103935814265364792518481)) else (if b < 41 then 4796358727317692564306792 else (if b < 42 then 6043501361015485704718521 else 5375256896671572001408514))) else (if b < 46 then (if b < 44 then 4742884255479354381559082 else (if b < 45 then 5847609538580790970491424 else 5301201806309810407592023)) else (if b < 48 then (if b < 47 then 7386628473765675846130483 else 5564118011630998133665816) else (if b < 49 then 6649646038684428128147178 else 4928857364015475855910672))))))

theorem alpha_row_964 : alphaRow 964 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 964 380000000000000000000000000 alphaValues964
  · intro b
    fin_cases b
    · exact alpha_part_964_0
    · exact alpha_part_964_1
    · exact alpha_part_964_2
    · exact alpha_part_964_3
    · exact alpha_part_964_4
    · exact alpha_part_964_5
    · exact alpha_part_964_6
    · exact alpha_part_964_7
    · exact alpha_part_964_8
    · exact alpha_part_964_9
    · exact alpha_part_964_10
    · exact alpha_part_964_11
    · exact alpha_part_964_12
    · exact alpha_part_964_13
    · exact alpha_part_964_14
    · exact alpha_part_964_15
    · exact alpha_part_964_16
    · exact alpha_part_964_17
    · exact alpha_part_964_18
    · exact alpha_part_964_19
    · exact alpha_part_964_20
    · exact alpha_part_964_21
    · exact alpha_part_964_22
    · exact alpha_part_964_23
    · exact alpha_part_964_24
    · exact alpha_part_964_25
    · exact alpha_part_964_26
    · exact alpha_part_964_27
    · exact alpha_part_964_28
    · exact alpha_part_964_29
    · exact alpha_part_964_30
    · exact alpha_part_964_31
    · exact alpha_part_964_32
    · exact alpha_part_964_33
    · exact alpha_part_964_34
    · exact alpha_part_964_35
    · exact alpha_part_964_36
    · exact alpha_part_964_37
    · exact alpha_part_964_38
    · exact alpha_part_964_39
    · exact alpha_part_964_40
    · exact alpha_part_964_41
    · exact alpha_part_964_42
    · exact alpha_part_964_43
    · exact alpha_part_964_44
    · exact alpha_part_964_45
    · exact alpha_part_964_46
    · exact alpha_part_964_47
    · exact alpha_part_964_48
    · exact alpha_part_964_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
