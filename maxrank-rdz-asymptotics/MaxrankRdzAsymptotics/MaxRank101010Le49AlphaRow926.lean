module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized926 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r9 col / rDen col % 65536) + 1209055915234820290490976 * (r492 col / rDen col % 65536) + 1208587588178688701632072 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r19 col / rDen col % 65536) + 1252312149260219285067520 * (r502 col / rDen col % 65536) + 1497215443436322017422336 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r29 col / rDen col % 65536) + 1176824304131670653087205 * (r512 col / rDen col % 65536) + 1168931947498288278738436 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r39 col / rDen col % 65536) + 1221586691321046999598490 * (r522 col / rDen col % 65536) + 1189817532448369272423941 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r49 col / rDen col % 65536) + 1246261666388417829727506 * (r532 col / rDen col % 65536) + 1237835580658762443877876 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r59 col / rDen col % 65536) + 1190933485361742409343427 * (r542 col / rDen col % 65536) + 1172831755446837213779795 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r69 col / rDen col % 65536) + 1199562575742857333228736 * (r552 col / rDen col % 65536) + 1102443339698659646415606 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r79 col / rDen col % 65536) + 1061097088956810220579144 * (r562 col / rDen col % 65536) + 1158786799290804171150796 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r89 col / rDen col % 65536) + 1198459495868041404465232 * (r572 col / rDen col % 65536) + 1201356608638699744837888 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r99 col / rDen col % 65536) + 1124139903580352531908480 * (r582 col / rDen col % 65536) + 1195418440334180792168320 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r109 col / rDen col % 65536) + 1592886463787328762877562 * (r592 col / rDen col % 65536) + 1473077250076914261146236 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r119 col / rDen col % 65536) + 1263449940026743990365086 * (r602 col / rDen col % 65536) + 1199892152276713096679536 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r129 col / rDen col % 65536) + 1213814832305982600252774 * (r612 col / rDen col % 65536) + 1226364554536079102664078 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r139 col / rDen col % 65536) + 1203712958199400394565088 * (r622 col / rDen col % 65536) + 1217039087536058896104576 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r149 col / rDen col % 65536) + 1096830067215924984425323 * (r632 col / rDen col % 65536) + 1340518333742593851506888 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r159 col / rDen col % 65536) + 1235199527006290535438382 * (r642 col / rDen col % 65536) + 1184376640557882249461617 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r169 col / rDen col % 65536) + 1030515878835715652195440 * (r652 col / rDen col % 65536) + 1076783649046032667232584 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r179 col / rDen col % 65536) + 1280313150908903180666264 * (r662 col / rDen col % 65536) + 1251872159782942272233880 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r189 col / rDen col % 65536) + 1259448102723896176162925 * (r672 col / rDen col % 65536) + 1058549325442238957958789 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r199 col / rDen col % 65536) + 1307419340307214745760719 * (r682 col / rDen col % 65536) + 1431403818596529340732612 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r209 col / rDen col % 65536) + 1221964322941243131334105 * (r692 col / rDen col % 65536) + 1206821174330267640974513 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r219 col / rDen col % 65536) + 1208473712501749481550755 * (r702 col / rDen col % 65536) + 1122646940723854551950446 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r229 col / rDen col % 65536) + 1337692607374955157901687 * (r712 col / rDen col % 65536) + 1105470232145976715563157 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r239 col / rDen col % 65536) + 1326251947299252201265486 * (r722 col / rDen col % 65536) + 1026129518690730708760746 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r249 col / rDen col % 65536) + 1200967693182461980460154 * (r732 col / rDen col % 65536) + 1466087636625689814386817 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r259 col / rDen col % 65536) + 1172526972691715224184287 * (r742 col / rDen col % 65536) + 1336005783010977407047567 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r269 col / rDen col % 65536) + 1195017988632994621431046 * (r752 col / rDen col % 65536) + 1205351468518875741578456 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r279 col / rDen col % 65536) + 1263903670360215143389184 * (r762 col / rDen col % 65536) + 1408704046937985083233792 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r289 col / rDen col % 65536) + 1534494010319901520820827 * (r772 col / rDen col % 65536) + 1575546824854615065250438 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r299 col / rDen col % 65536) + 1217917741143478243356029 * (r782 col / rDen col % 65536) + 1211766051603688588446981 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r309 col / rDen col % 65536) + 1271774511476991654359728 * (r792 col / rDen col % 65536) + 1371453973838339510453884 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r319 col / rDen col % 65536) + 1202310225656561285400160 * (r802 col / rDen col % 65536) + 1178794284632389595179440 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r329 col / rDen col % 65536) + 1184466866514762334325335 * (r812 col / rDen col % 65536) + 1190967015344463344082677 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r339 col / rDen col % 65536) + 1218286387731279692195024 * (r822 col / rDen col % 65536) + 1205229549658235394038400 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r349 col / rDen col % 65536) + 934100691072904126218696 * (r832 col / rDen col % 65536) + 1208053912762742562751161 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r359 col / rDen col % 65536) + 1219911561163834812271021 * (r842 col / rDen col % 65536) + 1126867180733130424729846 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r369 col / rDen col % 65536) + 995154571928286551434144 * (r852 col / rDen col % 65536) + 1044144382498933283373568 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r379 col / rDen col % 65536) + 1270940950709511300700512 * (r862 col / rDen col % 65536) + 1291415513706742253975104 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r389 col / rDen col % 65536) + 1194924672544881161228198 * (r872 col / rDen col % 65536) + 1210272240525605918643862 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r399 col / rDen col % 65536) + 1234847789200697505059404 * (r882 col / rDen col % 65536) + 1184725417012798040666308 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r409 col / rDen col % 65536) + 1245646222430741783453968 * (r892 col / rDen col % 65536) + 1234273809946748390401608 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r419 col / rDen col % 65536) + 1452282232860907254772326 * (r902 col / rDen col % 65536) + 1129609489745820718659276 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r429 col / rDen col % 65536) + 1204006323141992741838856 * (r912 col / rDen col % 65536) + 1148609793839317883297536 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r439 col / rDen col % 65536) + 1225489594441799648211584 * (r922 col / rDen col % 65536) + 1187918024255023003596576 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r449 col / rDen col % 65536) + 1240954438390973870777716 * (r932 col / rDen col % 65536) + 1231107588325658756622256 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r459 col / rDen col % 65536) + 1238271560718031474619699 * (r942 col / rDen col % 65536) + 1211678278515250510038784 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r469 col / rDen col % 65536) + 1345623388677466608653276 * (r952 col / rDen col % 65536) + 1203970840581326829711476 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r479 col / rDen col % 65536) + 1180099253519436699793438 * (r962 col / rDen col % 65536) + 1212062009527263864645674 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r489 col / rDen col % 65536) + 1202754155774194879464247 * (r972 col / rDen col % 65536) + 1203534483849770242593996 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179729708269799822061588219 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_926 (col : Nat) : specialized926 col = jrNat 926 col := by
  rfl

def alphaSpecial926 (b : Nat) : Nat :=
  sumNat (fun j => (specialized926 (20*b+j) - if 926 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_926 (b : Nat) : alphaPart 926 b = alphaSpecial926 b := by
  unfold alphaPart alphaSpecial926
  simp only [specialized_correct_926]

theorem alpha_part_926_0 : alphaPart 926 0 = 6700652304262169566900993 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_1 : alphaPart 926 1 = 5020720742461031619874031 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_2 : alphaPart 926 2 = 5779292334738047495620215 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_3 : alphaPart 926 3 = 5550385531606100582158361 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_4 : alphaPart 926 4 = 6718028939916251176781400 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_5 : alphaPart 926 5 = 7630944243866891346102835 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_6 : alphaPart 926 6 = 5285723935455046672867243 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_7 : alphaPart 926 7 = 5177914408186615373773706 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_8 : alphaPart 926 8 = 7324563492372604571755006 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_9 : alphaPart 926 9 = 5137547515525686630901686 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_10 : alphaPart 926 10 = 6684211666324525978570637 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_11 : alphaPart 926 11 = 7806334957781366631896675 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_12 : alphaPart 926 12 = 6204449537627184638504987 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_13 : alphaPart 926 13 = 5821663298387177532394340 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_14 : alphaPart 926 14 = 5113195192705699367796186 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_15 : alphaPart 926 15 = 6673843737304654250622896 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_16 : alphaPart 926 16 = 4282703222395693952877399 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_17 : alphaPart 926 17 = 7927331381006226822698131 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_18 : alphaPart 926 18 = 5236085024504177770366906 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_19 : alphaPart 926 19 = 6883405646275655352624757 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_20 : alphaPart 926 20 = 5134369245554579728224394 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_21 : alphaPart 926 21 = 5518766931250195108457649 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_22 : alphaPart 926 22 = 4671310986743153750762543 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_23 : alphaPart 926 23 = 7551281105390511896977954 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_24 : alphaPart 926 24 = 6445294892762699124428160 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_25 : alphaPart 926 25 = 7477659395188027955972710 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_26 : alphaPart 926 26 = 5167207842162705899776452 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_27 : alphaPart 926 27 = 6705178947487794041956028 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_28 : alphaPart 926 28 = 7560181751428456118384118 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_29 : alphaPart 926 29 = 4941214357340896691355592 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_30 : alphaPart 926 30 = 4861096850044448609777835 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_31 : alphaPart 926 31 = 6224880304230848126244778 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_32 : alphaPart 926 32 = 6751650792810210477863077 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_33 : alphaPart 926 33 = 5179938403289618113145647 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_34 : alphaPart 926 34 = 6910669235321814650864637 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_35 : alphaPart 926 35 = 7044965007690798230380939 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_36 : alphaPart 926 36 = 6420887522538020564420051 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_37 : alphaPart 926 37 = 5494808198595724218857313 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_38 : alphaPart 926 38 = 4851131084406604240456143 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_39 : alphaPart 926 39 = 5836530951796756687094596 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_40 : alphaPart 926 40 = 8123709842099059775327329 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_41 : alphaPart 926 41 = 4442648109859154779178949 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_42 : alphaPart 926 42 = 5108242408918907357810108 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_43 : alphaPart 926 43 = 5190449554884831971706207 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_44 : alphaPart 926 44 = 5270382816218962085865159 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_45 : alphaPart 926 45 = 7352673751145871773821813 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_46 : alphaPart 926 46 = 7561808250795494649595580 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_47 : alphaPart 926 47 = 7044473016624487200481455 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_48 : alphaPart 926 48 = 6773279042978378942415393 := by
  rw [alpha_special_eq_926]
  decide +kernel
theorem alpha_part_926_49 : alphaPart 926 49 = 6730548442610064742338960 := by
  rw [alpha_special_eq_926]
  decide +kernel

def alphaValues926 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6700652304262169566900993 else (if b < 2 then 5020720742461031619874031 else 5779292334738047495620215)) else (if b < 4 then 5550385531606100582158361 else (if b < 5 then 6718028939916251176781400 else 7630944243866891346102835))) else (if b < 9 then (if b < 7 then 5285723935455046672867243 else (if b < 8 then 5177914408186615373773706 else 7324563492372604571755006)) else (if b < 10 then 5137547515525686630901686 else (if b < 11 then 6684211666324525978570637 else 7806334957781366631896675)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6204449537627184638504987 else (if b < 14 then 5821663298387177532394340 else 5113195192705699367796186)) else (if b < 16 then 6673843737304654250622896 else (if b < 17 then 4282703222395693952877399 else 7927331381006226822698131))) else (if b < 21 then (if b < 19 then 5236085024504177770366906 else (if b < 20 then 6883405646275655352624757 else 5134369245554579728224394)) else (if b < 23 then (if b < 22 then 5518766931250195108457649 else 4671310986743153750762543) else (if b < 24 then 7551281105390511896977954 else 6445294892762699124428160))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7477659395188027955972710 else (if b < 27 then 5167207842162705899776452 else 6705178947487794041956028)) else (if b < 29 then 7560181751428456118384118 else (if b < 30 then 4941214357340896691355592 else 4861096850044448609777835))) else (if b < 34 then (if b < 32 then 6224880304230848126244778 else (if b < 33 then 6751650792810210477863077 else 5179938403289618113145647)) else (if b < 35 then 6910669235321814650864637 else (if b < 36 then 7044965007690798230380939 else 6420887522538020564420051)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5494808198595724218857313 else (if b < 39 then 4851131084406604240456143 else 5836530951796756687094596)) else (if b < 41 then 8123709842099059775327329 else (if b < 42 then 4442648109859154779178949 else 5108242408918907357810108))) else (if b < 46 then (if b < 44 then 5190449554884831971706207 else (if b < 45 then 5270382816218962085865159 else 7352673751145871773821813)) else (if b < 48 then (if b < 47 then 7561808250795494649595580 else 7044473016624487200481455) else (if b < 49 then 6773279042978378942415393 else 6730548442610064742338960))))))

theorem alpha_row_926 : alphaRow 926 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 926 380000000000000000000000000 alphaValues926
  · intro b
    fin_cases b
    · exact alpha_part_926_0
    · exact alpha_part_926_1
    · exact alpha_part_926_2
    · exact alpha_part_926_3
    · exact alpha_part_926_4
    · exact alpha_part_926_5
    · exact alpha_part_926_6
    · exact alpha_part_926_7
    · exact alpha_part_926_8
    · exact alpha_part_926_9
    · exact alpha_part_926_10
    · exact alpha_part_926_11
    · exact alpha_part_926_12
    · exact alpha_part_926_13
    · exact alpha_part_926_14
    · exact alpha_part_926_15
    · exact alpha_part_926_16
    · exact alpha_part_926_17
    · exact alpha_part_926_18
    · exact alpha_part_926_19
    · exact alpha_part_926_20
    · exact alpha_part_926_21
    · exact alpha_part_926_22
    · exact alpha_part_926_23
    · exact alpha_part_926_24
    · exact alpha_part_926_25
    · exact alpha_part_926_26
    · exact alpha_part_926_27
    · exact alpha_part_926_28
    · exact alpha_part_926_29
    · exact alpha_part_926_30
    · exact alpha_part_926_31
    · exact alpha_part_926_32
    · exact alpha_part_926_33
    · exact alpha_part_926_34
    · exact alpha_part_926_35
    · exact alpha_part_926_36
    · exact alpha_part_926_37
    · exact alpha_part_926_38
    · exact alpha_part_926_39
    · exact alpha_part_926_40
    · exact alpha_part_926_41
    · exact alpha_part_926_42
    · exact alpha_part_926_43
    · exact alpha_part_926_44
    · exact alpha_part_926_45
    · exact alpha_part_926_46
    · exact alpha_part_926_47
    · exact alpha_part_926_48
    · exact alpha_part_926_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
