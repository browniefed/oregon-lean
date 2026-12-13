import UsLaw.Kernel.Fault
import States.OR.Admin.T141.S0
import States.OR.Admin.T141.S1
import States.OR.Admin.T150.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T250.S0
import States.OR.Admin.T259.S0
import States.OR.Admin.T330.S0
import States.OR.Admin.T333.S1
import States.OR.Admin.T340.S0
import States.OR.Admin.T340.S1
import States.OR.Admin.T411.S3
import States.OR.Admin.T437.S1
import States.OR.Admin.T603.S0
import States.OR.Admin.T603.S2
import States.OR.Admin.T603.S3
import States.OR.Admin.T603.S4
import States.OR.Admin.T603.S5
import States.OR.Admin.T619.S0
import States.OR.Admin.T629.S0
import States.OR.Admin.T629.S1
import States.OR.Admin.T632.S0
import States.OR.Admin.T635.S0
import States.OR.Admin.T635.S1
import States.OR.Admin.T635.S3
import States.OR.Admin.T635.S4
import States.OR.Admin.T643.S0
import States.OR.Admin.T645.S0
import States.OR.Admin.T646.S0
import States.OR.Admin.T664.S0
import States.OR.Admin.T690.S0
import States.OR.Admin.T690.S1
import States.OR.Admin.T690.S3
import States.OR.Admin.T695.S0
import States.OR.Admin.T837.S0
import States.OR.Admin.T839.S1
import States.OR.Code.T475B.S0
import States.OR.Code.T475B.S1
import States.OR.Code.T476.S0
import States.OR.Code.T477.S0
import States.OR.Code.T480.S0
import States.OR.Code.T481.S0
import States.OR.Code.T482.S0
import States.OR.Code.T483.S0
import States.OR.Code.T486.S0
import States.OR.Code.T488.S0
import States.OR.Code.T496.S0
import States.OR.Code.T498.S0
import States.OR.Code.T506.S0
import States.OR.Code.T508.S0
import States.OR.Code.T509.S0
import States.OR.Code.T517.S0
import States.OR.Code.T520.S0
import States.OR.Code.T527.S0
import States.OR.Code.T530.S0
import States.OR.Code.T536.S0
import States.OR.Code.T537.S0
import States.OR.Code.T540.S0
import States.OR.Code.T541.S0
import States.OR.Code.T561.S0
import States.OR.Code.T568.S0
import States.OR.Code.T570.S0
import States.OR.Code.T576.S0

namespace States.OR.Faults.RefToInactive.F15
open UsLaw

/-- /us/or/admin/t213/s213-021-0002/3: the provision cited is repealed or renumbered -/
noncomputable def f_936236961956 : Fault := { id := "936236961956", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-021-0002», "3", some 2⟩, words := "ORS 475B.371", evidence := .inactive States.OR.Code.T475B.«s475B.371» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-360-0020/34: the provision cited is repealed or renumbered -/
noncomputable def f_22db178d952d : Fault := { id := "22db178d952d", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-360-0020», "34", some 37⟩, words := "ORS 475B.400 to ORS 475B.525", evidence := .inactive States.OR.Code.T475B.«s475B.400» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-305-0360/1: the provision cited is repealed or renumbered -/
noncomputable def f_da86c83b22df : Fault := { id := "da86c83b22df", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-305-0360», "1", some 0⟩, words := "ORS 475B.491", evidence := .inactive States.OR.Code.T475B.«s475B.491» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t259/s259-008-0005/32: the provision cited is repealed or renumbered -/
noncomputable def f_ff7008ecd4da : Fault := { id := "ff7008ecd4da", kind := .refToInactive, site := ⟨States.OR.Admin.T259.«s259-008-0005», "32", some 65⟩, words := "475B.550 to 475B.590", evidence := .inactive States.OR.Code.T475B.«s475B.550» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t259/s259-008-0005/32: the provision cited is repealed or renumbered -/
noncomputable def f_8d932e453fb0 : Fault := { id := "8d932e453fb0", kind := .refToInactive, site := ⟨States.OR.Admin.T259.«s259-008-0005», "32", some 65⟩, words := "475B.600 to 475B.655", evidence := .inactive States.OR.Code.T475B.«s475B.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-305-0360/3: the provision cited is repealed or renumbered -/
noncomputable def f_f9151d586db4 : Fault := { id := "f9151d586db4", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-305-0360», "3", some 2⟩, words := "ORS 475B.705 to 475B.760", evidence := .inactive States.OR.Code.T475B.«s475B.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-015-0035/8: the provision cited is repealed or renumbered -/
noncomputable def f_a5a15a1acfdd : Fault := { id := "a5a15a1acfdd", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-015-0035», "8", some 27⟩, words := "ORS 475B.919", evidence := .inactive States.OR.Code.T475B.«s475B.919» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-045-0040/3: the provision cited is repealed or renumbered -/
noncomputable def f_8bdb4a78205d : Fault := { id := "8bdb4a78205d", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-045-0040», "3", some 5⟩, words := "ORS 476.310 to 476.320", evidence := .inactive States.OR.Code.T476.«s476.310» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-039-0050/1/h: the provision cited is repealed or renumbered -/
noncomputable def f_9d0772ecc69a : Fault := { id := "9d0772ecc69a", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-039-0050», "1/h", some 8⟩, words := "ORS 476.855", evidence := .inactive States.OR.Code.T476.«s476.855» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t477/s477.855/2/d/A: Live definition reference to ORS 477.027, repealed in 2025. -/
noncomputable def f_860cb0069f14 : Fault := { id := "860cb0069f14", kind := .refToInactive, site := ⟨States.OR.Code.T477.«s477.855», "2/d/A", some 6⟩, words := "477.027", evidence := .inactive States.OR.Code.T477.«s477.027» "", note := "Live definition reference to ORS 477.027, repealed in 2025." }
/-- /us/or/admin/t629/s629-041-0020: the provision cited is repealed or renumbered -/
noncomputable def f_e913d53dcf1b : Fault := { id := "e913d53dcf1b", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-041-0020», "", none⟩, words := "477.285", evidence := .inactive States.OR.Code.T477.«s477.285» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-001-0010/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_92e48e905d6f : Fault := { id := "92e48e905d6f", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-001-0010», "1/b", some 2⟩, words := "ORS 477.490", evidence := .inactive States.OR.Code.T477.«s477.490» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t437/s437-007-0025/62: the provision cited is repealed or renumbered -/
noncomputable def f_5917d18a7655 : Fault := { id := "5917d18a7655", kind := .refToInactive, site := ⟨States.OR.Admin.T437.«s437-007-0025», "62", some 69⟩, words := "ORS 477.505", evidence := .inactive States.OR.Code.T477.«s477.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-037-0077/8: the provision cited is repealed or renumbered -/
noncomputable def f_adc3c52502c5 : Fault := { id := "adc3c52502c5", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-037-0077», "8", some 7⟩, words := "ORS 477.685", evidence := .inactive States.OR.Code.T477.«s477.685» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-016-0095/27/a: the provision cited is repealed or renumbered -/
noncomputable def f_882f2cc63d6b : Fault := { id := "882f2cc63d6b", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-016-0095», "27/a", some 70⟩, words := "ORS 480.110 to 480.165", evidence := .inactive States.OR.Code.T480.«s480.110» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-012-1030/4: the provision cited is not in the official text -/
noncomputable def f_e9d38e4a7185 : Fault := { id := "e9d38e4a7185", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-012-1030», "4", some 3⟩, words := "ORS 480.110(7)", evidence := .inactive States.OR.Code.T480.«s480.110» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-030-0100/1: the provision cited is repealed or renumbered -/
noncomputable def f_b0d01f420c82 : Fault := { id := "b0d01f420c82", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-030-0100», "1", some 0⟩, words := "480.320", evidence := .inactive States.OR.Code.T480.«s480.320» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-001-0015/1: the provision cited is repealed or renumbered -/
noncomputable def f_9e65aed48a3e : Fault := { id := "9e65aed48a3e", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-001-0015», "1", some 0⟩, words := "480.355", evidence := .inactive States.OR.Code.T480.«s480.355» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-039-0050/1/p: the provision cited is repealed or renumbered -/
noncomputable def f_76aac169285f : Fault := { id := "76aac169285f", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-039-0050», "1/p", some 16⟩, words := "ORS 480.355", evidence := .inactive States.OR.Code.T480.«s480.355» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-035-0030/3/a: the provision cited is not in the official text -/
noncomputable def f_3592f95dfb6c : Fault := { id := "3592f95dfb6c", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-035-0030», "3/a", some 39⟩, words := "ORS 481.205(4)", evidence := .inactive States.OR.Code.T481.«s481.205» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-046-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_ccad9a9297d2 : Fault := { id := "ccad9a9297d2", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-046-0010», "2", some 1⟩, words := "ORS 482.010", evidence := .inactive States.OR.Code.T482.«s482.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-046-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_55d1e208c534 : Fault := { id := "55d1e208c534", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-046-0010», "2", some 1⟩, words := "ORS 482.030", evidence := .inactive States.OR.Code.T482.«s482.030» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t437/s437-004-3410/11/c: the provision cited is repealed or renumbered -/
noncomputable def f_c1abca81f873 : Fault := { id := "c1abca81f873", kind := .refToInactive, site := ⟨States.OR.Admin.T437.«s437-004-3410», "11/c", some 102⟩, words := "ORS 483.457", evidence := .inactive States.OR.Code.T483.«s483.457» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-015-0140/10: the provision cited is repealed or renumbered -/
noncomputable def f_62eda9da3120 : Fault := { id := "62eda9da3120", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-015-0140», "10", some 12⟩, words := "ORS 486.011 to 486.680", evidence := .inactive States.OR.Code.T486.«s486.011» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-042-0030/11: the provision cited is repealed or renumbered -/
noncomputable def f_32f420882208 : Fault := { id := "32f420882208", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-042-0030», "11", some 10⟩, words := "ORS 486.050", evidence := .inactive States.OR.Code.T486.«s486.050» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t330/s330-060-0010/11: the provision cited is repealed or renumbered -/
noncomputable def f_5f8c30698622 : Fault := { id := "5f8c30698622", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-060-0010», "11", some 10⟩, words := "ORS 488.705", evidence := .inactive States.OR.Code.T488.«s488.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-001-0205: the provision cited is repealed or renumbered -/
noncomputable def f_36ce6821717f : Fault := { id := "36ce6821717f", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-001-0205», "", none⟩, words := "ORS 496.715", evidence := .inactive States.OR.Code.T496.«s496.715» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-033-0220/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_56a7d791a873 : Fault := { id := "56a7d791a873", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-033-0220», "2/a", some 2⟩, words := "ORS 498.248 through 498.268", evidence := .inactive States.OR.Code.T498.«s498.248» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-100-0135/2/d/A: the provision cited is repealed or renumbered -/
noncomputable def f_7e77b989b7fc : Fault := { id := "7e77b989b7fc", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-100-0135», "2/d/A", some 11⟩, words := "ORS 498.351", evidence := .inactive States.OR.Code.T498.«s498.351» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-006-0232: the provision cited is repealed or renumbered -/
noncomputable def f_4f304a1e4c2d : Fault := { id := "4f304a1e4c2d", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-006-0232», "", none⟩, words := "ORS 506.660", evidence := .inactive States.OR.Code.T506.«s506.660» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-006-1085/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_c420105444dc : Fault := { id := "c420105444dc", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-006-1085», "1/a", some 1⟩, words := "ORS 508.792", evidence := .inactive States.OR.Code.T508.«s508.792» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-005-0415/2: the provision cited is repealed or renumbered -/
noncomputable def f_bb256c98ca3a : Fault := { id := "bb256c98ca3a", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-005-0415», "2", some 1⟩, words := "ORS 509.260", evidence := .inactive States.OR.Code.T509.«s509.260» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-100-0135/2/d/A: the provision cited is repealed or renumbered -/
noncomputable def f_dc5094f66574 : Fault := { id := "dc5094f66574", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-100-0135», "2/d/A", some 11⟩, words := "509.605", evidence := .inactive States.OR.Code.T509.«s509.605» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-100-0135/2/d/B: the provision cited is repealed or renumbered -/
noncomputable def f_5852e12fb0cc : Fault := { id := "5852e12fb0cc", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-100-0135», "2/d/B", some 12⟩, words := "509.615", evidence := .inactive States.OR.Code.T509.«s509.615» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-085-0694/4/d/A: the provision cited is repealed or renumbered -/
noncomputable def f_fa2fbbf15081 : Fault := { id := "fa2fbbf15081", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-085-0694», "4/d/A", some 18⟩, words := "ORS 517.700", evidence := .inactive States.OR.Code.T517.«s517.700» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-035-0060/2/e: the provision cited is repealed or renumbered -/
noncomputable def f_402be1e14cc5 : Fault := { id := "402be1e14cc5", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-035-0060», "2/e", some 6⟩, words := "ORS 517.700 to 517.950", evidence := .inactive States.OR.Code.T517.«s517.700» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-420-0100/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_00ac82a6e357 : Fault := { id := "00ac82a6e357", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-420-0100», "2/a", some 2⟩, words := "517.960 through 517.976", evidence := .inactive States.OR.Code.T517.«s517.960» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-010-0008/57: the provision cited is repealed or renumbered -/
noncomputable def f_a2c109312b3a : Fault := { id := "a2c109312b3a", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-010-0008», "57", some 66⟩, words := "520.015", evidence := .inactive States.OR.Code.T520.«s520.015» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-010-0163: the provision cited is repealed or renumbered -/
noncomputable def f_8164d948f252 : Fault := { id := "8164d948f252", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-010-0163», "", none⟩, words := "520.015", evidence := .inactive States.OR.Code.T520.«s520.015» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-010-0165: the provision cited is repealed or renumbered -/
noncomputable def f_b61076dae447 : Fault := { id := "b61076dae447", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-010-0165», "", none⟩, words := "ORS 520.115", evidence := .inactive States.OR.Code.T520.«s520.115» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-672-0100/1/e: the provision cited is not in the official text -/
noncomputable def f_a7752f566770 : Fault := { id := "a7752f566770", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-672-0100», "1/e", some 5⟩, words := "ORS 527.662(13)", evidence := .inactive States.OR.Code.T527.«s527.662» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-122-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_c3dcfdcfdfcb : Fault := { id := "c3dcfdcfdfcb", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-122-0030», "1", some 0⟩, words := "ORS 530.450 through 530.520", evidence := .inactive States.OR.Code.T530.«s530.450» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-020-0040/5: the provision cited is repealed or renumbered -/
noncomputable def f_6b6ff401230b : Fault := { id := "6b6ff401230b", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-020-0040», "5", some 15⟩, words := "ORS 530.450", evidence := .inactive States.OR.Code.T530.«s530.450» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-002-0225/5/g: the provision cited is not in the official text -/
noncomputable def f_2865e4a60d3d : Fault := { id := "2865e4a60d3d", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-002-0225», "5/g", some 11⟩, words := "ORS 536.060(1)(n)", evidence := .inactive States.OR.Code.T536.«s536.060» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-040-0105/6: the provision cited is repealed or renumbered -/
noncomputable def f_b0138d2d3e60 : Fault := { id := "b0138d2d3e60", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-040-0105», "6", some 5⟩, words := "ORS 536.137", evidence := .inactive States.OR.Code.T536.«s536.137» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-076-0005: the provision cited is repealed or renumbered -/
noncomputable def f_57cae0d14f69 : Fault := { id := "57cae0d14f69", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-076-0005», "", none⟩, words := "ORS 536.325", evidence := .inactive States.OR.Code.T536.«s536.325» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-400-0000/3: the provision cited is repealed or renumbered -/
noncomputable def f_4af7ba4520b5 : Fault := { id := "4af7ba4520b5", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-400-0000», "3", some 5⟩, words := "ORS 536.430", evidence := .inactive States.OR.Code.T536.«s536.430» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-028-0010/3: the provision cited is repealed or renumbered -/
noncomputable def f_3ee921f84874 : Fault := { id := "3ee921f84874", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-028-0010», "3", some 2⟩, words := "ORS 537.599", evidence := .inactive States.OR.Code.T537.«s537.599» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-002-0023/1: the provision cited is repealed or renumbered -/
noncomputable def f_d26679f1c67a : Fault := { id := "d26679f1c67a", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-002-0023», "1", some 0⟩, words := "ORS 537.792", evidence := .inactive States.OR.Code.T537.«s537.792» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-037-0077/2: the provision cited is repealed or renumbered -/
noncomputable def f_c8646b4a444a : Fault := { id := "c8646b4a444a", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-037-0077», "2", some 1⟩, words := "ORS 540.350 to 540.390", evidence := .inactive States.OR.Code.T540.«s540.350» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t695/s695-050-0045: the provision cited is repealed or renumbered -/
noncomputable def f_735c4c20d3ce : Fault := { id := "735c4c20d3ce", kind := .refToInactive, site := ⟨States.OR.Admin.T695.«s695-050-0045», "", none⟩, words := "ORS 541.350 through 541.420", evidence := .inactive States.OR.Code.T541.«s541.350» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-410-0050/2/b/H: the provision cited is not in the official text -/
noncomputable def f_b9f3b77c65aa : Fault := { id := "b9f3b77c65aa", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-410-0050», "2/b/H", some 16⟩, words := "ORS 541.355(2)(b)(C)", evidence := .inactive States.OR.Code.T541.«s541.355» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t690/s690-018-0040/25/b: the provision cited is repealed or renumbered -/
noncomputable def f_b56c8e53df30 : Fault := { id := "b56c8e53df30", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-018-0040», "25/b", some 39⟩, words := "ORS 541.375", evidence := .inactive States.OR.Code.T541.«s541.375» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-110-0100/1: the provision cited is repealed or renumbered -/
noncomputable def f_e7a6260c4aa7 : Fault := { id := "e7a6260c4aa7", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-110-0100», "1", some 0⟩, words := "ORS 541.423", evidence := .inactive States.OR.Code.T541.«s541.423» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-110-0200/2: the provision cited is repealed or renumbered -/
noncomputable def f_74c74f2abd8a : Fault := { id := "74c74f2abd8a", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-110-0200», "2", some 1⟩, words := "ORS 541.423", evidence := .inactive States.OR.Code.T541.«s541.423» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-110-0200/3: the provision cited is repealed or renumbered -/
noncomputable def f_7dd1d426d657 : Fault := { id := "7dd1d426d657", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-110-0200», "3", some 2⟩, words := "ORS 541.423", evidence := .inactive States.OR.Code.T541.«s541.423» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-110-0700/1: the provision cited is repealed or renumbered -/
noncomputable def f_814046b652e6 : Fault := { id := "814046b652e6", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-110-0700», "1", some 0⟩, words := "ORS 541.423", evidence := .inactive States.OR.Code.T541.«s541.423» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-022-0050/1/e: the provision cited is repealed or renumbered -/
noncomputable def f_8191324f751b : Fault := { id := "8191324f751b", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-022-0050», "1/e", some 5⟩, words := "ORS 541.423", evidence := .inactive States.OR.Code.T541.«s541.423» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0010: the provision cited is repealed or renumbered -/
noncomputable def f_a1d828a38b4c : Fault := { id := "a1d828a38b4c", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0010», "", none⟩, words := "ORS 541.600", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0010/3: the provision cited is repealed or renumbered -/
noncomputable def f_4d7bc98a1d56 : Fault := { id := "4d7bc98a1d56", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0010», "3", some 2⟩, words := "ORS 541.600 to 541.855", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0015/2: the provision cited is repealed or renumbered -/
noncomputable def f_ccad7dec455c : Fault := { id := "ccad7dec455c", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0015», "2", some 1⟩, words := "ORS 541.600", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_3b02e3f16622 : Fault := { id := "3b02e3f16622", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0030», "1", some 0⟩, words := "ORS 541.600 through 541.855", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0030/2: the provision cited is repealed or renumbered -/
noncomputable def f_ac3d1e69e76c : Fault := { id := "ac3d1e69e76c", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0030», "2", some 1⟩, words := "ORS 541.600 through 541.855", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0040/1: the provision cited is repealed or renumbered -/
noncomputable def f_9aaa56b668fb : Fault := { id := "9aaa56b668fb", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0040», "1", some 0⟩, words := "ORS 541.600 through 541.855", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0040/1: the provision cited is repealed or renumbered -/
noncomputable def f_8f2fb0825a0c : Fault := { id := "8f2fb0825a0c", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0040», "1", some 0⟩, words := "ORS 541.600", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0050/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_93dd51557252 : Fault := { id := "93dd51557252", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0050», "1/a", some 1⟩, words := "ORS 541.600 to 541.855", evidence := .inactive States.OR.Code.T541.«s541.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-095-0005/2: the provision cited is repealed or renumbered -/
noncomputable def f_35d00ad8ce48 : Fault := { id := "35d00ad8ce48", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-095-0005», "2", some 1⟩, words := "ORS 541.646", evidence := .inactive States.OR.Code.T541.«s541.646» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-001-0175/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_3a45f00a5725 : Fault := { id := "3a45f00a5725", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-001-0175», "2/b", some 3⟩, words := "561.175", evidence := .inactive States.OR.Code.T561.«s561.175» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0005: the provision cited is repealed or renumbered -/
noncomputable def f_2379f4f3ee3a : Fault := { id := "2379f4f3ee3a", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0005», "", none⟩, words := "ORS 568.350", evidence := .inactive States.OR.Code.T568.«s568.350» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0005: the provision cited is repealed or renumbered -/
noncomputable def f_47ad0805902c : Fault := { id := "47ad0805902c", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0005», "", none⟩, words := "568.360", evidence := .inactive States.OR.Code.T568.«s568.360» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0005/4: the provision cited is repealed or renumbered -/
noncomputable def f_8c6cb233f196 : Fault := { id := "8c6cb233f196", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0005», "4", some 3⟩, words := "ORS 568.360", evidence := .inactive States.OR.Code.T568.«s568.360» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-070-0015: the provision cited is repealed or renumbered -/
noncomputable def f_bc6ae6fd0ed5 : Fault := { id := "bc6ae6fd0ed5", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-070-0015», "", none⟩, words := "ORS 568.480", evidence := .inactive States.OR.Code.T568.«s568.480» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0015: the provision cited is repealed or renumbered -/
noncomputable def f_131bb3e22b26 : Fault := { id := "131bb3e22b26", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0015», "", none⟩, words := "ORS 568.480", evidence := .inactive States.OR.Code.T568.«s568.480» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0015: the provision cited is not in the official text -/
noncomputable def f_1d3f730a1d75 : Fault := { id := "1d3f730a1d75", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0015», "", none⟩, words := "subsection (2) of ORS 568.480", evidence := .inactive States.OR.Code.T568.«s568.480» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-070-0015: the provision cited is repealed or renumbered -/
noncomputable def f_9d180c646ed8 : Fault := { id := "9d180c646ed8", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-070-0015», "", none⟩, words := "ORS 568.515", evidence := .inactive States.OR.Code.T568.«s568.515» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0015: the provision cited is repealed or renumbered -/
noncomputable def f_d29c2459744f : Fault := { id := "d29c2459744f", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0015», "", none⟩, words := "ORS 568.515", evidence := .inactive States.OR.Code.T568.«s568.515» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-070-0020: the provision cited is repealed or renumbered -/
noncomputable def f_a62d52240fe8 : Fault := { id := "a62d52240fe8", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-070-0020», "", none⟩, words := "ORS 568.630", evidence := .inactive States.OR.Code.T568.«s568.630» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0020: the provision cited is repealed or renumbered -/
noncomputable def f_2f9af98d77ab : Fault := { id := "2f9af98d77ab", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0020», "", none⟩, words := "ORS 568.640", evidence := .inactive States.OR.Code.T568.«s568.640» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0020: the provision cited is repealed or renumbered -/
noncomputable def f_68c904a58d0a : Fault := { id := "68c904a58d0a", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0020», "", none⟩, words := "568.650", evidence := .inactive States.OR.Code.T568.«s568.650» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-071-0020: the provision cited is repealed or renumbered -/
noncomputable def f_92d092c6067b : Fault := { id := "92d092c6067b", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-071-0020», "", none⟩, words := "ORS 568.670", evidence := .inactive States.OR.Code.T568.«s568.670» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-054-0045: the provision cited is repealed or renumbered -/
noncomputable def f_8357f4b67f93 : Fault := { id := "8357f4b67f93", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-054-0045», "", none⟩, words := "570.005", evidence := .inactive States.OR.Code.T570.«s570.005» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-052-1300/1: the provision cited is repealed or renumbered -/
noncomputable def f_5559feb2dfcb : Fault := { id := "5559feb2dfcb", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-052-1300», "1", some 0⟩, words := "ORS 570.205", evidence := .inactive States.OR.Code.T570.«s570.205» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-052-1310/5: the provision cited is repealed or renumbered -/
noncomputable def f_7fe04a71dbc6 : Fault := { id := "7fe04a71dbc6", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-052-1310», "5", some 4⟩, words := "ORS 570.205", evidence := .inactive States.OR.Code.T570.«s570.205» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-052-1340/4: the provision cited is repealed or renumbered -/
noncomputable def f_ef83be9e91c7 : Fault := { id := "ef83be9e91c7", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-052-1340», "4", some 3⟩, words := "ORS 570.205", evidence := .inactive States.OR.Code.T570.«s570.205» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t250/s250-010-0660/1/f: the provision cited is repealed or renumbered -/
noncomputable def f_79118bb7bc14 : Fault := { id := "79118bb7bc14", kind := .refToInactive, site := ⟨States.OR.Admin.T250.«s250-010-0660», "1/f", some 6⟩, words := "ORS 570.850", evidence := .inactive States.OR.Code.T570.«s570.850» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-042-0025/1: the provision cited is repealed or renumbered -/
noncomputable def f_76cf5ab52c25 : Fault := { id := "76cf5ab52c25", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-042-0025», "1", some 0⟩, words := "ORS 576.044", evidence := .inactive States.OR.Code.T576.«s576.044» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t645/s645-010-0025: the provision cited is repealed or renumbered -/
noncomputable def f_ff41bd21936e : Fault := { id := "ff41bd21936e", kind := .refToInactive, site := ⟨States.OR.Admin.T645.«s645-010-0025», "", none⟩, words := "ORS 576.155", evidence := .inactive States.OR.Code.T576.«s576.155» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t646/s646-010-0025: the provision cited is repealed or renumbered -/
noncomputable def f_61afaf37ae20 : Fault := { id := "61afaf37ae20", kind := .refToInactive, site := ⟨States.OR.Admin.T646.«s646-010-0025», "", none⟩, words := "ORS 576.155", evidence := .inactive States.OR.Code.T576.«s576.155» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t643/s643-010-0020: the provision cited is not in the official text -/
noncomputable def f_d169c892c286 : Fault := { id := "d169c892c286", kind := .refToInactive, site := ⟨States.OR.Admin.T643.«s643-010-0020», "", none⟩, words := "576.305(10)", evidence := .inactive States.OR.Code.T576.«s576.305» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t643/s643-010-0025: the provision cited is not in the official text -/
noncomputable def f_8c14f5e235e6 : Fault := { id := "8c14f5e235e6", kind := .refToInactive, site := ⟨States.OR.Admin.T643.«s643-010-0025», "", none⟩, words := "576.305(10)", evidence := .inactive States.OR.Code.T576.«s576.305» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t643/s643-001-0000: the provision cited is not in the official text -/
noncomputable def f_1a3357889258 : Fault := { id := "1a3357889258", kind := .refToInactive, site := ⟨States.OR.Admin.T643.«s643-001-0000», "", none⟩, words := "576.305(12)", evidence := .inactive States.OR.Code.T576.«s576.305» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t643/s643-010-0020: the provision cited is not in the official text -/
noncomputable def f_247b034325fe : Fault := { id := "247b034325fe", kind := .refToInactive, site := ⟨States.OR.Admin.T643.«s643-010-0020», "", none⟩, words := "576.305(12)", evidence := .inactive States.OR.Code.T576.«s576.305» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t643/s643-010-0025: the provision cited is not in the official text -/
noncomputable def f_158e9c8e7b2f : Fault := { id := "158e9c8e7b2f", kind := .refToInactive, site := ⟨States.OR.Admin.T643.«s643-010-0025», "", none⟩, words := "576.305(12)", evidence := .inactive States.OR.Code.T576.«s576.305» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t664/s664-001-0000: the provision cited is not in the official text -/
noncomputable def f_0212e430732d : Fault := { id := "0212e430732d", kind := .refToInactive, site := ⟨States.OR.Admin.T664.«s664-001-0000», "", none⟩, words := "576.305(12)", evidence := .inactive States.OR.Code.T576.«s576.305» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-042-0015/10: the provision cited is repealed or renumbered -/
noncomputable def f_ceb9a784da1c : Fault := { id := "ceb9a784da1c", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-042-0015», "10", some 19⟩, words := "ORS 576.372", evidence := .inactive States.OR.Code.T576.«s576.372» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-043-0030/1: the provision cited is not in the official text -/
noncomputable def f_21d691fa7c70 : Fault := { id := "21d691fa7c70", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-043-0030», "1", some 0⟩, words := "ORS 576.425(3)", evidence := .inactive States.OR.Code.T576.«s576.425» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t619/s619-001-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_398e73d36472 : Fault := { id := "398e73d36472", kind := .refToInactive, site := ⟨States.OR.Admin.T619.«s619-001-0030», "1", some 0⟩, words := "ORS 576.753", evidence := .inactive States.OR.Code.T576.«s576.753» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t619/s619-001-0010: the provision cited is not in the official text -/
noncomputable def f_bdd43053795b : Fault := { id := "bdd43053795b", kind := .refToInactive, site := ⟨States.OR.Admin.T619.«s619-001-0010», "", none⟩, words := "576.766(1)", evidence := .inactive States.OR.Code.T576.«s576.766» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t619/s619-001-0020: the provision cited is not in the official text -/
noncomputable def f_e991d2aab746 : Fault := { id := "e991d2aab746", kind := .refToInactive, site := ⟨States.OR.Admin.T619.«s619-001-0020», "", none⟩, words := "576.766(1)", evidence := .inactive States.OR.Code.T576.«s576.766» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t619/s619-001-0030: the provision cited is not in the official text -/
noncomputable def f_3b808644ea7a : Fault := { id := "3b808644ea7a", kind := .refToInactive, site := ⟨States.OR.Admin.T619.«s619-001-0030», "", none⟩, words := "576.766(1)", evidence := .inactive States.OR.Code.T576.«s576.766» "", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_936236961956, f_22db178d952d, f_da86c83b22df, f_ff7008ecd4da, f_8d932e453fb0, f_f9151d586db4, f_a5a15a1acfdd, f_8bdb4a78205d, f_9d0772ecc69a, f_860cb0069f14].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_e913d53dcf1b, f_92e48e905d6f, f_5917d18a7655, f_adc3c52502c5, f_882f2cc63d6b, f_e9d38e4a7185, f_b0d01f420c82, f_9e65aed48a3e, f_76aac169285f, f_3592f95dfb6c].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_ccad9a9297d2, f_55d1e208c534, f_c1abca81f873, f_62eda9da3120, f_32f420882208, f_5f8c30698622, f_36ce6821717f, f_56a7d791a873, f_7e77b989b7fc, f_4f304a1e4c2d].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_c420105444dc, f_bb256c98ca3a, f_dc5094f66574, f_5852e12fb0cc, f_fa2fbbf15081, f_402be1e14cc5, f_00ac82a6e357, f_a2c109312b3a, f_8164d948f252, f_b61076dae447].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_a7752f566770, f_c3dcfdcfdfcb, f_6b6ff401230b, f_2865e4a60d3d, f_b0138d2d3e60, f_57cae0d14f69, f_4af7ba4520b5, f_3ee921f84874, f_d26679f1c67a, f_c8646b4a444a].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_735c4c20d3ce, f_b9f3b77c65aa, f_b56c8e53df30, f_e7a6260c4aa7, f_74c74f2abd8a, f_7dd1d426d657, f_814046b652e6, f_8191324f751b, f_a1d828a38b4c, f_4d7bc98a1d56].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_ccad7dec455c, f_3b02e3f16622, f_ac3d1e69e76c, f_9aaa56b668fb, f_8f2fb0825a0c, f_93dd51557252, f_35d00ad8ce48, f_3a45f00a5725, f_2379f4f3ee3a, f_47ad0805902c].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_8c6cb233f196, f_bc6ae6fd0ed5, f_131bb3e22b26, f_1d3f730a1d75, f_9d180c646ed8, f_d29c2459744f, f_a62d52240fe8, f_2f9af98d77ab, f_68c904a58d0a, f_92d092c6067b].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_8357f4b67f93, f_5559feb2dfcb, f_7fe04a71dbc6, f_ef83be9e91c7, f_79118bb7bc14, f_76cf5ab52c25, f_ff41bd21936e, f_61afaf37ae20, f_d169c892c286, f_8c14f5e235e6].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_1a3357889258, f_247b034325fe, f_158e9c8e7b2f, f_0212e430732d, f_ceb9a784da1c, f_21d691fa7c70, f_398e73d36472, f_bdd43053795b, f_e991d2aab746, f_3b808644ea7a].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_936236961956, f_22db178d952d, f_da86c83b22df, f_ff7008ecd4da, f_8d932e453fb0, f_f9151d586db4, f_a5a15a1acfdd, f_8bdb4a78205d, f_9d0772ecc69a, f_860cb0069f14, f_e913d53dcf1b, f_92e48e905d6f, f_5917d18a7655, f_adc3c52502c5, f_882f2cc63d6b, f_e9d38e4a7185, f_b0d01f420c82, f_9e65aed48a3e, f_76aac169285f, f_3592f95dfb6c, f_ccad9a9297d2, f_55d1e208c534, f_c1abca81f873, f_62eda9da3120, f_32f420882208, f_5f8c30698622, f_36ce6821717f, f_56a7d791a873, f_7e77b989b7fc, f_4f304a1e4c2d, f_c420105444dc, f_bb256c98ca3a, f_dc5094f66574, f_5852e12fb0cc, f_fa2fbbf15081, f_402be1e14cc5, f_00ac82a6e357, f_a2c109312b3a, f_8164d948f252, f_b61076dae447, f_a7752f566770, f_c3dcfdcfdfcb, f_6b6ff401230b, f_2865e4a60d3d, f_b0138d2d3e60, f_57cae0d14f69, f_4af7ba4520b5, f_3ee921f84874, f_d26679f1c67a, f_c8646b4a444a, f_735c4c20d3ce, f_b9f3b77c65aa, f_b56c8e53df30, f_e7a6260c4aa7, f_74c74f2abd8a, f_7dd1d426d657, f_814046b652e6, f_8191324f751b, f_a1d828a38b4c, f_4d7bc98a1d56, f_ccad7dec455c, f_3b02e3f16622, f_ac3d1e69e76c, f_9aaa56b668fb, f_8f2fb0825a0c, f_93dd51557252, f_35d00ad8ce48, f_3a45f00a5725, f_2379f4f3ee3a, f_47ad0805902c, f_8c6cb233f196, f_bc6ae6fd0ed5, f_131bb3e22b26, f_1d3f730a1d75, f_9d180c646ed8, f_d29c2459744f, f_a62d52240fe8, f_2f9af98d77ab, f_68c904a58d0a, f_92d092c6067b, f_8357f4b67f93, f_5559feb2dfcb, f_7fe04a71dbc6, f_ef83be9e91c7, f_79118bb7bc14, f_76cf5ab52c25, f_ff41bd21936e, f_61afaf37ae20, f_d169c892c286, f_8c14f5e235e6, f_1a3357889258, f_247b034325fe, f_158e9c8e7b2f, f_0212e430732d, f_ceb9a784da1c, f_21d691fa7c70, f_398e73d36472, f_bdd43053795b, f_e991d2aab746, f_3b808644ea7a]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_936236961956, f_22db178d952d, f_da86c83b22df, f_ff7008ecd4da, f_8d932e453fb0, f_f9151d586db4, f_a5a15a1acfdd, f_8bdb4a78205d, f_9d0772ecc69a, f_860cb0069f14, f_e913d53dcf1b, f_92e48e905d6f, f_5917d18a7655, f_adc3c52502c5, f_882f2cc63d6b, f_e9d38e4a7185, f_b0d01f420c82, f_9e65aed48a3e, f_76aac169285f, f_3592f95dfb6c, f_ccad9a9297d2, f_55d1e208c534, f_c1abca81f873, f_62eda9da3120, f_32f420882208, f_5f8c30698622, f_36ce6821717f, f_56a7d791a873, f_7e77b989b7fc, f_4f304a1e4c2d, f_c420105444dc, f_bb256c98ca3a, f_dc5094f66574, f_5852e12fb0cc, f_fa2fbbf15081, f_402be1e14cc5, f_00ac82a6e357, f_a2c109312b3a, f_8164d948f252, f_b61076dae447, f_a7752f566770, f_c3dcfdcfdfcb, f_6b6ff401230b, f_2865e4a60d3d, f_b0138d2d3e60, f_57cae0d14f69, f_4af7ba4520b5, f_3ee921f84874, f_d26679f1c67a, f_c8646b4a444a, f_735c4c20d3ce, f_b9f3b77c65aa, f_b56c8e53df30, f_e7a6260c4aa7, f_74c74f2abd8a, f_7dd1d426d657, f_814046b652e6, f_8191324f751b, f_a1d828a38b4c, f_4d7bc98a1d56, f_ccad7dec455c, f_3b02e3f16622, f_ac3d1e69e76c, f_9aaa56b668fb, f_8f2fb0825a0c, f_93dd51557252, f_35d00ad8ce48, f_3a45f00a5725, f_2379f4f3ee3a, f_47ad0805902c, f_8c6cb233f196, f_bc6ae6fd0ed5, f_131bb3e22b26, f_1d3f730a1d75, f_9d180c646ed8, f_d29c2459744f, f_a62d52240fe8, f_2f9af98d77ab, f_68c904a58d0a, f_92d092c6067b, f_8357f4b67f93, f_5559feb2dfcb, f_7fe04a71dbc6, f_ef83be9e91c7, f_79118bb7bc14, f_76cf5ab52c25, f_ff41bd21936e, f_61afaf37ae20, f_d169c892c286, f_8c14f5e235e6, f_1a3357889258, f_247b034325fe, f_158e9c8e7b2f, f_0212e430732d, f_ceb9a784da1c, f_21d691fa7c70, f_398e73d36472, f_bdd43053795b, f_e991d2aab746, f_3b808644ea7a].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F15
