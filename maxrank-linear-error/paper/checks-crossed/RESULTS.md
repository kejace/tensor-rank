# Independent check of the c = 7/3 construction (sharp-on-attack4/5)

`indep73.py` (written from the report text, without the run's code): exact integer zero sum,
and rank mod p = 2147483629 of every cell's differential, using only cell-supported columns.
Run on 30 Dec 2026. All ALL OK:

| n | m | boundary | length |
|---|---|---|---|
| 12 | 1 | - | 76 |
| 24 | 2 | - | 248 |
| 36 | 3 | - | 516 |
| 15 | 1 | 3 | 226 |
| 17 | 1 | 5 | 426 |
| 19 | 1 | 7 | 706 |
| 20 | 1 | 3,5 | 636 |
| 22 | 1 | 5,5 | 876 |
| 22 | 1 | 3,7 | 940 |
| 27 | 2 | 3 | 422 |
| 31 | 2 | 7 | 934 |
| 34 | 2 | 5,5 | 1128 |
| 31 | 1 | 3,3,3,5,5 | 1794 |

Length = 48m^2+8Hm+28m+8Q+2H^2+12H in every case with m >= 1. For m = 0 the
formula overcounts (no boundary cancellation terms exist); irrelevant, since those n are small.
The run's own determinant verifier (verify12.py) reproduced d12_full_G; the rest was still running.
