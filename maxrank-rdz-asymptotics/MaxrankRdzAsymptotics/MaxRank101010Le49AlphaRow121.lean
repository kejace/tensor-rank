module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized121 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246998119414597998441372 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r981 col / rDen col % 65536))) + (1112446619066968333889776 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r991 col / rDen col % 65536))) + (1364305826122236328828996 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1001 col / rDen col % 65536))) + (1254080697576717395549271 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1011 col / rDen col % 65536))) + (1289554931302499924827276 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1021 col / rDen col % 65536))) + (1176620524588874528379382 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1031 col / rDen col % 65536))) + (1379721677857624686046311 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1041 col / rDen col % 65536))) + (1225999751272412520900541 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1051 col / rDen col % 65536))) + (1163844892205464700233648 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1061 col / rDen col % 65536))) + (1211827990953355800840517 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1071 col / rDen col % 65536))) + (1119595141080205488967486 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1081 col / rDen col % 65536))) + (1217846070428641523270704 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1091 col / rDen col % 65536))) + (947881731282288200298821 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1101 col / rDen col % 65536))) + (1204346040986135682756776 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1111 col / rDen col % 65536))) + (1214813244149813492877472 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1121 col / rDen col % 65536))) + (1181543048622393245029315 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1131 col / rDen col % 65536))) + (1121886320161349859611526 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1141 col / rDen col % 65536))) + (1048327643147615704049243 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1151 col / rDen col % 65536))) + (1104916679196043338016452 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1161 col / rDen col % 65536))) + (1348511444085212323072576 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1171 col / rDen col % 65536))) + (1219645608780790477624938 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1181 col / rDen col % 65536))) + (1146352756961914568504896 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1191 col / rDen col % 65536))) + (1041878877135795698597378 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1201 col / rDen col % 65536))) + (1274416772066189854681624 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1211 col / rDen col % 65536))) + (1029342669686285851866721 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1221 col / rDen col % 65536))) + (1138376897963645078588361 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1231 col / rDen col % 65536))) + (1209462192185845652724800 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1241 col / rDen col % 65536))) + (1223443002398575844842177 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1251 col / rDen col % 65536))) + (1214169416764044685250842 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1261 col / rDen col % 65536))) + (1210989050598273024361476 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1271 col / rDen col % 65536))) + (1251915688956248452816142 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1281 col / rDen col % 65536))) + (1229609018503899690664277 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1291 col / rDen col % 65536))) + (1354851760211972894541583 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1301 col / rDen col % 65536))) + (1151619926369318247828872 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1311 col / rDen col % 65536))) + (1208303516278088319671602 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1321 col / rDen col % 65536))) + (1204157593912727669323828 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1331 col / rDen col % 65536))) + (1111955217127445289226208 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1341 col / rDen col % 65536))) + (1246052505546458260004560 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1351 col / rDen col % 65536))) + (1209098197782951376170046 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1361 col / rDen col % 65536))) + (1214027616492507762961720 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1371 col / rDen col % 65536))) + (1278880232579677754813149 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1381 col / rDen col % 65536))) + (1252865648112300263221574 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1391 col / rDen col % 65536))) + (1156331799869683126485952 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1401 col / rDen col % 65536))) + (1085738870659454005093826 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1411 col / rDen col % 65536))) + (1241337134988675476502832 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1421 col / rDen col % 65536))) + (1210079279178058763216128 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1431 col / rDen col % 65536))) + (1208852048999839502953347 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1441 col / rDen col % 65536))) + (1210814120585491286303924 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1451 col / rDen col % 65536))) + (1237556670111652134904496 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176907328636310345080756499 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_121 (col : Nat) : specialized121 col = jrNat 121 col := by
  rfl

def alphaSpecial121 (b : Nat) : Nat :=
  sumNat (fun j => (specialized121 (20*b+j) - if 121 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_121 (b : Nat) : alphaPart 121 b = alphaSpecial121 b := by
  unfold alphaPart alphaSpecial121
  simp only [specialized_correct_121]

theorem alpha_part_121_0 : alphaPart 121 0 = 5937351246225045217410963 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_1 : alphaPart 121 1 = 5360917320265238837248459 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_2 : alphaPart 121 2 = 5301715581603252113504921 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_3 : alphaPart 121 3 = 5398228924329250162907323 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_4 : alphaPart 121 4 = 6306367661004346778236727 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_5 : alphaPart 121 5 = 5460601373298191718084464 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_6 : alphaPart 121 6 = 5741470453815413259633915 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_7 : alphaPart 121 7 = 4866215472323510193464786 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_8 : alphaPart 121 8 = 6633947164858484856458351 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_9 : alphaPart 121 9 = 7043870447739425448033142 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_10 : alphaPart 121 10 = 4353463229974893757517924 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_11 : alphaPart 121 11 = 7594938154781009875396925 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_12 : alphaPart 121 12 = 7050965039400999753410589 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_13 : alphaPart 121 13 = 6345334224791929217359163 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_14 : alphaPart 121 14 = 6581281992517627464350801 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_15 : alphaPart 121 15 = 6541291791776208973514587 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_16 : alphaPart 121 16 = 8130154577785316403094809 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_17 : alphaPart 121 17 = 4728093753235373392551734 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_18 : alphaPart 121 18 = 6802379501194372801953695 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_19 : alphaPart 121 19 = 6563832243347041142003575 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_20 : alphaPart 121 20 = 5598611851508848475372109 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_21 : alphaPart 121 21 = 5739437795901316086254854 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_22 : alphaPart 121 22 = 6736555767692766833655534 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_23 : alphaPart 121 23 = 5157536641966112370294460 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_24 : alphaPart 121 24 = 6121291650999787719049759 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_25 : alphaPart 121 25 = 5668112908599574334523303 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_26 : alphaPart 121 26 = 4360915706907515842520830 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_27 : alphaPart 121 27 = 6758982658243678486735340 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_28 : alphaPart 121 28 = 5265897752852322513583480 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_29 : alphaPart 121 29 = 7638461983668130137628315 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_30 : alphaPart 121 30 = 7232078394687466474860399 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_31 : alphaPart 121 31 = 7760358115302338143205897 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_32 : alphaPart 121 32 = 6433543599617651548291330 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_33 : alphaPart 121 33 = 6200058864794613293160906 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_34 : alphaPart 121 34 = 6562777140291598335747070 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_35 : alphaPart 121 35 = 5932565188348921923319534 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_36 : alphaPart 121 36 = 6149873364300960042863291 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_37 : alphaPart 121 37 = 6467501790956567134457127 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_38 : alphaPart 121 38 = 6183338526545688850415424 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_39 : alphaPart 121 39 = 3787401162237935355484641 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_40 : alphaPart 121 40 = 5587260001721461073881302 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_41 : alphaPart 121 41 = 6135147171138256434399083 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_42 : alphaPart 121 42 = 7046121954334868443447704 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_43 : alphaPart 121 43 = 6483123481069315300289246 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_44 : alphaPart 121 44 = 5632438500651661358875752 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_45 : alphaPart 121 45 = 8398710107919173832556592 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_46 : alphaPart 121 46 = 6194055924423115658570011 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_47 : alphaPart 121 47 = 6467262139380797886458816 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_48 : alphaPart 121 48 = 7416972099640684099459535 := by
  rw [alpha_special_eq_121]
  decide +kernel
theorem alpha_part_121_49 : alphaPart 121 49 = 6923948220291533854319643 := by
  rw [alpha_special_eq_121]
  decide +kernel

def alphaValues121 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5937351246225045217410963 else (if b < 2 then 5360917320265238837248459 else 5301715581603252113504921)) else (if b < 4 then 5398228924329250162907323 else (if b < 5 then 6306367661004346778236727 else 5460601373298191718084464))) else (if b < 9 then (if b < 7 then 5741470453815413259633915 else (if b < 8 then 4866215472323510193464786 else 6633947164858484856458351)) else (if b < 10 then 7043870447739425448033142 else (if b < 11 then 4353463229974893757517924 else 7594938154781009875396925)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7050965039400999753410589 else (if b < 14 then 6345334224791929217359163 else 6581281992517627464350801)) else (if b < 16 then 6541291791776208973514587 else (if b < 17 then 8130154577785316403094809 else 4728093753235373392551734))) else (if b < 21 then (if b < 19 then 6802379501194372801953695 else (if b < 20 then 6563832243347041142003575 else 5598611851508848475372109)) else (if b < 23 then (if b < 22 then 5739437795901316086254854 else 6736555767692766833655534) else (if b < 24 then 5157536641966112370294460 else 6121291650999787719049759))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5668112908599574334523303 else (if b < 27 then 4360915706907515842520830 else 6758982658243678486735340)) else (if b < 29 then 5265897752852322513583480 else (if b < 30 then 7638461983668130137628315 else 7232078394687466474860399))) else (if b < 34 then (if b < 32 then 7760358115302338143205897 else (if b < 33 then 6433543599617651548291330 else 6200058864794613293160906)) else (if b < 35 then 6562777140291598335747070 else (if b < 36 then 5932565188348921923319534 else 6149873364300960042863291)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6467501790956567134457127 else (if b < 39 then 6183338526545688850415424 else 3787401162237935355484641)) else (if b < 41 then 5587260001721461073881302 else (if b < 42 then 6135147171138256434399083 else 7046121954334868443447704))) else (if b < 46 then (if b < 44 then 6483123481069315300289246 else (if b < 45 then 5632438500651661358875752 else 8398710107919173832556592)) else (if b < 48 then (if b < 47 then 6194055924423115658570011 else 6467262139380797886458816) else (if b < 49 then 7416972099640684099459535 else 6923948220291533854319643))))))

theorem alpha_row_121 : alphaRow 121 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 121 380000000000000000000000000 alphaValues121
  · intro b
    fin_cases b
    · exact alpha_part_121_0
    · exact alpha_part_121_1
    · exact alpha_part_121_2
    · exact alpha_part_121_3
    · exact alpha_part_121_4
    · exact alpha_part_121_5
    · exact alpha_part_121_6
    · exact alpha_part_121_7
    · exact alpha_part_121_8
    · exact alpha_part_121_9
    · exact alpha_part_121_10
    · exact alpha_part_121_11
    · exact alpha_part_121_12
    · exact alpha_part_121_13
    · exact alpha_part_121_14
    · exact alpha_part_121_15
    · exact alpha_part_121_16
    · exact alpha_part_121_17
    · exact alpha_part_121_18
    · exact alpha_part_121_19
    · exact alpha_part_121_20
    · exact alpha_part_121_21
    · exact alpha_part_121_22
    · exact alpha_part_121_23
    · exact alpha_part_121_24
    · exact alpha_part_121_25
    · exact alpha_part_121_26
    · exact alpha_part_121_27
    · exact alpha_part_121_28
    · exact alpha_part_121_29
    · exact alpha_part_121_30
    · exact alpha_part_121_31
    · exact alpha_part_121_32
    · exact alpha_part_121_33
    · exact alpha_part_121_34
    · exact alpha_part_121_35
    · exact alpha_part_121_36
    · exact alpha_part_121_37
    · exact alpha_part_121_38
    · exact alpha_part_121_39
    · exact alpha_part_121_40
    · exact alpha_part_121_41
    · exact alpha_part_121_42
    · exact alpha_part_121_43
    · exact alpha_part_121_44
    · exact alpha_part_121_45
    · exact alpha_part_121_46
    · exact alpha_part_121_47
    · exact alpha_part_121_48
    · exact alpha_part_121_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
