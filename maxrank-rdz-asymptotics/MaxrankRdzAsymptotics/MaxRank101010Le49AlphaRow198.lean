module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized198 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177070178182026254321318146 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_198 (col : Nat) : specialized198 col = jrNat 198 col := by
  rfl

def alphaSpecial198 (b : Nat) : Nat :=
  sumNat (fun j => (specialized198 (20*b+j) - if 198 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_198 (b : Nat) : alphaPart 198 b = alphaSpecial198 b := by
  unfold alphaPart alphaSpecial198
  simp only [specialized_correct_198]

theorem alpha_part_198_0 : alphaPart 198 0 = 4185139895093606730932433 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_1 : alphaPart 198 1 = 4226689899514346203946324 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_2 : alphaPart 198 2 = 5745047874070528425216929 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_3 : alphaPart 198 3 = 5033153349365987225241036 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_4 : alphaPart 198 4 = 4506612435188769162476612 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_5 : alphaPart 198 5 = 6054269297477906330238302 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_6 : alphaPart 198 6 = 5543268331409433443231236 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_7 : alphaPart 198 7 = 4021729153146001702979815 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_8 : alphaPart 198 8 = 4539383965567673586632459 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_9 : alphaPart 198 9 = 3673659165210452222288251 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_10 : alphaPart 198 10 = 4967112943831991026712331 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_11 : alphaPart 198 11 = 4562298822218522139584373 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_12 : alphaPart 198 12 = 6254179122983735250338805 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_13 : alphaPart 198 13 = 5234303588629768323830414 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_14 : alphaPart 198 14 = 6779750143659537972187577 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_15 : alphaPart 198 15 = 6928612982758506758262481 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_16 : alphaPart 198 16 = 5110900518213171470180909 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_17 : alphaPart 198 17 = 6182818594465553831782154 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_18 : alphaPart 198 18 = 5182875075515968094630469 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_19 : alphaPart 198 19 = 6433608660926098152041084 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_20 : alphaPart 198 20 = 6347947708858051968620626 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_21 : alphaPart 198 21 = 4584336741809410861906385 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_22 : alphaPart 198 22 = 6109120660853098651378484 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_23 : alphaPart 198 23 = 3997681101957092652119107 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_24 : alphaPart 198 24 = 5597353793355433816182295 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_25 : alphaPart 198 25 = 4670934358227375442741708 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_26 : alphaPart 198 26 = 6719788202613757933894661 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_27 : alphaPart 198 27 = 4796830638382899541702068 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_28 : alphaPart 198 28 = 4703321912394706537208520 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_29 : alphaPart 198 29 = 4532542490042422573175417 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_30 : alphaPart 198 30 = 7365922978632916188327485 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_31 : alphaPart 198 31 = 5818201505539796904778858 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_32 : alphaPart 198 32 = 3083803292217322609622043 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_33 : alphaPart 198 33 = 5600426165103287174443208 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_34 : alphaPart 198 34 = 5198784058441975050062031 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_35 : alphaPart 198 35 = 5719305159745083573242967 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_36 : alphaPart 198 36 = 5867427193114161059174017 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_37 : alphaPart 198 37 = 5815662060782568398942329 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_38 : alphaPart 198 38 = 5252499547166894652779109 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_39 : alphaPart 198 39 = 5360143189935474905239303 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_40 : alphaPart 198 40 = 4506861354131851869964403 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_41 : alphaPart 198 41 = 3731818642332931777019524 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_42 : alphaPart 198 42 = 5974763121410492019802676 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_43 : alphaPart 198 43 = 5973419425829139568314034 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_44 : alphaPart 198 44 = 5591777306054943579114809 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_45 : alphaPart 198 45 = 4985878382065605020237877 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_46 : alphaPart 198 46 = 6627754166032581182936773 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_47 : alphaPart 198 47 = 6808449504279223317410457 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_48 : alphaPart 198 48 = 4611718364430364394829662 := by
  rw [alpha_special_eq_198]
  decide +kernel
theorem alpha_part_198_49 : alphaPart 198 49 = 6261009404367199097229419 := by
  rw [alpha_special_eq_198]
  decide +kernel

def alphaValues198 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4185139895093606730932433 else (if b < 2 then 4226689899514346203946324 else 5745047874070528425216929)) else (if b < 4 then 5033153349365987225241036 else (if b < 5 then 4506612435188769162476612 else 6054269297477906330238302))) else (if b < 9 then (if b < 7 then 5543268331409433443231236 else (if b < 8 then 4021729153146001702979815 else 4539383965567673586632459)) else (if b < 10 then 3673659165210452222288251 else (if b < 11 then 4967112943831991026712331 else 4562298822218522139584373)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6254179122983735250338805 else (if b < 14 then 5234303588629768323830414 else 6779750143659537972187577)) else (if b < 16 then 6928612982758506758262481 else (if b < 17 then 5110900518213171470180909 else 6182818594465553831782154))) else (if b < 21 then (if b < 19 then 5182875075515968094630469 else (if b < 20 then 6433608660926098152041084 else 6347947708858051968620626)) else (if b < 23 then (if b < 22 then 4584336741809410861906385 else 6109120660853098651378484) else (if b < 24 then 3997681101957092652119107 else 5597353793355433816182295))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4670934358227375442741708 else (if b < 27 then 6719788202613757933894661 else 4796830638382899541702068)) else (if b < 29 then 4703321912394706537208520 else (if b < 30 then 4532542490042422573175417 else 7365922978632916188327485))) else (if b < 34 then (if b < 32 then 5818201505539796904778858 else (if b < 33 then 3083803292217322609622043 else 5600426165103287174443208)) else (if b < 35 then 5198784058441975050062031 else (if b < 36 then 5719305159745083573242967 else 5867427193114161059174017)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5815662060782568398942329 else (if b < 39 then 5252499547166894652779109 else 5360143189935474905239303)) else (if b < 41 then 4506861354131851869964403 else (if b < 42 then 3731818642332931777019524 else 5974763121410492019802676))) else (if b < 46 then (if b < 44 then 5973419425829139568314034 else (if b < 45 then 5591777306054943579114809 else 4985878382065605020237877)) else (if b < 48 then (if b < 47 then 6627754166032581182936773 else 6808449504279223317410457) else (if b < 49 then 4611718364430364394829662 else 6261009404367199097229419))))))

theorem alpha_row_198 : alphaRow 198 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 198 380000000000000000000000000 alphaValues198
  · intro b
    fin_cases b
    · exact alpha_part_198_0
    · exact alpha_part_198_1
    · exact alpha_part_198_2
    · exact alpha_part_198_3
    · exact alpha_part_198_4
    · exact alpha_part_198_5
    · exact alpha_part_198_6
    · exact alpha_part_198_7
    · exact alpha_part_198_8
    · exact alpha_part_198_9
    · exact alpha_part_198_10
    · exact alpha_part_198_11
    · exact alpha_part_198_12
    · exact alpha_part_198_13
    · exact alpha_part_198_14
    · exact alpha_part_198_15
    · exact alpha_part_198_16
    · exact alpha_part_198_17
    · exact alpha_part_198_18
    · exact alpha_part_198_19
    · exact alpha_part_198_20
    · exact alpha_part_198_21
    · exact alpha_part_198_22
    · exact alpha_part_198_23
    · exact alpha_part_198_24
    · exact alpha_part_198_25
    · exact alpha_part_198_26
    · exact alpha_part_198_27
    · exact alpha_part_198_28
    · exact alpha_part_198_29
    · exact alpha_part_198_30
    · exact alpha_part_198_31
    · exact alpha_part_198_32
    · exact alpha_part_198_33
    · exact alpha_part_198_34
    · exact alpha_part_198_35
    · exact alpha_part_198_36
    · exact alpha_part_198_37
    · exact alpha_part_198_38
    · exact alpha_part_198_39
    · exact alpha_part_198_40
    · exact alpha_part_198_41
    · exact alpha_part_198_42
    · exact alpha_part_198_43
    · exact alpha_part_198_44
    · exact alpha_part_198_45
    · exact alpha_part_198_46
    · exact alpha_part_198_47
    · exact alpha_part_198_48
    · exact alpha_part_198_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
