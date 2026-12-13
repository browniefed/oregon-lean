import UsLaw.Kernel.Fault
import States.OR.Admin.T104.S0
import States.OR.Admin.T123.S0
import States.OR.Admin.T123.S1
import States.OR.Admin.T137.S0
import States.OR.Admin.T160.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T274.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T333.S0
import States.OR.Admin.T437.S1
import States.OR.Admin.T440.S0
import States.OR.Admin.T441.S0
import States.OR.Admin.T573.S0
import States.OR.Admin.T581.S3
import States.OR.Admin.T731.S0
import States.OR.Admin.T735.S0
import States.OR.Admin.T735.S1
import States.OR.Admin.T737.S0
import States.OR.Admin.T738.S0
import States.OR.Admin.T813.S0
import States.OR.Admin.T836.S0
import States.OR.Admin.T836.S2
import States.OR.Admin.T836.S3
import States.OR.Admin.T845.S0
import States.OR.Admin.T860.S0
import States.OR.Admin.T860.S1
import States.OR.Admin.T918.S1
import States.OR.Code.T743.S1
import States.OR.Code.T743B.S0
import States.OR.Code.T744.S0
import States.OR.Code.T757.S0
import States.OR.Code.T759.S0
import States.OR.Code.T761.S0
import States.OR.Code.T767.S0
import States.OR.Code.T79.S0
import States.OR.Code.T80.S0
import States.OR.Code.T801.S0
import States.OR.Code.T802.S0
import States.OR.Code.T805.S0
import States.OR.Code.T806.S0
import States.OR.Code.T807.S0
import States.OR.Code.T809.S0
import States.OR.Code.T810.S0
import States.OR.Code.T811.S0
import States.OR.Code.T819.S0
import States.OR.Code.T820.S0
import States.OR.Code.T825.S0
import States.OR.Code.T835.S0
import States.OR.Code.T837.S0
import States.OR.Code.T86.S0
import States.OR.Code.T87.S0
import States.OR.Code.T90.S0
import States.OR.Code.T91.S0
import States.OR.Code.T92.S0
import States.OR.Code.T94.S0

namespace States.OR.Faults.RefToInactive.F19
open UsLaw

/-- /us/or/admin/t836/s836-053-1410/1: the provision cited is not in the official text -/
noncomputable def f_4a2c0bc2d6a9 : Fault := { id := "4a2c0bc2d6a9", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-053-1410», "1", some 0⟩, words := "743.876(3)", evidence := .inactive States.OR.Code.T743.«s743.876» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-053-0415: the provision cited is repealed or renumbered -/
noncomputable def f_d528a86fa021 : Fault := { id := "d528a86fa021", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-053-0415», "", none⟩, words := "743.894", evidence := .inactive States.OR.Code.T743.«s743.894» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-053-0105/5: the provision cited is repealed or renumbered -/
noncomputable def f_30b4b6e927fe : Fault := { id := "30b4b6e927fe", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-053-0105», "5", some 9⟩, words := "ORS 743.911", evidence := .inactive States.OR.Code.T743.«s743.911» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-080-0080/1: the provision cited is repealed or renumbered -/
noncomputable def f_03fb2a29535c : Fault := { id := "03fb2a29535c", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-080-0080», "1", some 0⟩, words := "ORS 743.911", evidence := .inactive States.OR.Code.T743.«s743.911» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-080-0080/2: the provision cited is repealed or renumbered -/
noncomputable def f_3ce6c1cb761a : Fault := { id := "3ce6c1cb761a", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-080-0080», "2", some 3⟩, words := "ORS 743.911", evidence := .inactive States.OR.Code.T743.«s743.911» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-080-0080/3: the provision cited is not in the official text -/
noncomputable def f_a5697e71d7a7 : Fault := { id := "a5697e71d7a7", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-080-0080», "3", some 4⟩, words := "ORS 743.911(3)", evidence := .inactive States.OR.Code.T743.«s743.911» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-080-0080/1: the provision cited is repealed or renumbered -/
noncomputable def f_3f95468744a9 : Fault := { id := "3f95468744a9", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-080-0080», "1", some 0⟩, words := "743.913", evidence := .inactive States.OR.Code.T743.«s743.913» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-080-0080/2: the provision cited is repealed or renumbered -/
noncomputable def f_f78953746035 : Fault := { id := "f78953746035", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-080-0080», "2", some 3⟩, words := "743.913", evidence := .inactive States.OR.Code.T743.«s743.913» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-053-0447/7: the provision cited is repealed or renumbered -/
noncomputable def f_1fd6482e4db3 : Fault := { id := "1fd6482e4db3", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-053-0447», "7", some 10⟩, words := "ORS 743B.280", evidence := .inactive States.OR.Code.T743B.«s743B.280» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t441/s441-505-3010/1/a/A: the provision cited is repealed or renumbered -/
noncomputable def f_20f30a40016b : Fault := { id := "20f30a40016b", kind := .refToInactive, site := ⟨States.OR.Admin.T441.«s441-505-3010», "1/a/A", some 2⟩, words := "ORS 744.002", evidence := .inactive States.OR.Code.T744.«s744.002» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-071-0360/5: the provision cited is repealed or renumbered -/
noncomputable def f_a6d8f1b17fc7 : Fault := { id := "a6d8f1b17fc7", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-071-0360», "5", some 7⟩, words := "ORS 744.009", evidence := .inactive States.OR.Code.T744.«s744.009» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-071-0300: the provision cited is repealed or renumbered -/
noncomputable def f_2ce499581b68 : Fault := { id := "2ce499581b68", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-071-0300», "", none⟩, words := "ORS 744.022", evidence := .inactive States.OR.Code.T744.«s744.022» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-071-0400/2: the provision cited is repealed or renumbered -/
noncomputable def f_025e704666e4 : Fault := { id := "025e704666e4", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-071-0400», "2", some 1⟩, words := "ORS 744.225", evidence := .inactive States.OR.Code.T744.«s744.225» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-074-0015: the provision cited is repealed or renumbered -/
noncomputable def f_a5007260690f : Fault := { id := "a5007260690f", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-074-0015», "", none⟩, words := "ORS 744.225", evidence := .inactive States.OR.Code.T744.«s744.225» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-075-0000/4/f: the provision cited is repealed or renumbered -/
noncomputable def f_e3c68201feb2 : Fault := { id := "e3c68201feb2", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-075-0000», "4/f", some 19⟩, words := "ORS 744.225", evidence := .inactive States.OR.Code.T744.«s744.225» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-071-0400/2: the provision cited is repealed or renumbered -/
noncomputable def f_0b341ea557ab : Fault := { id := "0b341ea557ab", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-071-0400», "2", some 1⟩, words := "744.227", evidence := .inactive States.OR.Code.T744.«s744.227» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t440/s440-005-0015/3: the provision cited is repealed or renumbered -/
noncomputable def f_12b58d76b356 : Fault := { id := "12b58d76b356", kind := .refToInactive, site := ⟨States.OR.Admin.T440.«s440-005-0015», "3", some 2⟩, words := "744.245", evidence := .inactive States.OR.Code.T744.«s744.245» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-014-0220/4: the provision cited is repealed or renumbered -/
noncomputable def f_bf6a39f11207 : Fault := { id := "bf6a39f11207", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-014-0220», "4", some 20⟩, words := "ORS 744.319 to 744.358", evidence := .inactive States.OR.Code.T744.«s744.319» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-014-0320/2/b/C: the provision cited is repealed or renumbered -/
noncomputable def f_8f40b5342d6d : Fault := { id := "8f40b5342d6d", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-014-0320», "2/b/C", some 8⟩, words := "ORS 744.319 to 744.358", evidence := .inactive States.OR.Code.T744.«s744.319» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-014-0200/1: the provision cited is repealed or renumbered -/
noncomputable def f_a0bebca6783e : Fault := { id := "a0bebca6783e", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-014-0200», "1", some 0⟩, words := "744.358", evidence := .inactive States.OR.Code.T744.«s744.358» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t437/s437-003-0096/1: the provision cited is repealed or renumbered -/
noncomputable def f_5b0a6f6e9173 : Fault := { id := "5b0a6f6e9173", kind := .refToInactive, site := ⟨States.OR.Admin.T437.«s437-003-0096», "1", some 0⟩, words := "ORS 757.541 through 757.571", evidence := .inactive States.OR.Code.T757.«s757.541» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-026-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_d74b44d2b690 : Fault := { id := "d74b44d2b690", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-026-0005», "1", some 0⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0030/1/p/A: the provision cited is repealed or renumbered -/
noncomputable def f_88b8bcdd9062 : Fault := { id := "88b8bcdd9062", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0030», "1/p/A", some 31⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0040/2/c: the provision cited is repealed or renumbered -/
noncomputable def f_f7a21c3d7c26 : Fault := { id := "f7a21c3d7c26", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0040», "2/c", some 4⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0040/3: the provision cited is repealed or renumbered -/
noncomputable def f_a10ddd8dff38 : Fault := { id := "a10ddd8dff38", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0040», "3", some 15⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0041/1: the provision cited is repealed or renumbered -/
noncomputable def f_5d34f98702af : Fault := { id := "5d34f98702af", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0041», "1", some 0⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0041/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_3717d1d50977 : Fault := { id := "3717d1d50977", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0041», "3/c", some 5⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0041/4: the provision cited is repealed or renumbered -/
noncomputable def f_fa4e8e033b64 : Fault := { id := "fa4e8e033b64", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0041», "4", some 12⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0100/2: the provision cited is repealed or renumbered -/
noncomputable def f_fab0339ba387 : Fault := { id := "fab0339ba387", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0100», "2", some 3⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-034-0396/2: the provision cited is repealed or renumbered -/
noncomputable def f_8eadccc85f3f : Fault := { id := "8eadccc85f3f", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-034-0396», "2", some 1⟩, words := "759.010", evidence := .inactive States.OR.Code.T759.«s759.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-016-0050: the provision cited is not in the official text -/
noncomputable def f_785bcb0fd060 : Fault := { id := "785bcb0fd060", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-016-0050», "", none⟩, words := "759.030(1)", evidence := .inactive States.OR.Code.T759.«s759.030» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-032-0001/4: the provision cited is not in the official text -/
noncomputable def f_a58a01d35dc9 : Fault := { id := "a58a01d35dc9", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-032-0001», "4", some 11⟩, words := "ORS 759.030(2)", evidence := .inactive States.OR.Code.T759.«s759.030» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-027-0052/4/a: the provision cited is repealed or renumbered -/
noncomputable def f_a5955807de22 : Fault := { id := "a5955807de22", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0052», "4/a", some 27⟩, words := "ORS 759.100 through 759.115", evidence := .inactive States.OR.Code.T759.«s759.100» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0052/9: the provision cited is repealed or renumbered -/
noncomputable def f_c39878059399 : Fault := { id := "c39878059399", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0052», "9", some 38⟩, words := "ORS 759.100 through 759.115", evidence := .inactive States.OR.Code.T759.«s759.100» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-027-0044/1: the provision cited is repealed or renumbered -/
noncomputable def f_60f6bac9ad43 : Fault := { id := "60f6bac9ad43", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-027-0044», "1", some 0⟩, words := "759.394", evidence := .inactive States.OR.Code.T759.«s759.394» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t104/s104-040-0000: the provision cited is repealed or renumbered -/
noncomputable def f_ea229636665a : Fault := { id := "ea229636665a", kind := .refToInactive, site := ⟨States.OR.Admin.T104.«s104-040-0000», "", none⟩, words := "ORS 761.405", evidence := .inactive States.OR.Code.T761.«s761.405» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-022-0100/4/d: the provision cited is repealed or renumbered -/
noncomputable def f_3d3b42d0e400 : Fault := { id := "3d3b42d0e400", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-022-0100», "4/d", some 11⟩, words := "ORS 767.022", evidence := .inactive States.OR.Code.T767.«s767.022» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-008-2160: the provision cited is repealed or renumbered -/
noncomputable def f_01dbd452138f : Fault := { id := "01dbd452138f", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-008-2160», "", none⟩, words := "ORS 79.0102", evidence := .inactive States.OR.Code.T79.«s79.0102» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t845/s845-025-1275/3: the provision cited is repealed or renumbered -/
noncomputable def f_1a03a710a6ec : Fault := { id := "1a03a710a6ec", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-025-1275», "3", some 4⟩, words := "ORS 79.0102", evidence := .inactive States.OR.Code.T79.«s79.0102» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t731/s731-030-0030/10: the provision cited is not in the official text -/
noncomputable def f_d90968e1c3a9 : Fault := { id := "d90968e1c3a9", kind := .refToInactive, site := ⟨States.OR.Admin.T731.«s731-030-0030», "10", some 9⟩, words := "ORS 79.0102(1)", evidence := .inactive States.OR.Code.T79.«s79.0102» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-050-0210/7: the provision cited is repealed or renumbered -/
noncomputable def f_9f5363c17941 : Fault := { id := "9f5363c17941", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0210», "7", some 6⟩, words := "ORS 79.0513", evidence := .inactive States.OR.Code.T79.«s79.0513» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-040-0507: the provision cited is repealed or renumbered -/
noncomputable def f_b63e5d28bdc3 : Fault := { id := "b63e5d28bdc3", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-040-0507», "", none⟩, words := "ORS 79.0515", evidence := .inactive States.OR.Code.T79.«s79.0515» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-040-0202/4: the provision cited is repealed or renumbered -/
noncomputable def f_2eca3e431dbf : Fault := { id := "2eca3e431dbf", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-040-0202», "4", some 36⟩, words := "ORS 79.0516", evidence := .inactive States.OR.Code.T79.«s79.0516» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-040-0202/2: the provision cited is not in the official text -/
noncomputable def f_f9f2e7458c10 : Fault := { id := "f9f2e7458c10", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-040-0202», "2", some 1⟩, words := "ORS 79.0516(2)(h)", evidence := .inactive States.OR.Code.T79.«s79.0516» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-040-0202/3: the provision cited is not in the official text -/
noncomputable def f_6dee9298b39e : Fault := { id := "6dee9298b39e", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-040-0202», "3", some 14⟩, words := "ORS 79.0516(2)(h)", evidence := .inactive States.OR.Code.T79.«s79.0516» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-040-0103: the provision cited is not in the official text -/
noncomputable def f_c45323249a6b : Fault := { id := "c45323249a6b", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-040-0103», "", none⟩, words := "ORS 79.0521(1)", evidence := .inactive States.OR.Code.T79.«s79.0521» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-001-0050/4: the provision cited is repealed or renumbered -/
noncomputable def f_0a5adf9bdc0e : Fault := { id := "0a5adf9bdc0e", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-001-0050», "4", some 3⟩, words := "ORS 79.1050", evidence := .inactive States.OR.Code.T79.«s79.1050» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-135-0020/4: the provision cited is repealed or renumbered -/
noncomputable def f_a2444bd936eb : Fault := { id := "a2444bd936eb", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-135-0020», "4", some 3⟩, words := "ORS 79.1050", evidence := .inactive States.OR.Code.T79.«s79.1050» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t90/s90.860/6: Live definition cites ORS 79.1050, which was repealed in 2001. -/
noncomputable def f_a1d943054cbe : Fault := { id := "a1d943054cbe", kind := .refToInactive, site := ⟨States.OR.Code.T90.«s90.860», "6", some 5⟩, words := "ORS 79.1050", evidence := .inactive States.OR.Code.T79.«s79.1050» "", note := "Live definition cites ORS 79.1050, which was repealed in 2001." }
/-- /us/or/code/t90/s90.860/5: Live definition cites ORS 79.1070, which was repealed in 2001. -/
noncomputable def f_c980d11e2a73 : Fault := { id := "c980d11e2a73", kind := .refToInactive, site := ⟨States.OR.Code.T90.«s90.860», "5", some 4⟩, words := "ORS 79.1070", evidence := .inactive States.OR.Code.T79.«s79.1070» "", note := "Live definition cites ORS 79.1070, which was repealed in 2001." }
/-- /us/or/admin/t160/s160-050-0160/3: the provision cited is repealed or renumbered -/
noncomputable def f_cd9bc7e084c3 : Fault := { id := "cd9bc7e084c3", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0160», "3", some 4⟩, words := "ORS 79.4010", evidence := .inactive States.OR.Code.T79.«s79.4010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-050-0180: the provision cited is not in the official text -/
noncomputable def f_d587ab71f9db : Fault := { id := "d587ab71f9db", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0180», "", none⟩, words := "79.6020(4)", evidence := .inactive States.OR.Code.T79.«s79.6020» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-050-0180: the provision cited is not in the official text -/
noncomputable def f_bdfe0518eb74 : Fault := { id := "bdfe0518eb74", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0180», "", none⟩, words := "79.6020(5)", evidence := .inactive States.OR.Code.T79.«s79.6020» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-050-0220: the provision cited is not in the official text -/
noncomputable def f_60b9296f7423 : Fault := { id := "60b9296f7423", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0220», "", none⟩, words := "79.6070(1)", evidence := .inactive States.OR.Code.T79.«s79.6070» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-050-0190/1: the provision cited is repealed or renumbered -/
noncomputable def f_324dc7e4837c : Fault := { id := "324dc7e4837c", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0190», "1", some 0⟩, words := "ORS 80.100", evidence := .inactive States.OR.Code.T80.«s80.100» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-050-0200/4: the provision cited is repealed or renumbered -/
noncomputable def f_3d33436f33e7 : Fault := { id := "3d33436f33e7", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0200», "4", some 80⟩, words := "ORS 80.115", evidence := .inactive States.OR.Code.T80.«s80.115» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-050-0210/10: the provision cited is repealed or renumbered -/
noncomputable def f_4ff14339dc6a : Fault := { id := "4ff14339dc6a", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0210», "10", some 9⟩, words := "ORS 80.115", evidence := .inactive States.OR.Code.T80.«s80.115» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-050-0210/9: the provision cited is not in the official text -/
noncomputable def f_68a5c80408ae : Fault := { id := "68a5c80408ae", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-050-0210», "9", some 8⟩, words := "ORS 80.115(4)", evidence := .inactive States.OR.Code.T80.«s80.115» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-024-0030/11: the provision cited is repealed or renumbered -/
noncomputable def f_a87becf25f36 : Fault := { id := "a87becf25f36", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-024-0030», "11", some 25⟩, words := "ORS 801.405", evidence := .inactive States.OR.Code.T801.«s801.405» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-024-0050/4/e: the provision cited is not in the official text -/
noncomputable def f_88d6c3b3252e : Fault := { id := "88d6c3b3252e", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-024-0050», "4/e", some 19⟩, words := "ORS 801.405(2)", evidence := .inactive States.OR.Code.T801.«s801.405» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t737/s737-015-0010: the provision cited is repealed or renumbered -/
noncomputable def f_46a7e4cf76a7 : Fault := { id := "46a7e4cf76a7", kind := .refToInactive, site := ⟨States.OR.Admin.T737.«s737-015-0010», "", none⟩, words := "ORS 802.345", evidence := .inactive States.OR.Code.T802.«s802.345» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-040-0000/7/i: the provision cited is repealed or renumbered -/
noncomputable def f_a92c061d8762 : Fault := { id := "a92c061d8762", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-040-0000», "7/i", some 20⟩, words := "ORS 805.117", evidence := .inactive States.OR.Code.T805.«s805.117» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-046-0010/4/b/C: the provision cited is repealed or renumbered -/
noncomputable def f_2491752c8fba : Fault := { id := "2491752c8fba", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-046-0010», "4/b/C", some 10⟩, words := "ORS 805.117", evidence := .inactive States.OR.Code.T805.«s805.117» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-001-0025: the provision cited is repealed or renumbered -/
noncomputable def f_f21dcafc72a5 : Fault := { id := "f21dcafc72a5", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-001-0025», "", none⟩, words := "ORS 806.014", evidence := .inactive States.OR.Code.T806.«s806.014» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-001-0005: the provision cited is repealed or renumbered -/
noncomputable def f_87e3b7d428d8 : Fault := { id := "87e3b7d428d8", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-001-0005», "", none⟩, words := "ORS 806.016", evidence := .inactive States.OR.Code.T806.«s806.016» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-001-0025/4: the provision cited is repealed or renumbered -/
noncomputable def f_fa68dc5c2612 : Fault := { id := "fa68dc5c2612", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-001-0025», "4", some 18⟩, words := "ORS 806.016", evidence := .inactive States.OR.Code.T806.«s806.016» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-001-0020/4: the provision cited is not in the official text -/
noncomputable def f_ee3a5a61b710 : Fault := { id := "ee3a5a61b710", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-001-0020», "4", some 9⟩, words := "ORS 806.016(4)", evidence := .inactive States.OR.Code.T806.«s806.016» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-050-0080/5: the provision cited is not in the official text -/
noncomputable def f_bb4a79cd57bf : Fault := { id := "bb4a79cd57bf", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-050-0080», "5", some 19⟩, words := "ORS 806.220(1)(a)", evidence := .inactive States.OR.Code.T806.«s806.220» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-062-0290/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_1d6c6f51bf42 : Fault := { id := "1d6c6f51bf42", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-062-0290», "2/b", some 5⟩, words := "807.375", evidence := .inactive States.OR.Code.T807.«s807.375» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-074-0070/2: the provision cited is repealed or renumbered -/
noncomputable def f_99704bc4872d : Fault := { id := "99704bc4872d", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-074-0070», "2", some 1⟩, words := "809.410", evidence := .inactive States.OR.Code.T809.«s809.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-010-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_20880a25c1fb : Fault := { id := "20880a25c1fb", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-010-0030», "1", some 0⟩, words := "809.413", evidence := .inactive States.OR.Code.T809.«s809.413» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-053-0050/3/h: the provision cited is repealed or renumbered -/
noncomputable def f_32af14693e3a : Fault := { id := "32af14693e3a", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-053-0050», "3/h", some 15⟩, words := "ORS 809.660", evidence := .inactive States.OR.Code.T809.«s809.660» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-160-0075/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_5d363f056525 : Fault := { id := "5d363f056525", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-160-0075», "3/c", some 10⟩, words := "ORS 809.660", evidence := .inactive States.OR.Code.T809.«s809.660» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t737/s737-015-0070/5/b: the provision cited is repealed or renumbered -/
noncomputable def f_62261737619b : Fault := { id := "62261737619b", kind := .refToInactive, site := ⟨States.OR.Admin.T737.«s737-015-0070», "5/b", some 30⟩, words := "ORS 809.660", evidence := .inactive States.OR.Code.T809.«s809.660» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t810/s810.530/7: Live authority cites ORS 810.440, renumbered to ORS 810.448 in 2013. -/
noncomputable def f_451c315bf8b3 : Fault := { id := "451c315bf8b3", kind := .refToInactive, site := ⟨States.OR.Code.T810.«s810.530», "7", some 57⟩, words := "ORS 810.440", evidence := .inactive States.OR.Code.T810.«s810.440» "", note := "Live authority cites ORS 810.440, renumbered to ORS 810.448 in 2013." }
/-- /us/or/admin/t735/s735-064-0100/1/f: the provision cited is repealed or renumbered -/
noncomputable def f_1b56cf74df5f : Fault := { id := "1b56cf74df5f", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-064-0100», "1/f", some 6⟩, words := "811.481", evidence := .inactive States.OR.Code.T811.«s811.481» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t573/s573-050-0025/16/a: the provision cited is repealed or renumbered -/
noncomputable def f_830bf0c2251f : Fault := { id := "830bf0c2251f", kind := .refToInactive, site := ⟨States.OR.Admin.T573.«s573-050-0025», "16/a", some 24⟩, words := "811.640", evidence := .inactive States.OR.Code.T811.«s811.640» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t735/s735-024-0025/5/f: the provision cited is repealed or renumbered -/
noncomputable def f_84ed7259aea3 : Fault := { id := "84ed7259aea3", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-024-0025», "5/f", some 20⟩, words := "ORS 819.020", evidence := .inactive States.OR.Code.T819.«s819.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-550-0000/1: the provision cited is repealed or renumbered -/
noncomputable def f_32641b2e7605 : Fault := { id := "32641b2e7605", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-550-0000», "1", some 0⟩, words := "ORS 820.510", evidence := .inactive States.OR.Code.T820.«s820.510» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-550-0010/2: the provision cited is not in the official text -/
noncomputable def f_0cddb880c13f : Fault := { id := "0cddb880c13f", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-550-0010», "2", some 1⟩, words := "ORS 820.510(b)", evidence := .inactive States.OR.Code.T820.«s820.510» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-010-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_c37fa00c4138 : Fault := { id := "c37fa00c4138", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-010-0030», "1", some 0⟩, words := "ORS 825.412", evidence := .inactive States.OR.Code.T825.«s825.412» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t738/s738-040-0010/3: the provision cited is repealed or renumbered -/
noncomputable def f_8b3f787dc1b6 : Fault := { id := "8b3f787dc1b6", kind := .refToInactive, site := ⟨States.OR.Admin.T738.«s738-040-0010», "3", some 2⟩, words := "ORS 835.080", evidence := .inactive States.OR.Code.T835.«s835.080» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t738/s738-015-0060/2/f: the provision cited is repealed or renumbered -/
noncomputable def f_8cb4500a7ebb : Fault := { id := "8cb4500a7ebb", kind := .refToInactive, site := ⟨States.OR.Admin.T738.«s738-015-0060», "2/f", some 7⟩, words := "ORS 837.020", evidence := .inactive States.OR.Code.T837.«s837.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t738/s738-140-0020/1: the provision cited is repealed or renumbered -/
noncomputable def f_c153e23f6d35 : Fault := { id := "c153e23f6d35", kind := .refToInactive, site := ⟨States.OR.Admin.T738.«s738-140-0020», "1", some 0⟩, words := "ORS 837.020", evidence := .inactive States.OR.Code.T837.«s837.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t738/s738-140-0020/1: the provision cited is repealed or renumbered -/
noncomputable def f_6d07b91f4759 : Fault := { id := "6d07b91f4759", kind := .refToInactive, site := ⟨States.OR.Admin.T738.«s738-140-0020», "1", some 0⟩, words := "837.025", evidence := .inactive States.OR.Code.T837.«s837.025» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t441/s441-730-0246: the provision cited is repealed or renumbered -/
noncomputable def f_7924e4bbdc1d : Fault := { id := "7924e4bbdc1d", kind := .refToInactive, site := ⟨States.OR.Admin.T441.«s441-730-0246», "", none⟩, words := "ORS 86.737", evidence := .inactive States.OR.Code.T86.«s86.737» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-020-0800/5/c: the provision cited is repealed or renumbered -/
noncomputable def f_65ad39f5c78c : Fault := { id := "65ad39f5c78c", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-020-0800», "5/c", some 7⟩, words := "ORS 86.790", evidence := .inactive States.OR.Code.T86.«s86.790» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-045-0060/7: the provision cited is not in the official text -/
noncomputable def f_04484f75a4c8 : Fault := { id := "04484f75a4c8", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-045-0060», "7", some 17⟩, words := "ORS 87.245(1)", evidence := .inactive States.OR.Code.T87.«s87.245» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-060-0105/33: the provision cited is repealed or renumbered -/
noncomputable def f_2717c78bbca8 : Fault := { id := "2717c78bbca8", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-060-0105», "33", some 40⟩, words := "90.532", evidence := .inactive States.OR.Code.T90.«s90.532» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-027-0010/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_61391b121ed8 : Fault := { id := "61391b121ed8", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-027-0010», "2/a", some 2⟩, words := "ORS 90.760", evidence := .inactive States.OR.Code.T90.«s90.760» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-009-0005/7/a: the provision cited is repealed or renumbered -/
noncomputable def f_6d377653b18c : Fault := { id := "6d377653b18c", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-009-0005», "7/a", some 12⟩, words := "ORS 90.815", evidence := .inactive States.OR.Code.T90.«s90.815» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-027-0010/2/c: the provision cited is repealed or renumbered -/
noncomputable def f_76c6f71ebce6 : Fault := { id := "76c6f71ebce6", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-027-0010», "2/c", some 4⟩, words := "ORS 90.815", evidence := .inactive States.OR.Code.T90.«s90.815» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-005-0030: the provision cited is repealed or renumbered -/
noncomputable def f_cd8dcc52dfbe : Fault := { id := "cd8dcc52dfbe", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-005-0030», "", none⟩, words := "91.886", evidence := .inactive States.OR.Code.T91.«s91.886» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t92/s92.337/2: Cites ORS 92.820, which was renumbered to ORS 92.339. -/
noncomputable def f_14d750d5f12a : Fault := { id := "14d750d5f12a", kind := .refToInactive, site := ⟨States.OR.Code.T92.«s92.337», "2", some 9⟩, words := "92.820", evidence := .inactive States.OR.Code.T92.«s92.820» "", note := "Cites ORS 92.820, which was renumbered to ORS 92.339." }
/-- /us/or/admin/t836/s836-080-0340/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_7ea203b681d8 : Fault := { id := "7ea203b681d8", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-080-0340», "2/a", some 6⟩, words := "94.004", evidence := .inactive States.OR.Code.T94.«s94.004» "", note := "the provision cited is repealed or renumbered" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_4a2c0bc2d6a9, f_d528a86fa021, f_30b4b6e927fe, f_03fb2a29535c, f_3ce6c1cb761a, f_a5697e71d7a7, f_3f95468744a9, f_f78953746035, f_1fd6482e4db3, f_20f30a40016b].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_a6d8f1b17fc7, f_2ce499581b68, f_025e704666e4, f_a5007260690f, f_e3c68201feb2, f_0b341ea557ab, f_12b58d76b356, f_bf6a39f11207, f_8f40b5342d6d, f_a0bebca6783e].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_5b0a6f6e9173, f_d74b44d2b690, f_88b8bcdd9062, f_f7a21c3d7c26, f_a10ddd8dff38, f_5d34f98702af, f_3717d1d50977, f_fa4e8e033b64, f_fab0339ba387, f_8eadccc85f3f].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_785bcb0fd060, f_a58a01d35dc9, f_a5955807de22, f_c39878059399, f_60f6bac9ad43, f_ea229636665a, f_3d3b42d0e400, f_01dbd452138f, f_1a03a710a6ec, f_d90968e1c3a9].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_9f5363c17941, f_b63e5d28bdc3, f_2eca3e431dbf, f_f9f2e7458c10, f_6dee9298b39e, f_c45323249a6b, f_0a5adf9bdc0e, f_a2444bd936eb, f_a1d943054cbe, f_c980d11e2a73].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_cd9bc7e084c3, f_d587ab71f9db, f_bdfe0518eb74, f_60b9296f7423, f_324dc7e4837c, f_3d33436f33e7, f_4ff14339dc6a, f_68a5c80408ae, f_a87becf25f36, f_88d6c3b3252e].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_46a7e4cf76a7, f_a92c061d8762, f_2491752c8fba, f_f21dcafc72a5, f_87e3b7d428d8, f_fa68dc5c2612, f_ee3a5a61b710, f_bb4a79cd57bf, f_1d6c6f51bf42, f_99704bc4872d].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_20880a25c1fb, f_32af14693e3a, f_5d363f056525, f_62261737619b, f_451c315bf8b3, f_1b56cf74df5f, f_830bf0c2251f, f_84ed7259aea3, f_32641b2e7605, f_0cddb880c13f].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_c37fa00c4138, f_8b3f787dc1b6, f_8cb4500a7ebb, f_c153e23f6d35, f_6d07b91f4759, f_7924e4bbdc1d, f_65ad39f5c78c, f_04484f75a4c8, f_2717c78bbca8, f_61391b121ed8].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_6d377653b18c, f_76c6f71ebce6, f_cd8dcc52dfbe, f_14d750d5f12a, f_7ea203b681d8].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_4a2c0bc2d6a9, f_d528a86fa021, f_30b4b6e927fe, f_03fb2a29535c, f_3ce6c1cb761a, f_a5697e71d7a7, f_3f95468744a9, f_f78953746035, f_1fd6482e4db3, f_20f30a40016b, f_a6d8f1b17fc7, f_2ce499581b68, f_025e704666e4, f_a5007260690f, f_e3c68201feb2, f_0b341ea557ab, f_12b58d76b356, f_bf6a39f11207, f_8f40b5342d6d, f_a0bebca6783e, f_5b0a6f6e9173, f_d74b44d2b690, f_88b8bcdd9062, f_f7a21c3d7c26, f_a10ddd8dff38, f_5d34f98702af, f_3717d1d50977, f_fa4e8e033b64, f_fab0339ba387, f_8eadccc85f3f, f_785bcb0fd060, f_a58a01d35dc9, f_a5955807de22, f_c39878059399, f_60f6bac9ad43, f_ea229636665a, f_3d3b42d0e400, f_01dbd452138f, f_1a03a710a6ec, f_d90968e1c3a9, f_9f5363c17941, f_b63e5d28bdc3, f_2eca3e431dbf, f_f9f2e7458c10, f_6dee9298b39e, f_c45323249a6b, f_0a5adf9bdc0e, f_a2444bd936eb, f_a1d943054cbe, f_c980d11e2a73, f_cd9bc7e084c3, f_d587ab71f9db, f_bdfe0518eb74, f_60b9296f7423, f_324dc7e4837c, f_3d33436f33e7, f_4ff14339dc6a, f_68a5c80408ae, f_a87becf25f36, f_88d6c3b3252e, f_46a7e4cf76a7, f_a92c061d8762, f_2491752c8fba, f_f21dcafc72a5, f_87e3b7d428d8, f_fa68dc5c2612, f_ee3a5a61b710, f_bb4a79cd57bf, f_1d6c6f51bf42, f_99704bc4872d, f_20880a25c1fb, f_32af14693e3a, f_5d363f056525, f_62261737619b, f_451c315bf8b3, f_1b56cf74df5f, f_830bf0c2251f, f_84ed7259aea3, f_32641b2e7605, f_0cddb880c13f, f_c37fa00c4138, f_8b3f787dc1b6, f_8cb4500a7ebb, f_c153e23f6d35, f_6d07b91f4759, f_7924e4bbdc1d, f_65ad39f5c78c, f_04484f75a4c8, f_2717c78bbca8, f_61391b121ed8, f_6d377653b18c, f_76c6f71ebce6, f_cd8dcc52dfbe, f_14d750d5f12a, f_7ea203b681d8]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_4a2c0bc2d6a9, f_d528a86fa021, f_30b4b6e927fe, f_03fb2a29535c, f_3ce6c1cb761a, f_a5697e71d7a7, f_3f95468744a9, f_f78953746035, f_1fd6482e4db3, f_20f30a40016b, f_a6d8f1b17fc7, f_2ce499581b68, f_025e704666e4, f_a5007260690f, f_e3c68201feb2, f_0b341ea557ab, f_12b58d76b356, f_bf6a39f11207, f_8f40b5342d6d, f_a0bebca6783e, f_5b0a6f6e9173, f_d74b44d2b690, f_88b8bcdd9062, f_f7a21c3d7c26, f_a10ddd8dff38, f_5d34f98702af, f_3717d1d50977, f_fa4e8e033b64, f_fab0339ba387, f_8eadccc85f3f, f_785bcb0fd060, f_a58a01d35dc9, f_a5955807de22, f_c39878059399, f_60f6bac9ad43, f_ea229636665a, f_3d3b42d0e400, f_01dbd452138f, f_1a03a710a6ec, f_d90968e1c3a9, f_9f5363c17941, f_b63e5d28bdc3, f_2eca3e431dbf, f_f9f2e7458c10, f_6dee9298b39e, f_c45323249a6b, f_0a5adf9bdc0e, f_a2444bd936eb, f_a1d943054cbe, f_c980d11e2a73, f_cd9bc7e084c3, f_d587ab71f9db, f_bdfe0518eb74, f_60b9296f7423, f_324dc7e4837c, f_3d33436f33e7, f_4ff14339dc6a, f_68a5c80408ae, f_a87becf25f36, f_88d6c3b3252e, f_46a7e4cf76a7, f_a92c061d8762, f_2491752c8fba, f_f21dcafc72a5, f_87e3b7d428d8, f_fa68dc5c2612, f_ee3a5a61b710, f_bb4a79cd57bf, f_1d6c6f51bf42, f_99704bc4872d, f_20880a25c1fb, f_32af14693e3a, f_5d363f056525, f_62261737619b, f_451c315bf8b3, f_1b56cf74df5f, f_830bf0c2251f, f_84ed7259aea3, f_32641b2e7605, f_0cddb880c13f, f_c37fa00c4138, f_8b3f787dc1b6, f_8cb4500a7ebb, f_c153e23f6d35, f_6d07b91f4759, f_7924e4bbdc1d, f_65ad39f5c78c, f_04484f75a4c8, f_2717c78bbca8, f_61391b121ed8, f_6d377653b18c, f_76c6f71ebce6, f_cd8dcc52dfbe, f_14d750d5f12a, f_7ea203b681d8].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F19
