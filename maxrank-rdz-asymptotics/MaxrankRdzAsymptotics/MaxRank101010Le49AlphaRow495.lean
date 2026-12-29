module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized495 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r4 col / rDen col % 65536) + 1170873957400475781090126 * (r499 col / rDen col % 65536) + 1311429903081376403397871 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r14 col / rDen col % 65536) + 1194585290362536783870520 * (r509 col / rDen col % 65536) + 1301034115369107469114300 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r24 col / rDen col % 65536) + 1303190796025771743891472 * (r519 col / rDen col % 65536) + 1184626803511121424317392 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r34 col / rDen col % 65536) + 1268990215772446542433426 * (r529 col / rDen col % 65536) + 1164553589163479334992176 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r44 col / rDen col % 65536) + 1160159454025661557231979 * (r539 col / rDen col % 65536) + 1218905184777376809859223 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r54 col / rDen col % 65536) + 1145579550550003717670764 * (r549 col / rDen col % 65536) + 1223634552523445306351149 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r64 col / rDen col % 65536) + 1131977946958401457385608 * (r559 col / rDen col % 65536) + 1059311441991675903088468 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r74 col / rDen col % 65536) + 1209480918103745968916518 * (r569 col / rDen col % 65536) + 1214839465378261262494789 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r84 col / rDen col % 65536) + 1211222764364294915474705 * (r579 col / rDen col % 65536) + 1156020677437808959777567 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r94 col / rDen col % 65536) + 1010442179313984706435390 * (r589 col / rDen col % 65536) + 1075610272012022442581410 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r104 col / rDen col % 65536) + 1240403005701136092132232 * (r599 col / rDen col % 65536) + 1047262288542486943400928 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r114 col / rDen col % 65536) + 1216330378798496148293376 * (r609 col / rDen col % 65536) + 1201979217413366263927220 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r124 col / rDen col % 65536) + 1042423345721061526890431 * (r619 col / rDen col % 65536) + 1152508539229729381590713 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r134 col / rDen col % 65536) + 1422794899329589666368832 * (r629 col / rDen col % 65536) + 960304251921312727470820 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r144 col / rDen col % 65536) + 1185681175264493542736176 * (r639 col / rDen col % 65536) + 1284504419998587351254926 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r154 col / rDen col % 65536) + 1257875771197362107860332 * (r649 col / rDen col % 65536) + 1152771574273021790770974 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r164 col / rDen col % 65536) + 1180869228380818490209016 * (r659 col / rDen col % 65536) + 1206990851339112121667552 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r174 col / rDen col % 65536) + 1365028440363220504646056 * (r669 col / rDen col % 65536) + 1244349274586072009434036 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r184 col / rDen col % 65536) + 1226946986775394554041896 * (r679 col / rDen col % 65536) + 1207660774669996268137936 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r194 col / rDen col % 65536) + 1293317269662206679481676 * (r689 col / rDen col % 65536) + 927535704642986465399176 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r204 col / rDen col % 65536) + 1188983689759460085402528 * (r699 col / rDen col % 65536) + 1190910544148490237636880 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r214 col / rDen col % 65536) + 1077807289658542733157968 * (r709 col / rDen col % 65536) + 1219629593368200954872318 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r224 col / rDen col % 65536) + 1225448030441850219940308 * (r719 col / rDen col % 65536) + 1198153302906272173263240 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r234 col / rDen col % 65536) + 1268859219915270088158472 * (r729 col / rDen col % 65536) + 1143938663971287723237949 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r244 col / rDen col % 65536) + 1236538382019845992056011 * (r739 col / rDen col % 65536) + 1213587209242271954374562 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r254 col / rDen col % 65536) + 1218816384552521280469969 * (r749 col / rDen col % 65536) + 1164562590248248136973031 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r264 col / rDen col % 65536) + 1328607225117235578347536 * (r759 col / rDen col % 65536) + 1135831250320297697270416 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r274 col / rDen col % 65536) + 1135278151182629675285526 * (r769 col / rDen col % 65536) + 1136853859804228856929450 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r284 col / rDen col % 65536) + 1281369604142515841403376 * (r779 col / rDen col % 65536) + 1072206011862628455376816 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r294 col / rDen col % 65536) + 1205036492822849827259604 * (r789 col / rDen col % 65536) + 1209902147965221846961838 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r304 col / rDen col % 65536) + 1257357391535081907829096 * (r799 col / rDen col % 65536) + 1007107674334792262338322 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r314 col / rDen col % 65536) + 1117955171219790008937748 * (r809 col / rDen col % 65536) + 1239120248638594325495644 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r324 col / rDen col % 65536) + 1173564698241752006745536 * (r819 col / rDen col % 65536) + 1179163496935857042567256 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r334 col / rDen col % 65536) + 1240478833856843195466496 * (r829 col / rDen col % 65536) + 1157219508415976986984576 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r344 col / rDen col % 65536) + 1188492101591839599587776 * (r839 col / rDen col % 65536) + 1203566952818207784735136 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r354 col / rDen col % 65536) + 1171669327767216904401932 * (r849 col / rDen col % 65536) + 1320005466769271804585951 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r364 col / rDen col % 65536) + 1238781689010854263961932 * (r859 col / rDen col % 65536) + 1132166593478396680239968 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r374 col / rDen col % 65536) + 1245164144377856514375877 * (r869 col / rDen col % 65536) + 1197769737937346193306553 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r384 col / rDen col % 65536) + 1068982416408406594676129 * (r879 col / rDen col % 65536) + 1151548262877525453241648 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r394 col / rDen col % 65536) + 1223247692948890184360704 * (r889 col / rDen col % 65536) + 1090563869378946052037200 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r404 col / rDen col % 65536) + 1312462373659774407591232 * (r899 col / rDen col % 65536) + 1362416920976366567625304 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r414 col / rDen col % 65536) + 1269799134120815890934932 * (r909 col / rDen col % 65536) + 1205218400727677330758837 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r424 col / rDen col % 65536) + 1134321023073707942667290 * (r919 col / rDen col % 65536) + 1210748281625019533042998 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r434 col / rDen col % 65536) + 1139613373355322621565091 * (r929 col / rDen col % 65536) + 1236974252129170761480166 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r444 col / rDen col % 65536) + 1147725315376752136252357 * (r939 col / rDen col % 65536) + 1188255334061157386328879 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r454 col / rDen col % 65536) + 903736881519744731982877 * (r949 col / rDen col % 65536) + 990208717381471641479087 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r464 col / rDen col % 65536) + 1214697361036711912260354 * (r959 col / rDen col % 65536) + 1181294287748214212982884 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r474 col / rDen col % 65536) + 1350926235945274322061232 * (r969 col / rDen col % 65536) + 1415765614087866205543640 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r484 col / rDen col % 65536) + 1153540017335323206439456 * (r979 col / rDen col % 65536) + 1175176029516342052405504 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 175736850832836161713437453 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_495 (col : Nat) : specialized495 col = jrNat 495 col := by
  rfl

def alphaSpecial495 (b : Nat) : Nat :=
  sumNat (fun j => (specialized495 (20*b+j) - if 495 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_495 (b : Nat) : alphaPart 495 b = alphaSpecial495 b := by
  unfold alphaPart alphaSpecial495
  simp only [specialized_correct_495]

theorem alpha_part_495_0 : alphaPart 495 0 = 5785402942490812107180509 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_1 : alphaPart 495 1 = 7540150344076038488117804 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_2 : alphaPart 495 2 = 4847856577800864655186793 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_3 : alphaPart 495 3 = 7049157805627671043790793 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_4 : alphaPart 495 4 = 5957474645749055024992975 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_5 : alphaPart 495 5 = 4361333073837245104233643 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_6 : alphaPart 495 6 = 4266477374758189123550498 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_7 : alphaPart 495 7 = 6600827781380251544679505 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_8 : alphaPart 495 8 = 5987470097764220784622847 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_9 : alphaPart 495 9 = 4492736964097390202458231 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_10 : alphaPart 495 10 = 3750246014027322767857718 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_11 : alphaPart 495 11 = 5749013071286128649577781 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_12 : alphaPart 495 12 = 4444528270912658236366597 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_13 : alphaPart 495 13 = 5815586178779789638085875 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_14 : alphaPart 495 14 = 3509753060422104313615043 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_15 : alphaPart 495 15 = 6133594650394893616690120 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_16 : alphaPart 495 16 = 6618673560286211852468185 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_17 : alphaPart 495 17 = 4816518948892295135926362 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_18 : alphaPart 495 18 = 6501378420728860880956899 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_19 : alphaPart 495 19 = 4180719848586268579903979 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_20 : alphaPart 495 20 = 4274457306785353631353164 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_21 : alphaPart 495 21 = 4821085193811386127447695 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_22 : alphaPart 495 22 = 4981412837891272170251902 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_23 : alphaPart 495 23 = 5693562547538103377541609 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_24 : alphaPart 495 24 = 4747869138562074157526732 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_25 : alphaPart 495 25 = 6837308299822550193043084 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_26 : alphaPart 495 26 = 9215337320949349061412574 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_27 : alphaPart 495 27 = 5190606994003764605929346 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_28 : alphaPart 495 28 = 5676819271216203083437364 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_29 : alphaPart 495 29 = 3422410322496326598359996 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_30 : alphaPart 495 30 = 5356949201846013910877285 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_31 : alphaPart 495 31 = 6674803359653951864668534 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_32 : alphaPart 495 32 = 7693824993046980415463928 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_33 : alphaPart 495 33 = 5295438228576101497672106 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_34 : alphaPart 495 34 = 3846698622625224298368068 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_35 : alphaPart 495 35 = 5437899233577488902775454 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_36 : alphaPart 495 36 = 4509618086678460174152782 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_37 : alphaPart 495 37 = 5973006366571610114208410 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_38 : alphaPart 495 38 = 6022381978377484909693809 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_39 : alphaPart 495 39 = 6249443441786719402594617 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_40 : alphaPart 495 40 = 5593088655992578004394795 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_41 : alphaPart 495 41 = 4984016411172539228010043 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_42 : alphaPart 495 42 = 6338880819378889269956530 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_43 : alphaPart 495 43 = 5482006443812621241824995 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_44 : alphaPart 495 44 = 5205197801934424221401413 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_45 : alphaPart 495 45 = 4346039381632494500152793 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_46 : alphaPart 495 46 = 6016974186954591039321721 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_47 : alphaPart 495 47 = 4917251455217189089194833 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_48 : alphaPart 495 48 = 6142381610776803060546413 := by
  rw [alpha_special_eq_495]
  decide +kernel
theorem alpha_part_495_49 : alphaPart 495 49 = 6256830769574472551502662 := by
  rw [alpha_special_eq_495]
  decide +kernel

def alphaValues495 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5785402942490812107180509 else (if b < 2 then 7540150344076038488117804 else 4847856577800864655186793)) else (if b < 4 then 7049157805627671043790793 else (if b < 5 then 5957474645749055024992975 else 4361333073837245104233643))) else (if b < 9 then (if b < 7 then 4266477374758189123550498 else (if b < 8 then 6600827781380251544679505 else 5987470097764220784622847)) else (if b < 10 then 4492736964097390202458231 else (if b < 11 then 3750246014027322767857718 else 5749013071286128649577781)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4444528270912658236366597 else (if b < 14 then 5815586178779789638085875 else 3509753060422104313615043)) else (if b < 16 then 6133594650394893616690120 else (if b < 17 then 6618673560286211852468185 else 4816518948892295135926362))) else (if b < 21 then (if b < 19 then 6501378420728860880956899 else (if b < 20 then 4180719848586268579903979 else 4274457306785353631353164)) else (if b < 23 then (if b < 22 then 4821085193811386127447695 else 4981412837891272170251902) else (if b < 24 then 5693562547538103377541609 else 4747869138562074157526732))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6837308299822550193043084 else (if b < 27 then 9215337320949349061412574 else 5190606994003764605929346)) else (if b < 29 then 5676819271216203083437364 else (if b < 30 then 3422410322496326598359996 else 5356949201846013910877285))) else (if b < 34 then (if b < 32 then 6674803359653951864668534 else (if b < 33 then 7693824993046980415463928 else 5295438228576101497672106)) else (if b < 35 then 3846698622625224298368068 else (if b < 36 then 5437899233577488902775454 else 4509618086678460174152782)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5973006366571610114208410 else (if b < 39 then 6022381978377484909693809 else 6249443441786719402594617)) else (if b < 41 then 5593088655992578004394795 else (if b < 42 then 4984016411172539228010043 else 6338880819378889269956530))) else (if b < 46 then (if b < 44 then 5482006443812621241824995 else (if b < 45 then 5205197801934424221401413 else 4346039381632494500152793)) else (if b < 48 then (if b < 47 then 6016974186954591039321721 else 4917251455217189089194833) else (if b < 49 then 6142381610776803060546413 else 6256830769574472551502662))))))

theorem alpha_row_495 : alphaRow 495 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 495 380000000000000000000000000 alphaValues495
  · intro b
    fin_cases b
    · exact alpha_part_495_0
    · exact alpha_part_495_1
    · exact alpha_part_495_2
    · exact alpha_part_495_3
    · exact alpha_part_495_4
    · exact alpha_part_495_5
    · exact alpha_part_495_6
    · exact alpha_part_495_7
    · exact alpha_part_495_8
    · exact alpha_part_495_9
    · exact alpha_part_495_10
    · exact alpha_part_495_11
    · exact alpha_part_495_12
    · exact alpha_part_495_13
    · exact alpha_part_495_14
    · exact alpha_part_495_15
    · exact alpha_part_495_16
    · exact alpha_part_495_17
    · exact alpha_part_495_18
    · exact alpha_part_495_19
    · exact alpha_part_495_20
    · exact alpha_part_495_21
    · exact alpha_part_495_22
    · exact alpha_part_495_23
    · exact alpha_part_495_24
    · exact alpha_part_495_25
    · exact alpha_part_495_26
    · exact alpha_part_495_27
    · exact alpha_part_495_28
    · exact alpha_part_495_29
    · exact alpha_part_495_30
    · exact alpha_part_495_31
    · exact alpha_part_495_32
    · exact alpha_part_495_33
    · exact alpha_part_495_34
    · exact alpha_part_495_35
    · exact alpha_part_495_36
    · exact alpha_part_495_37
    · exact alpha_part_495_38
    · exact alpha_part_495_39
    · exact alpha_part_495_40
    · exact alpha_part_495_41
    · exact alpha_part_495_42
    · exact alpha_part_495_43
    · exact alpha_part_495_44
    · exact alpha_part_495_45
    · exact alpha_part_495_46
    · exact alpha_part_495_47
    · exact alpha_part_495_48
    · exact alpha_part_495_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
