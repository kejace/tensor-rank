module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_512_0 : alphaPart 512 0 = 9060927334602095194073075 := by decide +kernel
theorem alpha_part_512_1 : alphaPart 512 1 = 8665042279340793538300308 := by decide +kernel
theorem alpha_part_512_2 : alphaPart 512 2 = 8957579305895454678128647 := by decide +kernel
theorem alpha_part_512_3 : alphaPart 512 3 = 9482269860660438659572677 := by decide +kernel
theorem alpha_part_512_4 : alphaPart 512 4 = 8768957006250863043472757 := by decide +kernel
theorem alpha_part_512_5 : alphaPart 512 5 = 8189601030786900526799371 := by decide +kernel
theorem alpha_part_512_6 : alphaPart 512 6 = 6903482427955295172493514 := by decide +kernel
theorem alpha_part_512_7 : alphaPart 512 7 = 6461456877376451036646103 := by decide +kernel
theorem alpha_part_512_8 : alphaPart 512 8 = 8804916597614570288376782 := by decide +kernel
theorem alpha_part_512_9 : alphaPart 512 9 = 6697764237754214525714054 := by decide +kernel
theorem alpha_part_512_10 : alphaPart 512 10 = 8003419296680248623716952 := by decide +kernel
theorem alpha_part_512_11 : alphaPart 512 11 = 7185096442415844380586601 := by decide +kernel
theorem alpha_part_512_12 : alphaPart 512 12 = 8414243784603767529915541 := by decide +kernel
theorem alpha_part_512_13 : alphaPart 512 13 = 7350513218374896941750257 := by decide +kernel
theorem alpha_part_512_14 : alphaPart 512 14 = 7415671219237715817957573 := by decide +kernel
theorem alpha_part_512_15 : alphaPart 512 15 = 8470312737984146656640775 := by decide +kernel
theorem alpha_part_512_16 : alphaPart 512 16 = 7904646546508597180260418 := by decide +kernel
theorem alpha_part_512_17 : alphaPart 512 17 = 7754306200819865065761866 := by decide +kernel
theorem alpha_part_512_18 : alphaPart 512 18 = 9751806149960901127418642 := by decide +kernel
theorem alpha_part_512_19 : alphaPart 512 19 = 9325326418508624412877076 := by decide +kernel
theorem alpha_part_512_20 : alphaPart 512 20 = 9573019908579150852430532 := by decide +kernel
theorem alpha_part_512_21 : alphaPart 512 21 = 8821202199749306376357327 := by decide +kernel
theorem alpha_part_512_22 : alphaPart 512 22 = 7431628749774702338909418 := by decide +kernel
theorem alpha_part_512_23 : alphaPart 512 23 = 8830165142662385492529051 := by decide +kernel
theorem alpha_part_512_24 : alphaPart 512 24 = 9007862667117598578362947 := by decide +kernel
theorem alpha_part_512_25 : alphaPart 512 25 = 7263341878083177621557971 := by decide +kernel
theorem alpha_part_512_26 : alphaPart 512 26 = 9062750031777707484437301 := by decide +kernel

theorem alpha_row_512 : alphaRow 512 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_512_0, alpha_part_512_1, alpha_part_512_2, alpha_part_512_3, alpha_part_512_4, alpha_part_512_5, alpha_part_512_6, alpha_part_512_7, alpha_part_512_8, alpha_part_512_9, alpha_part_512_10, alpha_part_512_11, alpha_part_512_12, alpha_part_512_13, alpha_part_512_14, alpha_part_512_15, alpha_part_512_16, alpha_part_512_17, alpha_part_512_18, alpha_part_512_19, alpha_part_512_20, alpha_part_512_21, alpha_part_512_22, alpha_part_512_23, alpha_part_512_24, alpha_part_512_25, alpha_part_512_26]
  decide +kernel

theorem alpha_part_513_0 : alphaPart 513 0 = 10737084078971172686616418 := by decide +kernel
theorem alpha_part_513_1 : alphaPart 513 1 = 7754855096902946089161506 := by decide +kernel
theorem alpha_part_513_2 : alphaPart 513 2 = 8031982543050438748165689 := by decide +kernel
theorem alpha_part_513_3 : alphaPart 513 3 = 7418653870218192926086064 := by decide +kernel
theorem alpha_part_513_4 : alphaPart 513 4 = 7389841588124988145305903 := by decide +kernel
theorem alpha_part_513_5 : alphaPart 513 5 = 5928789966515828697509115 := by decide +kernel
theorem alpha_part_513_6 : alphaPart 513 6 = 8038114274645362072339804 := by decide +kernel
theorem alpha_part_513_7 : alphaPart 513 7 = 9665872588609691285996825 := by decide +kernel
theorem alpha_part_513_8 : alphaPart 513 8 = 8171101995092455777725130 := by decide +kernel
theorem alpha_part_513_9 : alphaPart 513 9 = 9446877151826064547170820 := by decide +kernel
theorem alpha_part_513_10 : alphaPart 513 10 = 8783328795496528954347106 := by decide +kernel
theorem alpha_part_513_11 : alphaPart 513 11 = 9408336647701301522938052 := by decide +kernel
theorem alpha_part_513_12 : alphaPart 513 12 = 9048494752617620411201125 := by decide +kernel
theorem alpha_part_513_13 : alphaPart 513 13 = 8885266528755212393749528 := by decide +kernel
theorem alpha_part_513_14 : alphaPart 513 14 = 7389497220052786857139916 := by decide +kernel
theorem alpha_part_513_15 : alphaPart 513 15 = 8786433015563970997380818 := by decide +kernel
theorem alpha_part_513_16 : alphaPart 513 16 = 8882775689965659596940180 := by decide +kernel
theorem alpha_part_513_17 : alphaPart 513 17 = 7465390971515860351424746 := by decide +kernel
theorem alpha_part_513_18 : alphaPart 513 18 = 7363190222937302514370808 := by decide +kernel
theorem alpha_part_513_19 : alphaPart 513 19 = 6551177118573415495099700 := by decide +kernel
theorem alpha_part_513_20 : alphaPart 513 20 = 8024416040177682265375485 := by decide +kernel
theorem alpha_part_513_21 : alphaPart 513 21 = 9922830934576013420363324 := by decide +kernel
theorem alpha_part_513_22 : alphaPart 513 22 = 9181942376783656025106918 := by decide +kernel
theorem alpha_part_513_23 : alphaPart 513 23 = 7443090890979854422124160 := by decide +kernel
theorem alpha_part_513_24 : alphaPart 513 24 = 8286605885963003036398125 := by decide +kernel
theorem alpha_part_513_25 : alphaPart 513 25 = 7614440024738131727092795 := by decide +kernel
theorem alpha_part_513_26 : alphaPart 513 26 = 7850491206448645211195687 := by decide +kernel

theorem alpha_row_513 : alphaRow 513 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_513_0, alpha_part_513_1, alpha_part_513_2, alpha_part_513_3, alpha_part_513_4, alpha_part_513_5, alpha_part_513_6, alpha_part_513_7, alpha_part_513_8, alpha_part_513_9, alpha_part_513_10, alpha_part_513_11, alpha_part_513_12, alpha_part_513_13, alpha_part_513_14, alpha_part_513_15, alpha_part_513_16, alpha_part_513_17, alpha_part_513_18, alpha_part_513_19, alpha_part_513_20, alpha_part_513_21, alpha_part_513_22, alpha_part_513_23, alpha_part_513_24, alpha_part_513_25, alpha_part_513_26]
  decide +kernel

theorem alpha_part_514_0 : alphaPart 514 0 = 10752100236662452754011426 := by decide +kernel
theorem alpha_part_514_1 : alphaPart 514 1 = 6177120102832185497955624 := by decide +kernel
theorem alpha_part_514_2 : alphaPart 514 2 = 7615797266206626048965531 := by decide +kernel
theorem alpha_part_514_3 : alphaPart 514 3 = 8488859317595312923815424 := by decide +kernel
theorem alpha_part_514_4 : alphaPart 514 4 = 8713234896798201850840544 := by decide +kernel
theorem alpha_part_514_5 : alphaPart 514 5 = 6631485533019554560228642 := by decide +kernel
theorem alpha_part_514_6 : alphaPart 514 6 = 9751507639051180917731369 := by decide +kernel
theorem alpha_part_514_7 : alphaPart 514 7 = 7159913702059135640902882 := by decide +kernel
theorem alpha_part_514_8 : alphaPart 514 8 = 8730086508916733685720619 := by decide +kernel
theorem alpha_part_514_9 : alphaPart 514 9 = 7774268770241658967259189 := by decide +kernel
theorem alpha_part_514_10 : alphaPart 514 10 = 10103079768004988526111295 := by decide +kernel
theorem alpha_part_514_11 : alphaPart 514 11 = 6875038756366021386301180 := by decide +kernel
theorem alpha_part_514_12 : alphaPart 514 12 = 9454478312678952842114218 := by decide +kernel
theorem alpha_part_514_13 : alphaPart 514 13 = 9008770797850675001626497 := by decide +kernel
theorem alpha_part_514_14 : alphaPart 514 14 = 8033006755208039453095525 := by decide +kernel
theorem alpha_part_514_15 : alphaPart 514 15 = 8415567446250104427096762 := by decide +kernel
theorem alpha_part_514_16 : alphaPart 514 16 = 11013602368848005663814288 := by decide +kernel
theorem alpha_part_514_17 : alphaPart 514 17 = 4632067238892148119983769 := by decide +kernel
theorem alpha_part_514_18 : alphaPart 514 18 = 9464155208248257958398195 := by decide +kernel
theorem alpha_part_514_19 : alphaPart 514 19 = 8983534976768604301874438 := by decide +kernel
theorem alpha_part_514_20 : alphaPart 514 20 = 9750836072310275469215728 := by decide +kernel
theorem alpha_part_514_21 : alphaPart 514 21 = 8990464907603628335044408 := by decide +kernel
theorem alpha_part_514_22 : alphaPart 514 22 = 8683953171795169462693736 := by decide +kernel
theorem alpha_part_514_23 : alphaPart 514 23 = 10112011319999055659637607 := by decide +kernel
theorem alpha_part_514_24 : alphaPart 514 24 = 7091472685180607982414769 := by decide +kernel
theorem alpha_part_514_25 : alphaPart 514 25 = 7616018056202845474337001 := by decide +kernel
theorem alpha_part_514_26 : alphaPart 514 26 = 6339470231223227838380463 := by decide +kernel

theorem alpha_row_514 : alphaRow 514 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_514_0, alpha_part_514_1, alpha_part_514_2, alpha_part_514_3, alpha_part_514_4, alpha_part_514_5, alpha_part_514_6, alpha_part_514_7, alpha_part_514_8, alpha_part_514_9, alpha_part_514_10, alpha_part_514_11, alpha_part_514_12, alpha_part_514_13, alpha_part_514_14, alpha_part_514_15, alpha_part_514_16, alpha_part_514_17, alpha_part_514_18, alpha_part_514_19, alpha_part_514_20, alpha_part_514_21, alpha_part_514_22, alpha_part_514_23, alpha_part_514_24, alpha_part_514_25, alpha_part_514_26]
  decide +kernel

theorem alpha_part_515_0 : alphaPart 515 0 = 8588638610153303724623734 := by decide +kernel
theorem alpha_part_515_1 : alphaPart 515 1 = 7765773780906116376516236 := by decide +kernel
theorem alpha_part_515_2 : alphaPart 515 2 = 7682228145892147696106865 := by decide +kernel
theorem alpha_part_515_3 : alphaPart 515 3 = 8155986869607041503492349 := by decide +kernel
theorem alpha_part_515_4 : alphaPart 515 4 = 7857996193707145760190160 := by decide +kernel
theorem alpha_part_515_5 : alphaPart 515 5 = 7863589980406533548490753 := by decide +kernel
theorem alpha_part_515_6 : alphaPart 515 6 = 8508608550636144269217141 := by decide +kernel
theorem alpha_part_515_7 : alphaPart 515 7 = 7491747754695236012945892 := by decide +kernel
theorem alpha_part_515_8 : alphaPart 515 8 = 6948014900198502586445627 := by decide +kernel
theorem alpha_part_515_9 : alphaPart 515 9 = 8460907951311569229351732 := by decide +kernel
theorem alpha_part_515_10 : alphaPart 515 10 = 6761053442225049643082788 := by decide +kernel
theorem alpha_part_515_11 : alphaPart 515 11 = 9375049985498809941948679 := by decide +kernel
theorem alpha_part_515_12 : alphaPart 515 12 = 7606683006352278570876733 := by decide +kernel
theorem alpha_part_515_13 : alphaPart 515 13 = 7840095013015665402703844 := by decide +kernel
theorem alpha_part_515_14 : alphaPart 515 14 = 7820267354984104267509064 := by decide +kernel
theorem alpha_part_515_15 : alphaPart 515 15 = 7399971345328558241167081 := by decide +kernel
theorem alpha_part_515_16 : alphaPart 515 16 = 7387520016011365443482968 := by decide +kernel
theorem alpha_part_515_17 : alphaPart 515 17 = 7754267911988162467660052 := by decide +kernel
theorem alpha_part_515_18 : alphaPart 515 18 = 7210994066699684311845061 := by decide +kernel
theorem alpha_part_515_19 : alphaPart 515 19 = 6796104386050098355294974 := by decide +kernel
theorem alpha_part_515_20 : alphaPart 515 20 = 6096958634310319251411160 := by decide +kernel
theorem alpha_part_515_21 : alphaPart 515 21 = 5290315588042276711963232 := by decide +kernel
theorem alpha_part_515_22 : alphaPart 515 22 = 5530757507072792275902085 := by decide +kernel
theorem alpha_part_515_23 : alphaPart 515 23 = 8008542747157275067227420 := by decide +kernel
theorem alpha_part_515_24 : alphaPart 515 24 = 8602159821094862933938900 := by decide +kernel
theorem alpha_part_515_25 : alphaPart 515 25 = 7208044918954587909662264 := by decide +kernel
theorem alpha_part_515_26 : alphaPart 515 26 = 8077410573391055200161158 := by decide +kernel

theorem alpha_row_515 : alphaRow 515 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_515_0, alpha_part_515_1, alpha_part_515_2, alpha_part_515_3, alpha_part_515_4, alpha_part_515_5, alpha_part_515_6, alpha_part_515_7, alpha_part_515_8, alpha_part_515_9, alpha_part_515_10, alpha_part_515_11, alpha_part_515_12, alpha_part_515_13, alpha_part_515_14, alpha_part_515_15, alpha_part_515_16, alpha_part_515_17, alpha_part_515_18, alpha_part_515_19, alpha_part_515_20, alpha_part_515_21, alpha_part_515_22, alpha_part_515_23, alpha_part_515_24, alpha_part_515_25, alpha_part_515_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
