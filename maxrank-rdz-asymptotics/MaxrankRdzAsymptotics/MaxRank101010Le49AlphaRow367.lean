module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized367 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r3 col / rDen col % 65536) + 1153395965165147370665440 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r13 col / rDen col % 65536) + 1218835514117634823910252 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r23 col / rDen col % 65536) + 1246909984563998201764846 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r33 col / rDen col % 65536) + 1205667234099386776032820 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r43 col / rDen col % 65536) + 1217493278832855800774252 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r53 col / rDen col % 65536) + 1151145396105484152544276 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r63 col / rDen col % 65536) + 1047371646036744882261376 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r73 col / rDen col % 65536) + 1332872466699952944970971 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r83 col / rDen col % 65536) + 1183655747670054332477751 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r93 col / rDen col % 65536) + 1198545992600055173804950 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r103 col / rDen col % 65536) + 1133170263734690116305220 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r113 col / rDen col % 65536) + 810323529820837000610013 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r123 col / rDen col % 65536) + 1247788371676617608429596 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r133 col / rDen col % 65536) + 1183975926968605093278890 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r143 col / rDen col % 65536) + 1130383189942154609216965 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r153 col / rDen col % 65536) + 1163465204814193702152217 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r163 col / rDen col % 65536) + 1291587331141700054214016 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r173 col / rDen col % 65536) + 1190301839214338148619141 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r183 col / rDen col % 65536) + 1114656623241319917458890 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r193 col / rDen col % 65536) + 1205187754736079748710152 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r203 col / rDen col % 65536) + 1343055104045458416651292 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r213 col / rDen col % 65536) + 1305201486673079045324980 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r223 col / rDen col % 65536) + 1210052602894457921845544 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r233 col / rDen col % 65536) + 1224132591389626613453569 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r243 col / rDen col % 65536) + 1123889685536265620571529 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r253 col / rDen col % 65536) + 1231174720142184768832840 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r263 col / rDen col % 65536) + 1272227269394725936056832 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r273 col / rDen col % 65536) + 1235903834287445379715099 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r283 col / rDen col % 65536) + 1220079162305873996348335 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r293 col / rDen col % 65536) + 968011093761138273072344 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r303 col / rDen col % 65536) + 1200594226478618228233882 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r313 col / rDen col % 65536) + 1212798046684241667487672 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r323 col / rDen col % 65536) + 1203175297450439913593926 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r333 col / rDen col % 65536) + 1178318608460563018598454 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r343 col / rDen col % 65536) + 1215937272905046329375025 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r353 col / rDen col % 65536) + 1236709807553817259486704 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r363 col / rDen col % 65536) + 1145692657204492670276964 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r373 col / rDen col % 65536) + 1110301979534152343847211 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r383 col / rDen col % 65536) + 1279051983303286275949401 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r393 col / rDen col % 65536) + 1142076737984747858882518 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r403 col / rDen col % 65536) + 1250282254744413647736276 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r413 col / rDen col % 65536) + 1189237613525905147888001 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r423 col / rDen col % 65536) + 1243677602550624838428036 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r433 col / rDen col % 65536) + 1188813121254696463720580 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r443 col / rDen col % 65536) + 1228644513164542836405955 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r453 col / rDen col % 65536) + 1175727611239634970158611 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r463 col / rDen col % 65536) + 1313168166240999369162137 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r473 col / rDen col % 65536) + 1276676112985882142914480 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r483 col / rDen col % 65536) + 1363328640769774115150946 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178041926366899249712927907 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_367 (col : Nat) : specialized367 col = jrNat 367 col := by
  rfl

def alphaSpecial367 (b : Nat) : Nat :=
  sumNat (fun j => (specialized367 (20*b+j) - if 367 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_367 (b : Nat) : alphaPart 367 b = alphaSpecial367 b := by
  unfold alphaPart alphaSpecial367
  simp only [specialized_correct_367]

theorem alpha_part_367_0 : alphaPart 367 0 = 5844979349511984961643869 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_1 : alphaPart 367 1 = 4933992789271927891387048 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_2 : alphaPart 367 2 = 4558353873209037294404595 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_3 : alphaPart 367 3 = 6217494855623825371410408 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_4 : alphaPart 367 4 = 6140190255518044320891635 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_5 : alphaPart 367 5 = 3866380737521221776266513 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_6 : alphaPart 367 6 = 6005256954797253460768907 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_7 : alphaPart 367 7 = 5058054854873694222684210 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_8 : alphaPart 367 8 = 5411646384760291853477070 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_9 : alphaPart 367 9 = 3716484060727529210163956 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_10 : alphaPart 367 10 = 5364999294671398447628129 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_11 : alphaPart 367 11 = 4347687238344379195070057 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_12 : alphaPart 367 12 = 5967589281853568091422472 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_13 : alphaPart 367 13 = 6363139011397284604937167 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_14 : alphaPart 367 14 = 4742847956590334921724321 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_15 : alphaPart 367 15 = 4615449579552395730226124 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_16 : alphaPart 367 16 = 5015757192992431115102159 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_17 : alphaPart 367 17 = 5284089799226421973307394 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_18 : alphaPart 367 18 = 4099887938488747932340796 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_19 : alphaPart 367 19 = 4479100427482246112306282 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_20 : alphaPart 367 20 = 4660744131046170101642228 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_21 : alphaPart 367 21 = 4387198240978312066417460 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_22 : alphaPart 367 22 = 5324593565017438461910384 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_23 : alphaPart 367 23 = 6240210254535890605941467 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_24 : alphaPart 367 24 = 5174468874875730205066960 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_25 : alphaPart 367 25 = 4220550563749920268392233 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_26 : alphaPart 367 26 = 4941997940359457747135748 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_27 : alphaPart 367 27 = 6031290753680492895785180 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_28 : alphaPart 367 28 = 5263208583089833129985803 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_29 : alphaPart 367 29 = 4663525616103699335126196 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_30 : alphaPart 367 30 = 3962576815416182262982576 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_31 : alphaPart 367 31 = 5492092601192006509365548 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_32 : alphaPart 367 32 = 3210191739416823520522475 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_33 : alphaPart 367 33 = 5810176462316481886862561 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_34 : alphaPart 367 34 = 6033427991255994391304981 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_35 : alphaPart 367 35 = 4325107876490200938560359 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_36 : alphaPart 367 36 = 5093669486748038937964773 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_37 : alphaPart 367 37 = 4763742086063493883829013 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_38 : alphaPart 367 38 = 4588340017326249283770689 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_39 : alphaPart 367 39 = 7045502946404541187698680 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_40 : alphaPart 367 40 = 4742651787024669140735067 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_41 : alphaPart 367 41 = 6468787284026600764477670 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_42 : alphaPart 367 42 = 4146200820176921045058660 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_43 : alphaPart 367 43 = 3336325533243394461120952 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_44 : alphaPart 367 44 = 4184332948559765665367040 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_45 : alphaPart 367 45 = 4985371918956413830331467 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_46 : alphaPart 367 46 = 3563926199063355828939463 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_47 : alphaPart 367 47 = 5745987084311696250360217 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_48 : alphaPart 367 48 = 6005964932112298677747977 := by
  rw [alpha_special_eq_367]
  decide +kernel
theorem alpha_part_367_49 : alphaPart 367 49 = 4753125599393926433547440 := by
  rw [alpha_special_eq_367]
  decide +kernel

def alphaValues367 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5844979349511984961643869 else (if b < 2 then 4933992789271927891387048 else 4558353873209037294404595)) else (if b < 4 then 6217494855623825371410408 else (if b < 5 then 6140190255518044320891635 else 3866380737521221776266513))) else (if b < 9 then (if b < 7 then 6005256954797253460768907 else (if b < 8 then 5058054854873694222684210 else 5411646384760291853477070)) else (if b < 10 then 3716484060727529210163956 else (if b < 11 then 5364999294671398447628129 else 4347687238344379195070057)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5967589281853568091422472 else (if b < 14 then 6363139011397284604937167 else 4742847956590334921724321)) else (if b < 16 then 4615449579552395730226124 else (if b < 17 then 5015757192992431115102159 else 5284089799226421973307394))) else (if b < 21 then (if b < 19 then 4099887938488747932340796 else (if b < 20 then 4479100427482246112306282 else 4660744131046170101642228)) else (if b < 23 then (if b < 22 then 4387198240978312066417460 else 5324593565017438461910384) else (if b < 24 then 6240210254535890605941467 else 5174468874875730205066960))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4220550563749920268392233 else (if b < 27 then 4941997940359457747135748 else 6031290753680492895785180)) else (if b < 29 then 5263208583089833129985803 else (if b < 30 then 4663525616103699335126196 else 3962576815416182262982576))) else (if b < 34 then (if b < 32 then 5492092601192006509365548 else (if b < 33 then 3210191739416823520522475 else 5810176462316481886862561)) else (if b < 35 then 6033427991255994391304981 else (if b < 36 then 4325107876490200938560359 else 5093669486748038937964773)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4763742086063493883829013 else (if b < 39 then 4588340017326249283770689 else 7045502946404541187698680)) else (if b < 41 then 4742651787024669140735067 else (if b < 42 then 6468787284026600764477670 else 4146200820176921045058660))) else (if b < 46 then (if b < 44 then 3336325533243394461120952 else (if b < 45 then 4184332948559765665367040 else 4985371918956413830331467)) else (if b < 48 then (if b < 47 then 3563926199063355828939463 else 5745987084311696250360217) else (if b < 49 then 6005964932112298677747977 else 4753125599393926433547440))))))

theorem alpha_row_367 : alphaRow 367 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 367 380000000000000000000000000 alphaValues367
  · intro b
    fin_cases b
    · exact alpha_part_367_0
    · exact alpha_part_367_1
    · exact alpha_part_367_2
    · exact alpha_part_367_3
    · exact alpha_part_367_4
    · exact alpha_part_367_5
    · exact alpha_part_367_6
    · exact alpha_part_367_7
    · exact alpha_part_367_8
    · exact alpha_part_367_9
    · exact alpha_part_367_10
    · exact alpha_part_367_11
    · exact alpha_part_367_12
    · exact alpha_part_367_13
    · exact alpha_part_367_14
    · exact alpha_part_367_15
    · exact alpha_part_367_16
    · exact alpha_part_367_17
    · exact alpha_part_367_18
    · exact alpha_part_367_19
    · exact alpha_part_367_20
    · exact alpha_part_367_21
    · exact alpha_part_367_22
    · exact alpha_part_367_23
    · exact alpha_part_367_24
    · exact alpha_part_367_25
    · exact alpha_part_367_26
    · exact alpha_part_367_27
    · exact alpha_part_367_28
    · exact alpha_part_367_29
    · exact alpha_part_367_30
    · exact alpha_part_367_31
    · exact alpha_part_367_32
    · exact alpha_part_367_33
    · exact alpha_part_367_34
    · exact alpha_part_367_35
    · exact alpha_part_367_36
    · exact alpha_part_367_37
    · exact alpha_part_367_38
    · exact alpha_part_367_39
    · exact alpha_part_367_40
    · exact alpha_part_367_41
    · exact alpha_part_367_42
    · exact alpha_part_367_43
    · exact alpha_part_367_44
    · exact alpha_part_367_45
    · exact alpha_part_367_46
    · exact alpha_part_367_47
    · exact alpha_part_367_48
    · exact alpha_part_367_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
