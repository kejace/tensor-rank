module

public import OctonionTensorRank.OctonionRank25Data
import Mathlib.Tactic

set_option Elab.async false
set_option trace.profiler true
set_option trace.profiler.threshold 2000

@[expose] public section
namespace OctonionTensorRank.Rank25Cert
set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem alpha_part_32_0 : alphaPart 32 0 = 156765027134811047563183532 := by
  decide +kernel

theorem alpha_part_32_1 : alphaPart 32 1 = 119611803420122420672848904 := by
  decide +kernel

theorem alpha_part_32_2 : alphaPart 32 2 = 176683966067639403646029068 := by
  decide +kernel

theorem alpha_part_32_3 : alphaPart 32 3 = 169343308577053806774756008 := by
  decide +kernel

theorem alpha_part_32_4 : alphaPart 32 4 = 167967076872415008262161760 := by
  decide +kernel

theorem alpha_part_32_5 : alphaPart 32 5 = 142573268385482357345988692 := by
  decide +kernel

theorem alpha_part_32_6 : alphaPart 32 6 = 243001923256112645879016560 := by
  decide +kernel

theorem alpha_part_32_7 : alphaPart 32 7 = 134516034346807830246756236 := by
  decide +kernel

theorem alpha_row_32 : alphaRow 32 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_32_0, alpha_part_32_1, alpha_part_32_2, alpha_part_32_3, alpha_part_32_4, alpha_part_32_5, alpha_part_32_6, alpha_part_32_7, alphaBound, Nat.zero_add]

theorem alpha_part_33_0 : alphaPart 33 0 = 412463396307767269343846664 := by
  decide +kernel

theorem alpha_part_33_1 : alphaPart 33 1 = 281208942409407318806183724 := by
  decide +kernel

theorem alpha_part_33_2 : alphaPart 33 2 = 343766535383281297263665840 := by
  decide +kernel

theorem alpha_part_33_3 : alphaPart 33 3 = 295764156487239121871139828 := by
  decide +kernel

theorem alpha_part_33_4 : alphaPart 33 4 = 346584450432045064257776348 := by
  decide +kernel

theorem alpha_part_33_5 : alphaPart 33 5 = 307365947978915672393028496 := by
  decide +kernel

theorem alpha_part_33_6 : alphaPart 33 6 = 412661547703343724574666404 := by
  decide +kernel

theorem alpha_part_33_7 : alphaPart 33 7 = 334208334261531345372135124 := by
  decide +kernel

theorem alpha_row_33 : alphaRow 33 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_33_0, alpha_part_33_1, alpha_part_33_2, alpha_part_33_3, alpha_part_33_4, alpha_part_33_5, alpha_part_33_6, alpha_part_33_7, alphaBound, Nat.zero_add]

theorem alpha_part_34_0 : alphaPart 34 0 = 228157735152220435548396476 := by
  decide +kernel

theorem alpha_part_34_1 : alphaPart 34 1 = 162921533882457022274844900 := by
  decide +kernel

theorem alpha_part_34_2 : alphaPart 34 2 = 146454380669796884009534152 := by
  decide +kernel

theorem alpha_part_34_3 : alphaPart 34 3 = 159605057679894407326458632 := by
  decide +kernel

theorem alpha_part_34_4 : alphaPart 34 4 = 175545847309141738119111012 := by
  decide +kernel

theorem alpha_part_34_5 : alphaPart 34 5 = 164255082233877441719268960 := by
  decide +kernel

theorem alpha_part_34_6 : alphaPart 34 6 = 194256080581494213769773876 := by
  decide +kernel

theorem alpha_part_34_7 : alphaPart 34 7 = 169916445174820858250144104 := by
  decide +kernel

theorem alpha_row_34 : alphaRow 34 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_34_0, alpha_part_34_1, alpha_part_34_2, alpha_part_34_3, alpha_part_34_4, alpha_part_34_5, alpha_part_34_6, alpha_part_34_7, alphaBound, Nat.zero_add]

theorem alpha_part_35_0 : alphaPart 35 0 = 393821964778932030173170072 := by
  decide +kernel

theorem alpha_part_35_1 : alphaPart 35 1 = 321185637489623849078507344 := by
  decide +kernel

theorem alpha_part_35_2 : alphaPart 35 2 = 484752927678514971586445028 := by
  decide +kernel

theorem alpha_part_35_3 : alphaPart 35 3 = 408204959345635573869322916 := by
  decide +kernel

theorem alpha_part_35_4 : alphaPart 35 4 = 425863891569598764379113940 := by
  decide +kernel

theorem alpha_part_35_5 : alphaPart 35 5 = 261933911401335465341955056 := by
  decide +kernel

theorem alpha_part_35_6 : alphaPart 35 6 = 368422551908772686298234028 := by
  decide +kernel

theorem alpha_part_35_7 : alphaPart 35 7 = 374073334570188771673207964 := by
  decide +kernel

theorem alpha_row_35 : alphaRow 35 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_35_0, alpha_part_35_1, alpha_part_35_2, alpha_part_35_3, alpha_part_35_4, alpha_part_35_5, alpha_part_35_6, alpha_part_35_7, alphaBound, Nat.zero_add]

theorem alpha_part_36_0 : alphaPart 36 0 = 94885683351485109631908008 := by
  decide +kernel

theorem alpha_part_36_1 : alphaPart 36 1 = 81096141919287906488155464 := by
  decide +kernel

theorem alpha_part_36_2 : alphaPart 36 2 = 77045275898719369881787928 := by
  decide +kernel

theorem alpha_part_36_3 : alphaPart 36 3 = 111445629728677480838194372 := by
  decide +kernel

theorem alpha_part_36_4 : alphaPart 36 4 = 63310295672411899542012292 := by
  decide +kernel

theorem alpha_part_36_5 : alphaPart 36 5 = 64484927796659700009491988 := by
  decide +kernel

theorem alpha_part_36_6 : alphaPart 36 6 = 99362091155990423013239076 := by
  decide +kernel

theorem alpha_part_36_7 : alphaPart 36 7 = 100628424838814713598779592 := by
  decide +kernel

theorem alpha_row_36 : alphaRow 36 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_36_0, alpha_part_36_1, alpha_part_36_2, alpha_part_36_3, alpha_part_36_4, alpha_part_36_5, alpha_part_36_6, alpha_part_36_7, alphaBound, Nat.zero_add]

theorem alpha_part_37_0 : alphaPart 37 0 = 221321587556924600242795260 := by
  decide +kernel

theorem alpha_part_37_1 : alphaPart 37 1 = 246192306723978495146982104 := by
  decide +kernel

theorem alpha_part_37_2 : alphaPart 37 2 = 238775970225433782643706876 := by
  decide +kernel

theorem alpha_part_37_3 : alphaPart 37 3 = 241503719346359148386384368 := by
  decide +kernel

theorem alpha_part_37_4 : alphaPart 37 4 = 179061133145157859481104320 := by
  decide +kernel

theorem alpha_part_37_5 : alphaPart 37 5 = 262082963551955431270359124 := by
  decide +kernel

theorem alpha_part_37_6 : alphaPart 37 6 = 270392942495598545581287612 := by
  decide +kernel

theorem alpha_part_37_7 : alphaPart 37 7 = 179517081716862932645942608 := by
  decide +kernel

theorem alpha_row_37 : alphaRow 37 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_37_0, alpha_part_37_1, alpha_part_37_2, alpha_part_37_3, alpha_part_37_4, alpha_part_37_5, alpha_part_37_6, alpha_part_37_7, alphaBound, Nat.zero_add]

theorem alpha_part_38_0 : alphaPart 38 0 = 61275236668234631439086728 := by
  decide +kernel

theorem alpha_part_38_1 : alphaPart 38 1 = 62001919373932439050181364 := by
  decide +kernel

theorem alpha_part_38_2 : alphaPart 38 2 = 38230278005968190994974016 := by
  decide +kernel

theorem alpha_part_38_3 : alphaPart 38 3 = 52656396508727155664082188 := by
  decide +kernel

theorem alpha_part_38_4 : alphaPart 38 4 = 37705400928374054753225320 := by
  decide +kernel

theorem alpha_part_38_5 : alphaPart 38 5 = 59191392297208908648069112 := by
  decide +kernel

theorem alpha_part_38_6 : alphaPart 38 6 = 81474154940177251696872976 := by
  decide +kernel

theorem alpha_part_38_7 : alphaPart 38 7 = 71268444297825921390196216 := by
  decide +kernel

theorem alpha_row_38 : alphaRow 38 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_38_0, alpha_part_38_1, alpha_part_38_2, alpha_part_38_3, alpha_part_38_4, alpha_part_38_5, alpha_part_38_6, alpha_part_38_7, alphaBound, Nat.zero_add]

theorem alpha_part_39_0 : alphaPart 39 0 = 178048153830169771738861576 := by
  decide +kernel

theorem alpha_part_39_1 : alphaPart 39 1 = 168890168375663632317877572 := by
  decide +kernel

theorem alpha_part_39_2 : alphaPart 39 2 = 243455339385653357399684760 := by
  decide +kernel

theorem alpha_part_39_3 : alphaPart 39 3 = 215246063332555824693281496 := by
  decide +kernel

theorem alpha_part_39_4 : alphaPart 39 4 = 223705071310012833558248200 := by
  decide +kernel

theorem alpha_part_39_5 : alphaPart 39 5 = 247897010861640699155029564 := by
  decide +kernel

theorem alpha_part_39_6 : alphaPart 39 6 = 258739920160661706417449600 := by
  decide +kernel

theorem alpha_part_39_7 : alphaPart 39 7 = 189857213854821204058025436 := by
  decide +kernel

theorem alpha_row_39 : alphaRow 39 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_39_0, alpha_part_39_1, alpha_part_39_2, alpha_part_39_3, alpha_part_39_4, alpha_part_39_5, alpha_part_39_6, alpha_part_39_7, alphaBound, Nat.zero_add]

theorem alpha_part_40_0 : alphaPart 40 0 = 713541690101784915761854260 := by
  decide +kernel

theorem alpha_part_40_1 : alphaPart 40 1 = 842241061242797937299746912 := by
  decide +kernel

theorem alpha_part_40_2 : alphaPart 40 2 = 1028834421590765238915180540 := by
  decide +kernel

theorem alpha_part_40_3 : alphaPart 40 3 = 1090856756544938457670510068 := by
  decide +kernel

theorem alpha_part_40_4 : alphaPart 40 4 = 1217270872061219596510842700 := by
  decide +kernel

theorem alpha_part_40_5 : alphaPart 40 5 = 1046646766093805834965375532 := by
  decide +kernel

theorem alpha_part_40_6 : alphaPart 40 6 = 718317857145203575466266772 := by
  decide +kernel

theorem alpha_part_40_7 : alphaPart 40 7 = 900449251761334648624231204 := by
  decide +kernel

theorem alpha_row_40 : alphaRow 40 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_40_0, alpha_part_40_1, alpha_part_40_2, alpha_part_40_3, alpha_part_40_4, alpha_part_40_5, alpha_part_40_6, alpha_part_40_7, alphaBound, Nat.zero_add]

theorem alpha_part_41_0 : alphaPart 41 0 = 553234717305884126383727212 := by
  decide +kernel

theorem alpha_part_41_1 : alphaPart 41 1 = 582384048152496298867712288 := by
  decide +kernel

theorem alpha_part_41_2 : alphaPart 41 2 = 472150438251400538173709956 := by
  decide +kernel

theorem alpha_part_41_3 : alphaPart 41 3 = 609375704090155706742479908 := by
  decide +kernel

theorem alpha_part_41_4 : alphaPart 41 4 = 652948585729193762819726204 := by
  decide +kernel

theorem alpha_part_41_5 : alphaPart 41 5 = 643122408645562987554786424 := by
  decide +kernel

theorem alpha_part_41_6 : alphaPart 41 6 = 485415789840520086160923336 := by
  decide +kernel

theorem alpha_part_41_7 : alphaPart 41 7 = 430817780100075094546228864 := by
  decide +kernel

theorem alpha_row_41 : alphaRow 41 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_41_0, alpha_part_41_1, alpha_part_41_2, alpha_part_41_3, alpha_part_41_4, alpha_part_41_5, alpha_part_41_6, alpha_part_41_7, alphaBound, Nat.zero_add]

theorem alpha_part_42_0 : alphaPart 42 0 = 295009622232099013937405792 := by
  decide +kernel

theorem alpha_part_42_1 : alphaPart 42 1 = 301217027863544005778369936 := by
  decide +kernel

theorem alpha_part_42_2 : alphaPart 42 2 = 363273546428869050219595400 := by
  decide +kernel

theorem alpha_part_42_3 : alphaPart 42 3 = 344164637969549984266461552 := by
  decide +kernel

theorem alpha_part_42_4 : alphaPart 42 4 = 407684420599732423224240352 := by
  decide +kernel

theorem alpha_part_42_5 : alphaPart 42 5 = 298266878095970398410897964 := by
  decide +kernel

theorem alpha_part_42_6 : alphaPart 42 6 = 297304571997187892000721420 := by
  decide +kernel

theorem alpha_part_42_7 : alphaPart 42 7 = 281528400222193188900821300 := by
  decide +kernel

theorem alpha_row_42 : alphaRow 42 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_42_0, alpha_part_42_1, alpha_part_42_2, alpha_part_42_3, alpha_part_42_4, alpha_part_42_5, alpha_part_42_6, alpha_part_42_7, alphaBound, Nat.zero_add]

theorem alpha_part_43_0 : alphaPart 43 0 = 211078385460511374679714672 := by
  decide +kernel

theorem alpha_part_43_1 : alphaPart 43 1 = 212999791023455627320440184 := by
  decide +kernel

theorem alpha_part_43_2 : alphaPart 43 2 = 172608671040248216219223896 := by
  decide +kernel

theorem alpha_part_43_3 : alphaPart 43 3 = 184775734355092380349162764 := by
  decide +kernel

theorem alpha_part_43_4 : alphaPart 43 4 = 185984560340057505677394564 := by
  decide +kernel

theorem alpha_part_43_5 : alphaPart 43 5 = 189151599347681048935614964 := by
  decide +kernel

theorem alpha_part_43_6 : alphaPart 43 6 = 193041235792918766991611404 := by
  decide +kernel

theorem alpha_part_43_7 : alphaPart 43 7 = 125926271120211856024411880 := by
  decide +kernel

theorem alpha_row_43 : alphaRow 43 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_43_0, alpha_part_43_1, alpha_part_43_2, alpha_part_43_3, alpha_part_43_4, alpha_part_43_5, alpha_part_43_6, alpha_part_43_7, alphaBound, Nat.zero_add]

theorem alpha_part_44_0 : alphaPart 44 0 = 37390928629263884978861424 := by
  decide +kernel

theorem alpha_part_44_1 : alphaPart 44 1 = 27217962541399239795856424 := by
  decide +kernel

theorem alpha_part_44_2 : alphaPart 44 2 = 32066844384131498664477804 := by
  decide +kernel

theorem alpha_part_44_3 : alphaPart 44 3 = 27329686177059611242976920 := by
  decide +kernel

theorem alpha_part_44_4 : alphaPart 44 4 = 35885038371380017573144468 := by
  decide +kernel

theorem alpha_part_44_5 : alphaPart 44 5 = 33981910898094637367502400 := by
  decide +kernel

theorem alpha_part_44_6 : alphaPart 44 6 = 28501417353597314243193248 := by
  decide +kernel

theorem alpha_part_44_7 : alphaPart 44 7 = 33150563626989955986141692 := by
  decide +kernel

theorem alpha_row_44 : alphaRow 44 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_44_0, alpha_part_44_1, alpha_part_44_2, alpha_part_44_3, alpha_part_44_4, alpha_part_44_5, alpha_part_44_6, alpha_part_44_7, alphaBound, Nat.zero_add]

theorem alpha_part_45_0 : alphaPart 45 0 = 14735390482848518363201672 := by
  decide +kernel

theorem alpha_part_45_1 : alphaPart 45 1 = 16423962629233906905885296 := by
  decide +kernel

theorem alpha_part_45_2 : alphaPart 45 2 = 24494735733671690051395360 := by
  decide +kernel

theorem alpha_part_45_3 : alphaPart 45 3 = 30200462440304554180242092 := by
  decide +kernel

theorem alpha_part_45_4 : alphaPart 45 4 = 28920514972419028550310208 := by
  decide +kernel

theorem alpha_part_45_5 : alphaPart 45 5 = 31573346634656845049214864 := by
  decide +kernel

theorem alpha_part_45_6 : alphaPart 45 6 = 24603410703864651128713492 := by
  decide +kernel

theorem alpha_part_45_7 : alphaPart 45 7 = 20638137006197337184822900 := by
  decide +kernel

theorem alpha_row_45 : alphaRow 45 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_45_0, alpha_part_45_1, alpha_part_45_2, alpha_part_45_3, alpha_part_45_4, alpha_part_45_5, alpha_part_45_6, alpha_part_45_7, alphaBound, Nat.zero_add]

theorem alpha_part_46_0 : alphaPart 46 0 = 34755598875069757788925956 := by
  decide +kernel

theorem alpha_part_46_1 : alphaPart 46 1 = 34016783244951486403293972 := by
  decide +kernel

theorem alpha_part_46_2 : alphaPart 46 2 = 27444575627933903567012964 := by
  decide +kernel

theorem alpha_part_46_3 : alphaPart 46 3 = 29326884023662798382494392 := by
  decide +kernel

theorem alpha_part_46_4 : alphaPart 46 4 = 33889682335544630856525184 := by
  decide +kernel

theorem alpha_part_46_5 : alphaPart 46 5 = 33079751904843918187410448 := by
  decide +kernel

theorem alpha_part_46_6 : alphaPart 46 6 = 32519625493383702362617840 := by
  decide +kernel

theorem alpha_part_46_7 : alphaPart 46 7 = 30486228749667566586490120 := by
  decide +kernel

theorem alpha_row_46 : alphaRow 46 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_46_0, alpha_part_46_1, alpha_part_46_2, alpha_part_46_3, alpha_part_46_4, alpha_part_46_5, alpha_part_46_6, alpha_part_46_7, alphaBound, Nat.zero_add]

theorem alpha_part_47_0 : alphaPart 47 0 = 17547367154498367535243748 := by
  decide +kernel

theorem alpha_part_47_1 : alphaPart 47 1 = 15692299243808656980536592 := by
  decide +kernel

theorem alpha_part_47_2 : alphaPart 47 2 = 22631344222193890955752832 := by
  decide +kernel

theorem alpha_part_47_3 : alphaPart 47 3 = 20165863014562811390926560 := by
  decide +kernel

theorem alpha_part_47_4 : alphaPart 47 4 = 18565176702497313578699740 := by
  decide +kernel

theorem alpha_part_47_5 : alphaPart 47 5 = 27787919654483580373588552 := by
  decide +kernel

theorem alpha_part_47_6 : alphaPart 47 6 = 19883486502263693671433128 := by
  decide +kernel

theorem alpha_part_47_7 : alphaPart 47 7 = 21047872798420452060439908 := by
  decide +kernel

theorem alpha_row_47 : alphaRow 47 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_47_0, alpha_part_47_1, alpha_part_47_2, alpha_part_47_3, alpha_part_47_4, alpha_part_47_5, alpha_part_47_6, alpha_part_47_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
