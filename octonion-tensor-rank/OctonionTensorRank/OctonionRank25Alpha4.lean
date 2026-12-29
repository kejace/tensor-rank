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

theorem alpha_part_64_0 : alphaPart 64 0 = 51012205373908326773274176 := by
  decide +kernel

theorem alpha_part_64_1 : alphaPart 64 1 = 50401570655277325634474516 := by
  decide +kernel

theorem alpha_part_64_2 : alphaPart 64 2 = 69569334195440198610534740 := by
  decide +kernel

theorem alpha_part_64_3 : alphaPart 64 3 = 39657224018901782222523788 := by
  decide +kernel

theorem alpha_part_64_4 : alphaPart 64 4 = 64421869626984013779444480 := by
  decide +kernel

theorem alpha_part_64_5 : alphaPart 64 5 = 47921770985690931780094300 := by
  decide +kernel

theorem alpha_part_64_6 : alphaPart 64 6 = 63461380822922743954489312 := by
  decide +kernel

theorem alpha_part_64_7 : alphaPart 64 7 = 55876398505868171423781208 := by
  decide +kernel

theorem alpha_row_64 : alphaRow 64 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_64_0, alpha_part_64_1, alpha_part_64_2, alpha_part_64_3, alpha_part_64_4, alpha_part_64_5, alpha_part_64_6, alpha_part_64_7, alphaBound, Nat.zero_add]

theorem alpha_part_65_0 : alphaPart 65 0 = 108864237130883406521907500 := by
  decide +kernel

theorem alpha_part_65_1 : alphaPart 65 1 = 66095376394876100395277072 := by
  decide +kernel

theorem alpha_part_65_2 : alphaPart 65 2 = 94539270856035490933484808 := by
  decide +kernel

theorem alpha_part_65_3 : alphaPart 65 3 = 113522646371241689632424432 := by
  decide +kernel

theorem alpha_part_65_4 : alphaPart 65 4 = 80706095260309774882370448 := by
  decide +kernel

theorem alpha_part_65_5 : alphaPart 65 5 = 71771396336957112370580320 := by
  decide +kernel

theorem alpha_part_65_6 : alphaPart 65 6 = 88596066858526887251159336 := by
  decide +kernel

theorem alpha_part_65_7 : alphaPart 65 7 = 74704067756350410453149244 := by
  decide +kernel

theorem alpha_row_65 : alphaRow 65 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_65_0, alpha_part_65_1, alpha_part_65_2, alpha_part_65_3, alpha_part_65_4, alpha_part_65_5, alpha_part_65_6, alpha_part_65_7, alphaBound, Nat.zero_add]

theorem alpha_part_66_0 : alphaPart 66 0 = 86138652755147523200658832 := by
  decide +kernel

theorem alpha_part_66_1 : alphaPart 66 1 = 77928590286917006203588168 := by
  decide +kernel

theorem alpha_part_66_2 : alphaPart 66 2 = 112953268972861499933880204 := by
  decide +kernel

theorem alpha_part_66_3 : alphaPart 66 3 = 88843779953619945658984544 := by
  decide +kernel

theorem alpha_part_66_4 : alphaPart 66 4 = 112586930221208035950120144 := by
  decide +kernel

theorem alpha_part_66_5 : alphaPart 66 5 = 70337309165588378009713448 := by
  decide +kernel

theorem alpha_part_66_6 : alphaPart 66 6 = 106749611888369715920675904 := by
  decide +kernel

theorem alpha_part_66_7 : alphaPart 66 7 = 71270108761323335476663124 := by
  decide +kernel

theorem alpha_row_66 : alphaRow 66 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_66_0, alpha_part_66_1, alpha_part_66_2, alpha_part_66_3, alpha_part_66_4, alpha_part_66_5, alpha_part_66_6, alpha_part_66_7, alphaBound, Nat.zero_add]

theorem alpha_part_67_0 : alphaPart 67 0 = 157759771310843128067636384 := by
  decide +kernel

theorem alpha_part_67_1 : alphaPart 67 1 = 122631754846438589580368344 := by
  decide +kernel

theorem alpha_part_67_2 : alphaPart 67 2 = 161381381340344146711015416 := by
  decide +kernel

theorem alpha_part_67_3 : alphaPart 67 3 = 150573537278893588258999864 := by
  decide +kernel

theorem alpha_part_67_4 : alphaPart 67 4 = 153364140626019224805667252 := by
  decide +kernel

theorem alpha_part_67_5 : alphaPart 67 5 = 138164083227853660738130808 := by
  decide +kernel

theorem alpha_part_67_6 : alphaPart 67 6 = 152000070254427456172250096 := by
  decide +kernel

theorem alpha_part_67_7 : alphaPart 67 7 = 130983295222526231301498848 := by
  decide +kernel

theorem alpha_row_67 : alphaRow 67 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_67_0, alpha_part_67_1, alpha_part_67_2, alpha_part_67_3, alpha_part_67_4, alpha_part_67_5, alpha_part_67_6, alpha_part_67_7, alphaBound, Nat.zero_add]

theorem alpha_part_68_0 : alphaPart 68 0 = 316955580331601480269301408 := by
  decide +kernel

theorem alpha_part_68_1 : alphaPart 68 1 = 311073182847106497382267840 := by
  decide +kernel

theorem alpha_part_68_2 : alphaPart 68 2 = 335900394844354093491386248 := by
  decide +kernel

theorem alpha_part_68_3 : alphaPart 68 3 = 399213097237785629983798236 := by
  decide +kernel

theorem alpha_part_68_4 : alphaPart 68 4 = 388706748744313722690600372 := by
  decide +kernel

theorem alpha_part_68_5 : alphaPart 68 5 = 358032795411177374077563000 := by
  decide +kernel

theorem alpha_part_68_6 : alphaPart 68 6 = 316357375658912199626038568 := by
  decide +kernel

theorem alpha_part_68_7 : alphaPart 68 7 = 379577461044584451716332564 := by
  decide +kernel

theorem alpha_row_68 : alphaRow 68 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_68_0, alpha_part_68_1, alpha_part_68_2, alpha_part_68_3, alpha_part_68_4, alpha_part_68_5, alpha_part_68_6, alpha_part_68_7, alphaBound, Nat.zero_add]

theorem alpha_part_69_0 : alphaPart 69 0 = 167501624562463666995053360 := by
  decide +kernel

theorem alpha_part_69_1 : alphaPart 69 1 = 173255556980499933214938048 := by
  decide +kernel

theorem alpha_part_69_2 : alphaPart 69 2 = 190163155779282145633523768 := by
  decide +kernel

theorem alpha_part_69_3 : alphaPart 69 3 = 205156263169565035896407140 := by
  decide +kernel

theorem alpha_part_69_4 : alphaPart 69 4 = 220814022417921659285352868 := by
  decide +kernel

theorem alpha_part_69_5 : alphaPart 69 5 = 181692547722488448651015456 := by
  decide +kernel

theorem alpha_part_69_6 : alphaPart 69 6 = 153462138310436600136120416 := by
  decide +kernel

theorem alpha_part_69_7 : alphaPart 69 7 = 185006231771685680560846696 := by
  decide +kernel

theorem alpha_row_69 : alphaRow 69 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_69_0, alpha_part_69_1, alpha_part_69_2, alpha_part_69_3, alpha_part_69_4, alpha_part_69_5, alpha_part_69_6, alpha_part_69_7, alphaBound, Nat.zero_add]

theorem alpha_part_70_0 : alphaPart 70 0 = 189083664464631908260410508 := by
  decide +kernel

theorem alpha_part_70_1 : alphaPart 70 1 = 198871959940388620315941112 := by
  decide +kernel

theorem alpha_part_70_2 : alphaPart 70 2 = 153242587865820203147002592 := by
  decide +kernel

theorem alpha_part_70_3 : alphaPart 70 3 = 154754136524240948966655164 := by
  decide +kernel

theorem alpha_part_70_4 : alphaPart 70 4 = 197010556011725170537122184 := by
  decide +kernel

theorem alpha_part_70_5 : alphaPart 70 5 = 225416242616421726656983100 := by
  decide +kernel

theorem alpha_part_70_6 : alphaPart 70 6 = 178604976523670127970541368 := by
  decide +kernel

theorem alpha_part_70_7 : alphaPart 70 7 = 159920892767533524765420692 := by
  decide +kernel

theorem alpha_row_70 : alphaRow 70 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_70_0, alpha_part_70_1, alpha_part_70_2, alpha_part_70_3, alpha_part_70_4, alpha_part_70_5, alpha_part_70_6, alpha_part_70_7, alphaBound, Nat.zero_add]

theorem alpha_part_71_0 : alphaPart 71 0 = 84468613060550880917127416 := by
  decide +kernel

theorem alpha_part_71_1 : alphaPart 71 1 = 88838725901191762712956912 := by
  decide +kernel

theorem alpha_part_71_2 : alphaPart 71 2 = 74965567183565585347032584 := by
  decide +kernel

theorem alpha_part_71_3 : alphaPart 71 3 = 64127146043627558873358852 := by
  decide +kernel

theorem alpha_part_71_4 : alphaPart 71 4 = 85457069696023031686704776 := by
  decide +kernel

theorem alpha_part_71_5 : alphaPart 71 5 = 98960505305037817324194156 := by
  decide +kernel

theorem alpha_part_71_6 : alphaPart 71 6 = 87773988773081848533695208 := by
  decide +kernel

theorem alpha_part_71_7 : alphaPart 71 7 = 67898353072386008409411324 := by
  decide +kernel

theorem alpha_row_71 : alphaRow 71 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_71_0, alpha_part_71_1, alpha_part_71_2, alpha_part_71_3, alpha_part_71_4, alpha_part_71_5, alpha_part_71_6, alpha_part_71_7, alphaBound, Nat.zero_add]

theorem alpha_part_72_0 : alphaPart 72 0 = 193942407818548888814173152 := by
  decide +kernel

theorem alpha_part_72_1 : alphaPart 72 1 = 200517247918110023238731276 := by
  decide +kernel

theorem alpha_part_72_2 : alphaPart 72 2 = 231801436241843643026864616 := by
  decide +kernel

theorem alpha_part_72_3 : alphaPart 72 3 = 217746490398279171186561276 := by
  decide +kernel

theorem alpha_part_72_4 : alphaPart 72 4 = 184479733688525399442499660 := by
  decide +kernel

theorem alpha_part_72_5 : alphaPart 72 5 = 163884824459190585752172864 := by
  decide +kernel

theorem alpha_part_72_6 : alphaPart 72 6 = 154936545179774807265656956 := by
  decide +kernel

theorem alpha_part_72_7 : alphaPart 72 7 = 223892340610066021587510564 := by
  decide +kernel

theorem alpha_row_72 : alphaRow 72 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_72_0, alpha_part_72_1, alpha_part_72_2, alpha_part_72_3, alpha_part_72_4, alpha_part_72_5, alpha_part_72_6, alpha_part_72_7, alphaBound, Nat.zero_add]

theorem alpha_part_73_0 : alphaPart 73 0 = 480125856957322946167502580 := by
  decide +kernel

theorem alpha_part_73_1 : alphaPart 73 1 = 506419598105342426462956824 := by
  decide +kernel

theorem alpha_part_73_2 : alphaPart 73 2 = 595373398387258207062806788 := by
  decide +kernel

theorem alpha_part_73_3 : alphaPart 73 3 = 468357800401984764079075136 := by
  decide +kernel

theorem alpha_part_73_4 : alphaPart 73 4 = 458305888681905897955972660 := by
  decide +kernel

theorem alpha_part_73_5 : alphaPart 73 5 = 444347524659356219789323908 := by
  decide +kernel

theorem alpha_part_73_6 : alphaPart 73 6 = 500610327389687169616010628 := by
  decide +kernel

theorem alpha_part_73_7 : alphaPart 73 7 = 413195388903416496271323800 := by
  decide +kernel

theorem alpha_row_73 : alphaRow 73 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_73_0, alpha_part_73_1, alpha_part_73_2, alpha_part_73_3, alpha_part_73_4, alpha_part_73_5, alpha_part_73_6, alpha_part_73_7, alphaBound, Nat.zero_add]

theorem alpha_part_74_0 : alphaPart 74 0 = 72537016434402506449033788 := by
  decide +kernel

theorem alpha_part_74_1 : alphaPart 74 1 = 65471826672382950351921148 := by
  decide +kernel

theorem alpha_part_74_2 : alphaPart 74 2 = 81731914854957403647461880 := by
  decide +kernel

theorem alpha_part_74_3 : alphaPart 74 3 = 74615426254104739180938640 := by
  decide +kernel

theorem alpha_part_74_4 : alphaPart 74 4 = 83199156104236590922514884 := by
  decide +kernel

theorem alpha_part_74_5 : alphaPart 74 5 = 57045611773931046452612224 := by
  decide +kernel

theorem alpha_part_74_6 : alphaPart 74 6 = 39963005858773579398082524 := by
  decide +kernel

theorem alpha_part_74_7 : alphaPart 74 7 = 69626350943874379860296464 := by
  decide +kernel

theorem alpha_row_74 : alphaRow 74 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_74_0, alpha_part_74_1, alpha_part_74_2, alpha_part_74_3, alpha_part_74_4, alpha_part_74_5, alpha_part_74_6, alpha_part_74_7, alphaBound, Nat.zero_add]

theorem alpha_part_75_0 : alphaPart 75 0 = 128224548740257292974867240 := by
  decide +kernel

theorem alpha_part_75_1 : alphaPart 75 1 = 176780857673605553718839932 := by
  decide +kernel

theorem alpha_part_75_2 : alphaPart 75 2 = 182842479375968718132911364 := by
  decide +kernel

theorem alpha_part_75_3 : alphaPart 75 3 = 154888728012839334073662528 := by
  decide +kernel

theorem alpha_part_75_4 : alphaPart 75 4 = 144099430229392912494799444 := by
  decide +kernel

theorem alpha_part_75_5 : alphaPart 75 5 = 123350792358641878925852324 := by
  decide +kernel

theorem alpha_part_75_6 : alphaPart 75 6 = 124115201132937000710023336 := by
  decide +kernel

theorem alpha_part_75_7 : alphaPart 75 7 = 113865547879105287118988144 := by
  decide +kernel

theorem alpha_row_75 : alphaRow 75 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_75_0, alpha_part_75_1, alpha_part_75_2, alpha_part_75_3, alpha_part_75_4, alpha_part_75_5, alpha_part_75_6, alpha_part_75_7, alphaBound, Nat.zero_add]

theorem alpha_part_76_0 : alphaPart 76 0 = 38940954584774590882607584 := by
  decide +kernel

theorem alpha_part_76_1 : alphaPart 76 1 = 27499579692910470709621136 := by
  decide +kernel

theorem alpha_part_76_2 : alphaPart 76 2 = 28663043460839056141829168 := by
  decide +kernel

theorem alpha_part_76_3 : alphaPart 76 3 = 38860248863723842189552288 := by
  decide +kernel

theorem alpha_part_76_4 : alphaPart 76 4 = 49111210956655901880996484 := by
  decide +kernel

theorem alpha_part_76_5 : alphaPart 76 5 = 34295525464440792048862308 := by
  decide +kernel

theorem alpha_part_76_6 : alphaPart 76 6 = 27073219188285727763970836 := by
  decide +kernel

theorem alpha_part_76_7 : alphaPart 76 7 = 20876628040961446593197032 := by
  decide +kernel

theorem alpha_row_76 : alphaRow 76 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_76_0, alpha_part_76_1, alpha_part_76_2, alpha_part_76_3, alpha_part_76_4, alpha_part_76_5, alpha_part_76_6, alpha_part_76_7, alphaBound, Nat.zero_add]

theorem alpha_part_77_0 : alphaPart 77 0 = 78186953027687208255656308 := by
  decide +kernel

theorem alpha_part_77_1 : alphaPart 77 1 = 56970812678575092949122968 := by
  decide +kernel

theorem alpha_part_77_2 : alphaPart 77 2 = 52022679424912138395774516 := by
  decide +kernel

theorem alpha_part_77_3 : alphaPart 77 3 = 72891390326342426870357464 := by
  decide +kernel

theorem alpha_part_77_4 : alphaPart 77 4 = 83146391613722908468219980 := by
  decide +kernel

theorem alpha_part_77_5 : alphaPart 77 5 = 63877358819303196567481596 := by
  decide +kernel

theorem alpha_part_77_6 : alphaPart 77 6 = 34705922679741469946760280 := by
  decide +kernel

theorem alpha_part_77_7 : alphaPart 77 7 = 62854630410914726816472352 := by
  decide +kernel

theorem alpha_row_77 : alphaRow 77 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_77_0, alpha_part_77_1, alpha_part_77_2, alpha_part_77_3, alpha_part_77_4, alpha_part_77_5, alpha_part_77_6, alpha_part_77_7, alphaBound, Nat.zero_add]

theorem alpha_part_78_0 : alphaPart 78 0 = 26212627726413557266629536 := by
  decide +kernel

theorem alpha_part_78_1 : alphaPart 78 1 = 33514459442139447399566208 := by
  decide +kernel

theorem alpha_part_78_2 : alphaPart 78 2 = 36202899326186041088985624 := by
  decide +kernel

theorem alpha_part_78_3 : alphaPart 78 3 = 34212540020532739392918540 := by
  decide +kernel

theorem alpha_part_78_4 : alphaPart 78 4 = 26621841020011033131477776 := by
  decide +kernel

theorem alpha_part_78_5 : alphaPart 78 5 = 31320454393487468965621520 := by
  decide +kernel

theorem alpha_part_78_6 : alphaPart 78 6 = 24229825260510107287499000 := by
  decide +kernel

theorem alpha_part_78_7 : alphaPart 78 7 = 28106759184054373352799272 := by
  decide +kernel

theorem alpha_row_78 : alphaRow 78 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_78_0, alpha_part_78_1, alpha_part_78_2, alpha_part_78_3, alpha_part_78_4, alpha_part_78_5, alpha_part_78_6, alpha_part_78_7, alphaBound, Nat.zero_add]

theorem alpha_part_79_0 : alphaPart 79 0 = 55399739065468300829968564 := by
  decide +kernel

theorem alpha_part_79_1 : alphaPart 79 1 = 83810334777172423600060172 := by
  decide +kernel

theorem alpha_part_79_2 : alphaPart 79 2 = 80129165520876250677101552 := by
  decide +kernel

theorem alpha_part_79_3 : alphaPart 79 3 = 69970952277144123533580032 := by
  decide +kernel

theorem alpha_part_79_4 : alphaPart 79 4 = 72163744941240648532445772 := by
  decide +kernel

theorem alpha_part_79_5 : alphaPart 79 5 = 58902647557958315145103584 := by
  decide +kernel

theorem alpha_part_79_6 : alphaPart 79 6 = 61452643519286188960249876 := by
  decide +kernel

theorem alpha_part_79_7 : alphaPart 79 7 = 67472755311673622824620164 := by
  decide +kernel

theorem alpha_row_79 : alphaRow 79 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_79_0, alpha_part_79_1, alpha_part_79_2, alpha_part_79_3, alpha_part_79_4, alpha_part_79_5, alpha_part_79_6, alpha_part_79_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
