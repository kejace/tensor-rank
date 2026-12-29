module

public import OctonionTensorRank.QuaternionDirectSum15Lookup0
public import OctonionTensorRank.QuaternionDirectSum15Lookup1
public import OctonionTensorRank.QuaternionDirectSum15Lookup2
public import OctonionTensorRank.QuaternionDirectSum15Lookup3
public import OctonionTensorRank.QuaternionDirectSum15Lookup4

import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate

set_option Elab.async false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Select a right-inverse row without constructing the complete nested array. -/
def rAt (p q : Nat) : Int :=
  if p < 180 then
    if p < 90 then
      if p < 45 then
        if p < 22 then
          if p < 11 then
            if p < 5 then
              if p < 2 then
                if p < 1 then
                  fastRow0 q
                else
                  fastRow1 q
              else
                if p < 3 then
                  fastRow2 q
                else
                  if p < 4 then
                    fastRow3 q
                  else
                    fastRow4 q
            else
              if p < 8 then
                if p < 6 then
                  fastRow5 q
                else
                  if p < 7 then
                    fastRow6 q
                  else
                    fastRow7 q
              else
                if p < 9 then
                  fastRow8 q
                else
                  if p < 10 then
                    fastRow9 q
                  else
                    fastRow10 q
          else
            if p < 16 then
              if p < 13 then
                if p < 12 then
                  fastRow11 q
                else
                  fastRow12 q
              else
                if p < 14 then
                  fastRow13 q
                else
                  if p < 15 then
                    fastRow14 q
                  else
                    fastRow15 q
            else
              if p < 19 then
                if p < 17 then
                  fastRow16 q
                else
                  if p < 18 then
                    fastRow17 q
                  else
                    fastRow18 q
              else
                if p < 20 then
                  fastRow19 q
                else
                  if p < 21 then
                    fastRow20 q
                  else
                    fastRow21 q
        else
          if p < 33 then
            if p < 27 then
              if p < 24 then
                if p < 23 then
                  fastRow22 q
                else
                  fastRow23 q
              else
                if p < 25 then
                  fastRow24 q
                else
                  if p < 26 then
                    fastRow25 q
                  else
                    fastRow26 q
            else
              if p < 30 then
                if p < 28 then
                  fastRow27 q
                else
                  if p < 29 then
                    fastRow28 q
                  else
                    fastRow29 q
              else
                if p < 31 then
                  fastRow30 q
                else
                  if p < 32 then
                    fastRow31 q
                  else
                    fastRow32 q
          else
            if p < 39 then
              if p < 36 then
                if p < 34 then
                  fastRow33 q
                else
                  if p < 35 then
                    fastRow34 q
                  else
                    fastRow35 q
              else
                if p < 37 then
                  fastRow36 q
                else
                  if p < 38 then
                    fastRow37 q
                  else
                    fastRow38 q
            else
              if p < 42 then
                if p < 40 then
                  fastRow39 q
                else
                  if p < 41 then
                    fastRow40 q
                  else
                    fastRow41 q
              else
                if p < 43 then
                  fastRow42 q
                else
                  if p < 44 then
                    fastRow43 q
                  else
                    fastRow44 q
      else
        if p < 67 then
          if p < 56 then
            if p < 50 then
              if p < 47 then
                if p < 46 then
                  fastRow45 q
                else
                  fastRow46 q
              else
                if p < 48 then
                  fastRow47 q
                else
                  if p < 49 then
                    fastRow48 q
                  else
                    fastRow49 q
            else
              if p < 53 then
                if p < 51 then
                  fastRow50 q
                else
                  if p < 52 then
                    fastRow51 q
                  else
                    fastRow52 q
              else
                if p < 54 then
                  fastRow53 q
                else
                  if p < 55 then
                    fastRow54 q
                  else
                    fastRow55 q
          else
            if p < 61 then
              if p < 58 then
                if p < 57 then
                  fastRow56 q
                else
                  fastRow57 q
              else
                if p < 59 then
                  fastRow58 q
                else
                  if p < 60 then
                    fastRow59 q
                  else
                    fastRow60 q
            else
              if p < 64 then
                if p < 62 then
                  fastRow61 q
                else
                  if p < 63 then
                    fastRow62 q
                  else
                    fastRow63 q
              else
                if p < 65 then
                  fastRow64 q
                else
                  if p < 66 then
                    fastRow65 q
                  else
                    fastRow66 q
        else
          if p < 78 then
            if p < 72 then
              if p < 69 then
                if p < 68 then
                  fastRow67 q
                else
                  fastRow68 q
              else
                if p < 70 then
                  fastRow69 q
                else
                  if p < 71 then
                    fastRow70 q
                  else
                    fastRow71 q
            else
              if p < 75 then
                if p < 73 then
                  fastRow72 q
                else
                  if p < 74 then
                    fastRow73 q
                  else
                    fastRow74 q
              else
                if p < 76 then
                  fastRow75 q
                else
                  if p < 77 then
                    fastRow76 q
                  else
                    fastRow77 q
          else
            if p < 84 then
              if p < 81 then
                if p < 79 then
                  fastRow78 q
                else
                  if p < 80 then
                    fastRow79 q
                  else
                    fastRow80 q
              else
                if p < 82 then
                  fastRow81 q
                else
                  if p < 83 then
                    fastRow82 q
                  else
                    fastRow83 q
            else
              if p < 87 then
                if p < 85 then
                  fastRow84 q
                else
                  if p < 86 then
                    fastRow85 q
                  else
                    fastRow86 q
              else
                if p < 88 then
                  fastRow87 q
                else
                  if p < 89 then
                    fastRow88 q
                  else
                    fastRow89 q
    else
      if p < 135 then
        if p < 112 then
          if p < 101 then
            if p < 95 then
              if p < 92 then
                if p < 91 then
                  fastRow90 q
                else
                  fastRow91 q
              else
                if p < 93 then
                  fastRow92 q
                else
                  if p < 94 then
                    fastRow93 q
                  else
                    fastRow94 q
            else
              if p < 98 then
                if p < 96 then
                  fastRow95 q
                else
                  if p < 97 then
                    fastRow96 q
                  else
                    fastRow97 q
              else
                if p < 99 then
                  fastRow98 q
                else
                  if p < 100 then
                    fastRow99 q
                  else
                    fastRow100 q
          else
            if p < 106 then
              if p < 103 then
                if p < 102 then
                  fastRow101 q
                else
                  fastRow102 q
              else
                if p < 104 then
                  fastRow103 q
                else
                  if p < 105 then
                    fastRow104 q
                  else
                    fastRow105 q
            else
              if p < 109 then
                if p < 107 then
                  fastRow106 q
                else
                  if p < 108 then
                    fastRow107 q
                  else
                    fastRow108 q
              else
                if p < 110 then
                  fastRow109 q
                else
                  if p < 111 then
                    fastRow110 q
                  else
                    fastRow111 q
        else
          if p < 123 then
            if p < 117 then
              if p < 114 then
                if p < 113 then
                  fastRow112 q
                else
                  fastRow113 q
              else
                if p < 115 then
                  fastRow114 q
                else
                  if p < 116 then
                    fastRow115 q
                  else
                    fastRow116 q
            else
              if p < 120 then
                if p < 118 then
                  fastRow117 q
                else
                  if p < 119 then
                    fastRow118 q
                  else
                    fastRow119 q
              else
                if p < 121 then
                  fastRow120 q
                else
                  if p < 122 then
                    fastRow121 q
                  else
                    fastRow122 q
          else
            if p < 129 then
              if p < 126 then
                if p < 124 then
                  fastRow123 q
                else
                  if p < 125 then
                    fastRow124 q
                  else
                    fastRow125 q
              else
                if p < 127 then
                  fastRow126 q
                else
                  if p < 128 then
                    fastRow127 q
                  else
                    fastRow128 q
            else
              if p < 132 then
                if p < 130 then
                  fastRow129 q
                else
                  if p < 131 then
                    fastRow130 q
                  else
                    fastRow131 q
              else
                if p < 133 then
                  fastRow132 q
                else
                  if p < 134 then
                    fastRow133 q
                  else
                    fastRow134 q
      else
        if p < 157 then
          if p < 146 then
            if p < 140 then
              if p < 137 then
                if p < 136 then
                  fastRow135 q
                else
                  fastRow136 q
              else
                if p < 138 then
                  fastRow137 q
                else
                  if p < 139 then
                    fastRow138 q
                  else
                    fastRow139 q
            else
              if p < 143 then
                if p < 141 then
                  fastRow140 q
                else
                  if p < 142 then
                    fastRow141 q
                  else
                    fastRow142 q
              else
                if p < 144 then
                  fastRow143 q
                else
                  if p < 145 then
                    fastRow144 q
                  else
                    fastRow145 q
          else
            if p < 151 then
              if p < 148 then
                if p < 147 then
                  fastRow146 q
                else
                  fastRow147 q
              else
                if p < 149 then
                  fastRow148 q
                else
                  if p < 150 then
                    fastRow149 q
                  else
                    fastRow150 q
            else
              if p < 154 then
                if p < 152 then
                  fastRow151 q
                else
                  if p < 153 then
                    fastRow152 q
                  else
                    fastRow153 q
              else
                if p < 155 then
                  fastRow154 q
                else
                  if p < 156 then
                    fastRow155 q
                  else
                    fastRow156 q
        else
          if p < 168 then
            if p < 162 then
              if p < 159 then
                if p < 158 then
                  fastRow157 q
                else
                  fastRow158 q
              else
                if p < 160 then
                  fastRow159 q
                else
                  if p < 161 then
                    fastRow160 q
                  else
                    fastRow161 q
            else
              if p < 165 then
                if p < 163 then
                  fastRow162 q
                else
                  if p < 164 then
                    fastRow163 q
                  else
                    fastRow164 q
              else
                if p < 166 then
                  fastRow165 q
                else
                  if p < 167 then
                    fastRow166 q
                  else
                    fastRow167 q
          else
            if p < 174 then
              if p < 171 then
                if p < 169 then
                  fastRow168 q
                else
                  if p < 170 then
                    fastRow169 q
                  else
                    fastRow170 q
              else
                if p < 172 then
                  fastRow171 q
                else
                  if p < 173 then
                    fastRow172 q
                  else
                    fastRow173 q
            else
              if p < 177 then
                if p < 175 then
                  fastRow174 q
                else
                  if p < 176 then
                    fastRow175 q
                  else
                    fastRow176 q
              else
                if p < 178 then
                  fastRow177 q
                else
                  if p < 179 then
                    fastRow178 q
                  else
                    fastRow179 q
  else 0

/-- The direct row selector agrees with the supplied nested array. -/
theorem rAt_eq (p : Fin 180) (q : Nat) : rAt p.val q = (rInt[p.val]!)[q]! := by
  fin_cases p
  · exact fastRow0_eq q
  · exact fastRow1_eq q
  · exact fastRow2_eq q
  · exact fastRow3_eq q
  · exact fastRow4_eq q
  · exact fastRow5_eq q
  · exact fastRow6_eq q
  · exact fastRow7_eq q
  · exact fastRow8_eq q
  · exact fastRow9_eq q
  · exact fastRow10_eq q
  · exact fastRow11_eq q
  · exact fastRow12_eq q
  · exact fastRow13_eq q
  · exact fastRow14_eq q
  · exact fastRow15_eq q
  · exact fastRow16_eq q
  · exact fastRow17_eq q
  · exact fastRow18_eq q
  · exact fastRow19_eq q
  · exact fastRow20_eq q
  · exact fastRow21_eq q
  · exact fastRow22_eq q
  · exact fastRow23_eq q
  · exact fastRow24_eq q
  · exact fastRow25_eq q
  · exact fastRow26_eq q
  · exact fastRow27_eq q
  · exact fastRow28_eq q
  · exact fastRow29_eq q
  · exact fastRow30_eq q
  · exact fastRow31_eq q
  · exact fastRow32_eq q
  · exact fastRow33_eq q
  · exact fastRow34_eq q
  · exact fastRow35_eq q
  · exact fastRow36_eq q
  · exact fastRow37_eq q
  · exact fastRow38_eq q
  · exact fastRow39_eq q
  · exact fastRow40_eq q
  · exact fastRow41_eq q
  · exact fastRow42_eq q
  · exact fastRow43_eq q
  · exact fastRow44_eq q
  · exact fastRow45_eq q
  · exact fastRow46_eq q
  · exact fastRow47_eq q
  · exact fastRow48_eq q
  · exact fastRow49_eq q
  · exact fastRow50_eq q
  · exact fastRow51_eq q
  · exact fastRow52_eq q
  · exact fastRow53_eq q
  · exact fastRow54_eq q
  · exact fastRow55_eq q
  · exact fastRow56_eq q
  · exact fastRow57_eq q
  · exact fastRow58_eq q
  · exact fastRow59_eq q
  · exact fastRow60_eq q
  · exact fastRow61_eq q
  · exact fastRow62_eq q
  · exact fastRow63_eq q
  · exact fastRow64_eq q
  · exact fastRow65_eq q
  · exact fastRow66_eq q
  · exact fastRow67_eq q
  · exact fastRow68_eq q
  · exact fastRow69_eq q
  · exact fastRow70_eq q
  · exact fastRow71_eq q
  · exact fastRow72_eq q
  · exact fastRow73_eq q
  · exact fastRow74_eq q
  · exact fastRow75_eq q
  · exact fastRow76_eq q
  · exact fastRow77_eq q
  · exact fastRow78_eq q
  · exact fastRow79_eq q
  · exact fastRow80_eq q
  · exact fastRow81_eq q
  · exact fastRow82_eq q
  · exact fastRow83_eq q
  · exact fastRow84_eq q
  · exact fastRow85_eq q
  · exact fastRow86_eq q
  · exact fastRow87_eq q
  · exact fastRow88_eq q
  · exact fastRow89_eq q
  · exact fastRow90_eq q
  · exact fastRow91_eq q
  · exact fastRow92_eq q
  · exact fastRow93_eq q
  · exact fastRow94_eq q
  · exact fastRow95_eq q
  · exact fastRow96_eq q
  · exact fastRow97_eq q
  · exact fastRow98_eq q
  · exact fastRow99_eq q
  · exact fastRow100_eq q
  · exact fastRow101_eq q
  · exact fastRow102_eq q
  · exact fastRow103_eq q
  · exact fastRow104_eq q
  · exact fastRow105_eq q
  · exact fastRow106_eq q
  · exact fastRow107_eq q
  · exact fastRow108_eq q
  · exact fastRow109_eq q
  · exact fastRow110_eq q
  · exact fastRow111_eq q
  · exact fastRow112_eq q
  · exact fastRow113_eq q
  · exact fastRow114_eq q
  · exact fastRow115_eq q
  · exact fastRow116_eq q
  · exact fastRow117_eq q
  · exact fastRow118_eq q
  · exact fastRow119_eq q
  · exact fastRow120_eq q
  · exact fastRow121_eq q
  · exact fastRow122_eq q
  · exact fastRow123_eq q
  · exact fastRow124_eq q
  · exact fastRow125_eq q
  · exact fastRow126_eq q
  · exact fastRow127_eq q
  · exact fastRow128_eq q
  · exact fastRow129_eq q
  · exact fastRow130_eq q
  · exact fastRow131_eq q
  · exact fastRow132_eq q
  · exact fastRow133_eq q
  · exact fastRow134_eq q
  · exact fastRow135_eq q
  · exact fastRow136_eq q
  · exact fastRow137_eq q
  · exact fastRow138_eq q
  · exact fastRow139_eq q
  · exact fastRow140_eq q
  · exact fastRow141_eq q
  · exact fastRow142_eq q
  · exact fastRow143_eq q
  · exact fastRow144_eq q
  · exact fastRow145_eq q
  · exact fastRow146_eq q
  · exact fastRow147_eq q
  · exact fastRow148_eq q
  · exact fastRow149_eq q
  · exact fastRow150_eq q
  · exact fastRow151_eq q
  · exact fastRow152_eq q
  · exact fastRow153_eq q
  · exact fastRow154_eq q
  · exact fastRow155_eq q
  · exact fastRow156_eq q
  · exact fastRow157_eq q
  · exact fastRow158_eq q
  · exact fastRow159_eq q
  · exact fastRow160_eq q
  · exact fastRow161_eq q
  · exact fastRow162_eq q
  · exact fastRow163_eq q
  · exact fastRow164_eq q
  · exact fastRow165_eq q
  · exact fastRow166_eq q
  · exact fastRow167_eq q
  · exact fastRow168_eq q
  · exact fastRow169_eq q
  · exact fastRow170_eq q
  · exact fastRow171_eq q
  · exact fastRow172_eq q
  · exact fastRow173_eq q
  · exact fastRow174_eq q
  · exact fastRow175_eq q
  · exact fastRow176_eq q
  · exact fastRow177_eq q
  · exact fastRow178_eq q
  · exact fastRow179_eq q

/-- Balanced scalar access to the supplied source coordinates. -/
def xAt (p : Nat) : Int := if p < 180 then (if p < 90 then (if p < 45 then (if p < 22 then (if p < 11 then (if p < 5 then (if p < 2 then (if p < 1 then (-672548332119) else (985882541894)) else (if p < 3 then (454048189132) else (if p < 4 then (865055506938) else (128547312013)))) else (if p < 8 then (if p < 6 then (631394581557) else (if p < 7 then (-795188356223) else (-138189442804))) else (if p < 9 then (740165801128) else (if p < 10 then (-1630960806181) else (-555416362849))))) else (if p < 16 then (if p < 13 then (if p < 12 then (907697977473) else (-893669667632)) else (if p < 14 then (1016535813047) else (if p < 15 then (-32874053517) else (496025286999)))) else (if p < 19 then (if p < 17 then (84991162942) else (if p < 18 then (1237358278609) else (301192219228))) else (if p < 20 then (-134247067920) else (if p < 21 then (-347133489814) else (67463380385)))))) else (if p < 33 then (if p < 27 then (if p < 24 then (if p < 23 then (-11209093591) else (419154166624)) else (if p < 25 then (-433410840357) else (if p < 26 then (784712741401) else (522259246098)))) else (if p < 30 then (if p < 28 then (-318562545253) else (if p < 29 then (1140290859698) else (-969812376497))) else (if p < 31 then (-528338467688) else (if p < 32 then (-774760313440) else (-320104483534))))) else (if p < 39 then (if p < 36 then (if p < 34 then (-1748517867606) else (if p < 35 then (-944205202767) else (106371810001))) else (if p < 37 then (669016692751) else (if p < 38 then (-1265482328425) else (7251611448)))) else (if p < 42 then (if p < 40 then (-631701701202) else (if p < 41 then (306365009254) else (-366814830300))) else (if p < 43 then (163248137463) else (if p < 44 then (-1093608057819) else (327287080762))))))) else (if p < 67 then (if p < 56 then (if p < 50 then (if p < 47 then (if p < 46 then (374807847958) else (205648705360)) else (if p < 48 then (309674784014) else (if p < 49 then (331545536835) else (-183465391987)))) else (if p < 53 then (if p < 51 then (288882513083) else (if p < 52 then (-387380325609) else (-558932049851))) else (if p < 54 then (-1273599763148) else (if p < 55 then (1537540420635) else (139039532236))))) else (if p < 61 then (if p < 58 then (if p < 57 then (-709624422102) else (960114652256)) else (if p < 59 then (-815642040013) else (if p < 60 then (1982101119902) else (-635677774929)))) else (if p < 64 then (if p < 62 then (313035229710) else (if p < 63 then (419494207571) else (-1265855248580))) else (if p < 65 then (-2012831454477) else (if p < 66 then (1254691450094) else (-477781325971)))))) else (if p < 78 then (if p < 72 then (if p < 69 then (if p < 68 then (-952944277205) else (416573225485)) else (if p < 70 then (-1299790764582) else (if p < 71 then (596971831036) else (-325056324939)))) else (if p < 75 then (if p < 73 then (609580761984) else (if p < 74 then (1509963687383) else (868400928025))) else (if p < 76 then (10754251179) else (if p < 77 then (917185715888) else (945724351254))))) else (if p < 84 then (if p < 81 then (if p < 79 then (-447262119081) else (if p < 80 then (-1345233524366) else (1734911678024))) else (if p < 82 then (1219323662964) else (if p < 83 then (-1464979814899) else (15903765161)))) else (if p < 87 then (if p < 85 then (418330300266) else (if p < 86 then (-1712525872673) else (842766111197))) else (if p < 88 then (-1297409501280) else (if p < 89 then (-857260815563) else (-926274317944)))))))) else (if p < 135 then (if p < 112 then (if p < 101 then (if p < 95 then (if p < 92 then (if p < 91 then (491483603207) else (-1130015977554)) else (if p < 93 then (583011150833) else (if p < 94 then (-35720625753) else (-544333838053)))) else (if p < 98 then (if p < 96 then (-1300921581471) else (if p < 97 then (649070740870) else (1469531924304))) else (if p < 99 then (929645421995) else (if p < 100 then (-988720053239) else (-138158829545))))) else (if p < 106 then (if p < 103 then (if p < 102 then (403517691396) else (-1874363957734)) else (if p < 104 then (-12367989234) else (if p < 105 then (105973045048) else (-506391990390)))) else (if p < 109 then (if p < 107 then (-1434810332371) else (if p < 108 then (-1001589925369) else (-1974222232436))) else (if p < 110 then (556463837879) else (if p < 111 then (-135591702454) else (440181733806)))))) else (if p < 123 then (if p < 117 then (if p < 114 then (if p < 113 then (-1340133878230) else (693407886822)) else (if p < 115 then (-450558118215) else (if p < 116 then (-744907691233) else (655785265664)))) else (if p < 120 then (if p < 118 then (-200917619501) else (if p < 119 then (1105039882671) else (-520344995065))) else (if p < 121 then (-211165544290) else (if p < 122 then (557085691287) else (-193446223978))))) else (if p < 129 then (if p < 126 then (if p < 124 then (835536887206) else (if p < 125 then (407975814668) else (-263620664022))) else (if p < 127 then (93364886041) else (if p < 128 then (-1335079462571) else (-450511157132)))) else (if p < 132 then (if p < 130 then (686798271851) else (if p < 131 then (77099005412) else (-112332691765))) else (if p < 133 then (8877228599) else (if p < 134 then (235929419123) else (1094046291022))))))) else (if p < 157 then (if p < 146 then (if p < 140 then (if p < 137 then (if p < 136 then (-15446541658) else (-494705888547)) else (if p < 138 then (-776001285449) else (if p < 139 then (440103890378) else (402135137576)))) else (if p < 143 then (if p < 141 then (105249693351) else (if p < 142 then (728230448979) else (-337254489173))) else (if p < 144 then (-625242306448) else (if p < 145 then (-874210536897) else (541980171973))))) else (if p < 151 then (if p < 148 then (if p < 147 then (3934953658) else (-179800893253)) else (if p < 149 then (-401800451668) else (if p < 150 then (133458722764) else (-537637511734)))) else (if p < 154 then (if p < 152 then (738386284044) else (if p < 153 then (-563755094581) else (-457074959410))) else (if p < 155 then (529148075254) else (if p < 156 then (86952859683) else (143854426133)))))) else (if p < 168 then (if p < 162 then (if p < 159 then (if p < 158 then (184978715418) else (803710704452)) else (if p < 160 then (570645207230) else (if p < 161 then (-955721674983) else (988563864630)))) else (if p < 165 then (if p < 163 then (155665904653) else (if p < 164 then (39254373130) else (-90672256280))) else (if p < 166 then (43658759482) else (if p < 167 then (820466186767) else (181162779847))))) else (if p < 174 then (if p < 171 then (if p < 169 then (-1245897144919) else (if p < 170 then (-173605675413) else (870521538186))) else (if p < 172 then (-88071278768) else (if p < 173 then (409997404102) else (-120427509406)))) else (if p < 177 then (if p < 175 then (180710403800) else (if p < 176 then (-930069119544) else (939757416983))) else (if p < 178 then (-407105109627) else (if p < 179 then (-170067472791) else (-16516013171))))))))) else 0

/-- Scalar coordinate access agrees with the supplied array. -/
theorem xAt_eq (p : Fin 180) : xAt p.val = xInt[p.val]! := by
  fin_cases p <;> rfl

/-- Sparse integer product using direct row selection. -/
def jrFast (row col : Nat) : Int :=
  (List.range 15).foldl (fun acc t =>
    let (a,b,c) := indices row t
    acc + xAt b * xAt c * rAt a col +
      xAt a * xAt c * rAt b col +
      xAt a * xAt b * rAt c col) 0

/-- Exact integer row defect using direct row selection. -/
def alphaRowInt (row : Nat) : Int :=
  (List.range 144).foldl (fun acc col =>
    acc + |(if row = col then dx^2 * dr else 0) - jrFast row col|) 0

end OctonionTensorRank.QuaternionDirectSum15.Certificate
