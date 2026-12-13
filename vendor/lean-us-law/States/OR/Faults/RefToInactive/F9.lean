import UsLaw.Kernel.Fault
import States.OR.Admin.T150.S0
import States.OR.Admin.T150.S1
import States.OR.Admin.T150.S2
import States.OR.Admin.T150.S3
import States.OR.Admin.T309.S0
import States.OR.Admin.T333.S1
import States.OR.Admin.T340.S0
import States.OR.Admin.T340.S1
import States.OR.Admin.T413.S1
import States.OR.Admin.T414.S0
import States.OR.Admin.T414.S1
import States.OR.Admin.T581.S0
import States.OR.Admin.T581.S1
import States.OR.Admin.T581.S2
import States.OR.Admin.T660.S0
import States.OR.Admin.T847.S0
import States.OR.Code.T305.S0
import States.OR.Code.T307.S0
import States.OR.Code.T308.S0
import States.OR.Code.T310.S0
import States.OR.Code.T311.S0
import States.OR.Code.T314.S0
import States.OR.Code.T315.S0
import States.OR.Code.T316.S0
import States.OR.Code.T316.S1
import States.OR.Code.T317.S0
import States.OR.Code.T318.S0
import States.OR.Code.T321.S0
import States.OR.Code.T323.S0
import States.OR.Code.T326.S0
import States.OR.Code.T327.S0
import States.OR.Code.T328.S0
import States.OR.Code.T329.S0
import States.OR.Code.T329A.S0
import States.OR.Code.T330.S0
import States.OR.Code.T334.S0
import States.OR.Code.T336.S0

namespace States.OR.Faults.RefToInactive.F9
open UsLaw

/-- /us/or/admin/t150/s150-305-0170/2/o: the provision cited is not in the official text -/
noncomputable def f_a2830b17355e : Fault := { id := "a2830b17355e", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-305-0170», "2/o", some 16⟩, words := "ORS 305.230(1)(d)", evidence := .inactive States.OR.Code.T305.«s305.230» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-012-0025/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_b86394f8ba6c : Fault := { id := "b86394f8ba6c", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-012-0025», "3/b", some 4⟩, words := "ORS 305.240", evidence := .inactive States.OR.Code.T305.«s305.240» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0285/4/b/B: the provision cited is not in the official text -/
noncomputable def f_9e081c12c08a : Fault := { id := "9e081c12c08a", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0285», "4/b/B", some 7⟩, words := "305.515(3)(a)", evidence := .inactive States.OR.Code.T305.«s305.515» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0285/4/b/B: the provision cited is repealed or renumbered -/
noncomputable def f_e1bdcd2fd71a : Fault := { id := "e1bdcd2fd71a", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0285», "4/b/B", some 7⟩, words := "ORS 305.530", evidence := .inactive States.OR.Code.T305.«s305.530» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-307-0270/1: the provision cited is repealed or renumbered -/
noncomputable def f_89b733897e05 : Fault := { id := "89b733897e05", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-307-0270», "1", some 0⟩, words := "ORS 307.220", evidence := .inactive States.OR.Code.T307.«s307.220» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-307-0290/1: the provision cited is repealed or renumbered -/
noncomputable def f_b2a631752f63 : Fault := { id := "b2a631752f63", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-307-0290», "1", some 0⟩, words := "ORS 307.230", evidence := .inactive States.OR.Code.T307.«s307.230» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-025-0020/3: the provision cited is repealed or renumbered -/
noncomputable def f_25a98fff63ec : Fault := { id := "25a98fff63ec", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-025-0020», "3", some 4⟩, words := "308.255", evidence := .inactive States.OR.Code.T308.«s308.255» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-316-0625/1: the provision cited is repealed or renumbered -/
noncomputable def f_e5a8193a485e : Fault := { id := "e5a8193a485e", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-316-0625», "1", some 0⟩, words := "ORS 308.370", evidence := .inactive States.OR.Code.T308.«s308.370» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t660/s660-006-0015/1: the provision cited is repealed or renumbered -/
noncomputable def f_7f9f45c604cb : Fault := { id := "7f9f45c604cb", kind := .refToInactive, site := ⟨States.OR.Admin.T660.«s660-006-0015», "1", some 0⟩, words := "ORS 308.370", evidence := .inactive States.OR.Code.T308.«s308.370» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-308-0110/5/b: the provision cited is repealed or renumbered -/
noncomputable def f_6fc86d4dd913 : Fault := { id := "6fc86d4dd913", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-308-0110», "5/b", some 6⟩, words := "308.428", evidence := .inactive States.OR.Code.T308.«s308.428» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-308-0480/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_2f7b7f49c7bb : Fault := { id := "2f7b7f49c7bb", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-308-0480», "3/b", some 14⟩, words := "308.705 to 308.730", evidence := .inactive States.OR.Code.T308.«s308.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-192-0500/2/c: the provision cited is repealed or renumbered -/
noncomputable def f_4682be3d375c : Fault := { id := "4682be3d375c", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-192-0500», "2/c", some 4⟩, words := "ORS 308.720", evidence := .inactive States.OR.Code.T308.«s308.720» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0535/2/a/B: the provision cited is repealed or renumbered -/
noncomputable def f_b09ce42fb3b1 : Fault := { id := "b09ce42fb3b1", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0535», "2/a/B", some 9⟩, words := "ORS 310.630 to 310.706", evidence := .inactive States.OR.Code.T310.«s310.630» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-071-0415/5/c: the provision cited is repealed or renumbered -/
noncomputable def f_164dc59b99b8 : Fault := { id := "164dc59b99b8", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-071-0415», "5/c", some 15⟩, words := "ORS 310.630", evidence := .inactive States.OR.Code.T310.«s310.630» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-311-0100: the provision cited is repealed or renumbered -/
noncomputable def f_61b89a3a6de0 : Fault := { id := "61b89a3a6de0", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-311-0100», "", none⟩, words := "ORS 311.160", evidence := .inactive States.OR.Code.T311.«s311.160» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-307-0030/2/e: the provision cited is repealed or renumbered -/
noncomputable def f_0735e3aa6b75 : Fault := { id := "0735e3aa6b75", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-307-0030», "2/e", some 8⟩, words := "ORS 311.211", evidence := .inactive States.OR.Code.T311.«s311.211» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t311/s311.701/3: Live reference to ORS 311.702, which was repealed in 2024. -/
noncomputable def f_22719b8e6148 : Fault := { id := "22719b8e6148", kind := .refToInactive, site := ⟨States.OR.Code.T311.«s311.701», "3", some 5⟩, words := "ORS 311.702 to 311.735", evidence := .inactive States.OR.Code.T311.«s311.702» "", note := "Live reference to ORS 311.702, which was repealed in 2024." }
/-- /us/or/code/t311/s311.701/3: ORS 311.711 has no subsection (3) in the current code. -/
noncomputable def f_b66a8765be70 : Fault := { id := "b66a8765be70", kind := .refToInactive, site := ⟨States.OR.Code.T311.«s311.701», "3", some 5⟩, words := "311.711 (3)", evidence := .inactive States.OR.Code.T311.«s311.711» "", note := "ORS 311.711 has no subsection (3) in the current code." }
/-- /us/or/code/t311/s311.701/1/b: Live requirement cites ORS 311.730, which was repealed in 2024. -/
noncomputable def f_2631b491195a : Fault := { id := "2631b491195a", kind := .refToInactive, site := ⟨States.OR.Code.T311.«s311.701», "1/b", some 2⟩, words := "ORS 311.730", evidence := .inactive States.OR.Code.T311.«s311.730» "", note := "Live requirement cites ORS 311.730, which was repealed in 2024." }
/-- /us/or/admin/t150/s150-314-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_580032b39b0f : Fault := { id := "580032b39b0f", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0010», "1", some 0⟩, words := "ORS 314.110", evidence := .inactive States.OR.Code.T314.«s314.110» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_6000582b00b8 : Fault := { id := "6000582b00b8", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0010», "1", some 0⟩, words := "314.120", evidence := .inactive States.OR.Code.T314.«s314.120» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_fa010749412c : Fault := { id := "fa010749412c", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0010», "1", some 0⟩, words := "314.130", evidence := .inactive States.OR.Code.T314.«s314.130» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0110/2/a/H: the provision cited is repealed or renumbered -/
noncomputable def f_67db6eaed387 : Fault := { id := "67db6eaed387", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0110», "2/a/H", some 10⟩, words := "ORS 314.210", evidence := .inactive States.OR.Code.T314.«s314.210» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0340: the provision cited is repealed or renumbered -/
noncomputable def f_e1676fd0564d : Fault := { id := "e1676fd0564d", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0340», "", none⟩, words := "ORS 314.363", evidence := .inactive States.OR.Code.T314.«s314.363» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0435/4/c/B/iii/IV: the provision cited is repealed or renumbered -/
noncomputable def f_1f2f0cb16cbe : Fault := { id := "1f2f0cb16cbe", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0435», "4/c/B/iii/IV", some 87⟩, words := "ORS 314.680 to ORS 314.690", evidence := .inactive States.OR.Code.T314.«s314.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0435/5/e/C: the provision cited is repealed or renumbered -/
noncomputable def f_78735a4bc667 : Fault := { id := "78735a4bc667", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0435», "5/e/C", some 121⟩, words := "ORS 314.680 to ORS 314.690", evidence := .inactive States.OR.Code.T314.«s314.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0435/6/e: the provision cited is repealed or renumbered -/
noncomputable def f_171cf9cc6e0c : Fault := { id := "171cf9cc6e0c", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0435», "6/e", some 131⟩, words := "ORS 314.680 to ORS 314.690", evidence := .inactive States.OR.Code.T314.«s314.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0470/1: the provision cited is repealed or renumbered -/
noncomputable def f_ace3038cfb31 : Fault := { id := "ace3038cfb31", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0470», "1", some 0⟩, words := "ORS 314.684", evidence := .inactive States.OR.Code.T314.«s314.684» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0170/4/L: the provision cited is repealed or renumbered -/
noncomputable def f_45af7af61e3b : Fault := { id := "45af7af61e3b", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0170», "4/L", some 18⟩, words := "ORS 314.684", evidence := .inactive States.OR.Code.T314.«s314.684» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0535/2/a/B: the provision cited is repealed or renumbered -/
noncomputable def f_6d00947cef68 : Fault := { id := "6d00947cef68", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0535», "2/a/B", some 9⟩, words := "ORS 314.860", evidence := .inactive States.OR.Code.T314.«s314.860» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-460-0075/1: the provision cited is repealed or renumbered -/
noncomputable def f_037840ece79d : Fault := { id := "037840ece79d", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-460-0075», "1", some 0⟩, words := "ORS 315.234", evidence := .inactive States.OR.Code.T315.«s315.234» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-315-0144/1/e: the provision cited is repealed or renumbered -/
noncomputable def f_153396f220de : Fault := { id := "153396f220de", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-315-0144», "1/e", some 5⟩, words := "315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0025/2/d/C: the provision cited is repealed or renumbered -/
noncomputable def f_876405924b95 : Fault := { id := "876405924b95", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0025», "2/d/C", some 15⟩, words := "ORS 315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0040/3: the provision cited is repealed or renumbered -/
noncomputable def f_a32efb94bde2 : Fault := { id := "a32efb94bde2", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0040», "3", some 4⟩, words := "ORS 315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0045: the provision cited is repealed or renumbered -/
noncomputable def f_f3559be5278b : Fault := { id := "f3559be5278b", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0045», "", none⟩, words := "ORS 315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/1: the provision cited is repealed or renumbered -/
noncomputable def f_0f05a9140a1d : Fault := { id := "0f05a9140a1d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "1", some 0⟩, words := "ORS 315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/2: the provision cited is repealed or renumbered -/
noncomputable def f_f3dbed676356 : Fault := { id := "f3dbed676356", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "2", some 1⟩, words := "ORS 315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/3: the provision cited is repealed or renumbered -/
noncomputable def f_171daf171840 : Fault := { id := "171daf171840", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "3", some 2⟩, words := "ORS 315.324", evidence := .inactive States.OR.Code.T315.«s315.324» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0173: the provision cited is repealed or renumbered -/
noncomputable def f_1ecca9bec866 : Fault := { id := "1ecca9bec866", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0173», "", none⟩, words := "ORS 316.020", evidence := .inactive States.OR.Code.T316.«s316.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-316-0020/1: the provision cited is repealed or renumbered -/
noncomputable def f_13cf6a68a12f : Fault := { id := "13cf6a68a12f", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-316-0020», "1", some 0⟩, words := "ORS 316.021", evidence := .inactive States.OR.Code.T316.«s316.021» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t847/s847-025-0030/3/g: the provision cited is repealed or renumbered -/
noncomputable def f_24040403141a : Fault := { id := "24040403141a", kind := .refToInactive, site := ⟨States.OR.Admin.T847.«s847-025-0030», "3/g", some 9⟩, words := "ORS 316.076", evidence := .inactive States.OR.Code.T316.«s316.076» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t847/s847-028-0020/3/e: the provision cited is repealed or renumbered -/
noncomputable def f_30d147bbd57b : Fault := { id := "30d147bbd57b", kind := .refToInactive, site := ⟨States.OR.Admin.T847.«s847-028-0020», "3/e", some 7⟩, words := "ORS 316.076", evidence := .inactive States.OR.Code.T316.«s316.076» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-315-0140/2: the provision cited is repealed or renumbered -/
noncomputable def f_164b4745b267 : Fault := { id := "164b4745b267", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-315-0140», "2", some 1⟩, words := "ORS 316.092", evidence := .inactive States.OR.Code.T316.«s316.092» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/6: the provision cited is repealed or renumbered -/
noncomputable def f_b1b7f71da4c9 : Fault := { id := "b1b7f71da4c9", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "6", some 5⟩, words := "ORS 316.097", evidence := .inactive States.OR.Code.T316.«s316.097» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/6: the provision cited is repealed or renumbered -/
noncomputable def f_abd88e615f67 : Fault := { id := "abd88e615f67", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "6", some 5⟩, words := "ORS 316.103", evidence := .inactive States.OR.Code.T316.«s316.103» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0240/1/b: the provision cited is not in the official text -/
noncomputable def f_327e1dda4118 : Fault := { id := "327e1dda4118", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0240», "1/b", some 2⟩, words := "ORS 316.417(1)", evidence := .inactive States.OR.Code.T316.«s316.417» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0110/2/a/D: the provision cited is repealed or renumbered -/
noncomputable def f_57cd4c3ed737 : Fault := { id := "57cd4c3ed737", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0110», "2/a/D", some 6⟩, words := "ORS 316.723", evidence := .inactive States.OR.Code.T316.«s316.723» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-316-0610/1: the provision cited is not in the official text -/
noncomputable def f_48ffe3ac6108 : Fault := { id := "48ffe3ac6108", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-316-0610», "1", some 0⟩, words := "ORS 316.806(1)", evidence := .inactive States.OR.Code.T316.«s316.806» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-316-0610/2: the provision cited is not in the official text -/
noncomputable def f_7831bb31f6dc : Fault := { id := "7831bb31f6dc", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-316-0610», "2", some 1⟩, words := "ORS 316.806(2)", evidence := .inactive States.OR.Code.T316.«s316.806» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0110/2/a/I: the provision cited is repealed or renumbered -/
noncomputable def f_777668f70c47 : Fault := { id := "777668f70c47", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0110», "2/a/I", some 11⟩, words := "ORS 316.872", evidence := .inactive States.OR.Code.T316.«s316.872» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0110/2/a/J: the provision cited is repealed or renumbered -/
noncomputable def f_9b198a759486 : Fault := { id := "9b198a759486", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0110», "2/a/J", some 12⟩, words := "ORS 316.873", evidence := .inactive States.OR.Code.T316.«s316.873» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0200/1: the provision cited is repealed or renumbered -/
noncomputable def f_6d5862ea7a62 : Fault := { id := "6d5862ea7a62", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0200», "1", some 0⟩, words := "ORS 317.099", evidence := .inactive States.OR.Code.T317.«s317.099» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/6: the provision cited is repealed or renumbered -/
noncomputable def f_5e833125f3bd : Fault := { id := "5e833125f3bd", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "6", some 5⟩, words := "317.106", evidence := .inactive States.OR.Code.T317.«s317.106» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/6: the provision cited is repealed or renumbered -/
noncomputable def f_6f514ce42647 : Fault := { id := "6f514ce42647", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "6", some 5⟩, words := "317.116", evidence := .inactive States.OR.Code.T317.«s317.116» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0290: the provision cited is repealed or renumbered -/
noncomputable def f_984a89c98dc8 : Fault := { id := "984a89c98dc8", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0290», "", none⟩, words := "ORS 317.152", evidence := .inactive States.OR.Code.T317.«s317.152» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0290: the provision cited is repealed or renumbered -/
noncomputable def f_3acc33b527e8 : Fault := { id := "3acc33b527e8", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0290», "", none⟩, words := "317.154", evidence := .inactive States.OR.Code.T317.«s317.154» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0410/2/a/A: the provision cited is repealed or renumbered -/
noncomputable def f_37c883c942ed : Fault := { id := "37c883c942ed", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0410», "2/a/A", some 8⟩, words := "ORS 317.285", evidence := .inactive States.OR.Code.T317.«s317.285» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0340: the provision cited is repealed or renumbered -/
noncomputable def f_3a85f792acb3 : Fault := { id := "3a85f792acb3", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0340», "", none⟩, words := "ORS 317.288", evidence := .inactive States.OR.Code.T317.«s317.288» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0110/2/b/E: the provision cited is repealed or renumbered -/
noncomputable def f_da0e576ac7fe : Fault := { id := "da0e576ac7fe", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0110», "2/b/E", some 22⟩, words := "ORS 317.326", evidence := .inactive States.OR.Code.T317.«s317.326» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0110/2/b/A: the provision cited is repealed or renumbered -/
noncomputable def f_1a277291e85c : Fault := { id := "1a277291e85c", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0110», "2/b/A", some 18⟩, words := "ORS 317.368", evidence := .inactive States.OR.Code.T317.«s317.368» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-314-0240/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_068b9f79cba8 : Fault := { id := "068b9f79cba8", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-314-0240», "1/b", some 2⟩, words := "317.504", evidence := .inactive States.OR.Code.T317.«s317.504» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0651/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_08b372094ad0 : Fault := { id := "08b372094ad0", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0651», "1/a", some 1⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0651/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_3f9132404412 : Fault := { id := "3f9132404412", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0651», "1/b", some 2⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0651/1/c: the provision cited is repealed or renumbered -/
noncomputable def f_944fe2dba2c6 : Fault := { id := "944fe2dba2c6", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0651», "1/c", some 3⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0651/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_7d938a3c67db : Fault := { id := "7d938a3c67db", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0651», "3/a", some 9⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0651/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_bc621b5d17c6 : Fault := { id := "bc621b5d17c6", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0651», "3/b", some 10⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0651/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_e75087b29eba : Fault := { id := "e75087b29eba", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0651», "3/c", some 11⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0652/1: the provision cited is repealed or renumbered -/
noncomputable def f_462308ad7a27 : Fault := { id := "462308ad7a27", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0652», "1", some 0⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0652/4: the provision cited is repealed or renumbered -/
noncomputable def f_a5ed5dd38b3f : Fault := { id := "a5ed5dd38b3f", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0652», "4", some 5⟩, words := "ORS 317.716", evidence := .inactive States.OR.Code.T317.«s317.716» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-317-0410/2/a/A: the provision cited is repealed or renumbered -/
noncomputable def f_8d08df472098 : Fault := { id := "8d08df472098", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0410», "2/a/A", some 8⟩, words := "318.044", evidence := .inactive States.OR.Code.T318.«s318.044» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-192-0500/2/e: the provision cited is repealed or renumbered -/
noncomputable def f_2850873f16ec : Fault := { id := "2850873f16ec", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-192-0500», "2/e", some 6⟩, words := "ORS 321.282", evidence := .inactive States.OR.Code.T321.«s321.282» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-192-0500/2/e: the provision cited is repealed or renumbered -/
noncomputable def f_77d323dbd5f1 : Fault := { id := "77d323dbd5f1", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-192-0500», "2/e", some 6⟩, words := "321.430", evidence := .inactive States.OR.Code.T321.«s321.430» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-323-0280: the provision cited is not in the official text -/
noncomputable def f_595ec60ebb7e : Fault := { id := "595ec60ebb7e", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-323-0280», "", none⟩, words := "ORS 323.380(6)", evidence := .inactive States.OR.Code.T323.«s323.380» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t413/s413-105-0010/7: the provision cited is repealed or renumbered -/
noncomputable def f_6d49dfc7fe22 : Fault := { id := "6d49dfc7fe22", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-105-0010», "7", some 6⟩, words := "ORS 326.550", evidence := .inactive States.OR.Code.T326.«s326.550» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-023-0036/1: the provision cited is repealed or renumbered -/
noncomputable def f_87ed49baae3f : Fault := { id := "87ed49baae3f", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-023-0036», "1", some 0⟩, words := "ORS 327.141", evidence := .inactive States.OR.Code.T327.«s327.141» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-023-0036/3: the provision cited is repealed or renumbered -/
noncomputable def f_3726bf5dd8dd : Fault := { id := "3726bf5dd8dd", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-023-0036», "3", some 10⟩, words := "ORS 327.141", evidence := .inactive States.OR.Code.T327.«s327.141» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-017-0738/3/g: the provision cited is repealed or renumbered -/
noncomputable def f_b235376b3a22 : Fault := { id := "b235376b3a22", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-017-0738», "3/g", some 11⟩, words := "ORS 327.222", evidence := .inactive States.OR.Code.T327.«s327.222» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-017-0744: the provision cited is repealed or renumbered -/
noncomputable def f_7c8e13cf0eb7 : Fault := { id := "7c8e13cf0eb7", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-017-0744», "", none⟩, words := "ORS 327.222", evidence := .inactive States.OR.Code.T327.«s327.222» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-027-0015/8: the provision cited is repealed or renumbered -/
noncomputable def f_8cdd8392062d : Fault := { id := "8cdd8392062d", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-027-0015», "8", some 13⟩, words := "ORS 328.425", evidence := .inactive States.OR.Code.T328.«s328.425» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-061-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_c3b5b8fbdc1c : Fault := { id := "c3b5b8fbdc1c", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-061-0030», "1", some 0⟩, words := "ORS 329.170 to 329.200", evidence := .inactive States.OR.Code.T329.«s329.170» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-021-0017/1/b/A: the provision cited is repealed or renumbered -/
noncomputable def f_e62c6a8714a3 : Fault := { id := "e62c6a8714a3", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0017», "1/b/A", some 7⟩, words := "ORS 329.170 to 329.200", evidence := .inactive States.OR.Code.T329.«s329.170» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-305-0120: the provision cited is not in the official text -/
noncomputable def f_406a49aeccc3 : Fault := { id := "406a49aeccc3", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-305-0120», "", none⟩, words := "329.250(5)", evidence := .inactive States.OR.Code.T329.«s329.250» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t333/s333-019-1005/2/g: the provision cited is repealed or renumbered -/
noncomputable def f_54035c62f5d3 : Fault := { id := "54035c62f5d3", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-019-1005», "2/g", some 12⟩, words := "329A.257", evidence := .inactive States.OR.Code.T329A.«s329A.257» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-425-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_61811d519ae1 : Fault := { id := "61811d519ae1", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-425-0010», "1", some 0⟩, words := "ORS 329A.257", evidence := .inactive States.OR.Code.T329A.«s329A.257» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-010-0200/1: the provision cited is repealed or renumbered -/
noncomputable def f_7285bbffba97 : Fault := { id := "7285bbffba97", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-010-0200», "1", some 0⟩, words := "ORS 330.535", evidence := .inactive States.OR.Code.T330.«s330.535» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-010-0200/1: the provision cited is repealed or renumbered -/
noncomputable def f_3549e6b85610 : Fault := { id := "3549e6b85610", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-010-0200», "1", some 0⟩, words := "330.543", evidence := .inactive States.OR.Code.T330.«s330.543» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-010-0200/2: the provision cited is repealed or renumbered -/
noncomputable def f_9beabf368ebe : Fault := { id := "9beabf368ebe", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-010-0200», "2", some 26⟩, words := "ORS 330.565", evidence := .inactive States.OR.Code.T330.«s330.565» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-025-0005/2: the provision cited is repealed or renumbered -/
noncomputable def f_c0e23f9d91e3 : Fault := { id := "c0e23f9d91e3", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-025-0005», "2", some 1⟩, words := "330.635", evidence := .inactive States.OR.Code.T330.«s330.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-010-0200/2/u: the provision cited is not in the official text -/
noncomputable def f_af81361f897f : Fault := { id := "af81361f897f", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-010-0200», "2/u", some 52⟩, words := "ORS 330.660(1)(b)", evidence := .inactive States.OR.Code.T330.«s330.660» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-010-0200/2/v: the provision cited is not in the official text -/
noncomputable def f_8c9bef23f471 : Fault := { id := "8c9bef23f471", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-010-0200», "2/v", some 55⟩, words := "ORS 330.660(1)(b)", evidence := .inactive States.OR.Code.T330.«s330.660» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-024-0190/1: the provision cited is repealed or renumbered -/
noncomputable def f_92edd5431d70 : Fault := { id := "92edd5431d70", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-024-0190», "1", some 0⟩, words := "ORS 334.020", evidence := .inactive States.OR.Code.T334.«s334.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-024-0275/5: the provision cited is repealed or renumbered -/
noncomputable def f_5667eaf1a80d : Fault := { id := "5667eaf1a80d", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-024-0275», "5", some 4⟩, words := "ORS 336.071", evidence := .inactive States.OR.Code.T336.«s336.071» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-021-0072/5/s/B: the provision cited is repealed or renumbered -/
noncomputable def f_36153bcd818f : Fault := { id := "36153bcd818f", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0072», "5/s/B", some 42⟩, words := "ORS 336.135", evidence := .inactive States.OR.Code.T336.«s336.135» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-023-0006/6/a: the provision cited is repealed or renumbered -/
noncomputable def f_78f323130c5d : Fault := { id := "78f323130c5d", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-023-0006», "6/a", some 48⟩, words := "ORS 336.135", evidence := .inactive States.OR.Code.T336.«s336.135» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-020-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_65d5585dff66 : Fault := { id := "65d5585dff66", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-020-0010», "2", some 1⟩, words := "ORS 336.705 through 336.780", evidence := .inactive States.OR.Code.T336.«s336.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-020-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_80d760c52812 : Fault := { id := "80d760c52812", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-020-0010», "2", some 1⟩, words := "ORS 336.705", evidence := .inactive States.OR.Code.T336.«s336.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-020-0010/4: the provision cited is repealed or renumbered -/
noncomputable def f_e4a40e568f8c : Fault := { id := "e4a40e568f8c", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-020-0010», "4", some 3⟩, words := "ORS 336.705", evidence := .inactive States.OR.Code.T336.«s336.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-020-0020/3: the provision cited is repealed or renumbered -/
noncomputable def f_d1eaa9e18d4a : Fault := { id := "d1eaa9e18d4a", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-020-0020», "3", some 2⟩, words := "ORS 336.705–336.780", evidence := .inactive States.OR.Code.T336.«s336.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-020-0020/4: the provision cited is repealed or renumbered -/
noncomputable def f_1f69811546b6 : Fault := { id := "1f69811546b6", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-020-0020», "4", some 3⟩, words := "ORS 336.705", evidence := .inactive States.OR.Code.T336.«s336.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-020-0030/4: the provision cited is repealed or renumbered -/
noncomputable def f_1335bf6a9060 : Fault := { id := "1335bf6a9060", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-020-0030», "4", some 13⟩, words := "ORS 336.705–336.780", evidence := .inactive States.OR.Code.T336.«s336.705» "", note := "the provision cited is repealed or renumbered" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_a2830b17355e, f_b86394f8ba6c, f_9e081c12c08a, f_e1bdcd2fd71a, f_89b733897e05, f_b2a631752f63, f_25a98fff63ec, f_e5a8193a485e, f_7f9f45c604cb, f_6fc86d4dd913].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_2f7b7f49c7bb, f_4682be3d375c, f_b09ce42fb3b1, f_164dc59b99b8, f_61b89a3a6de0, f_0735e3aa6b75, f_22719b8e6148, f_b66a8765be70, f_2631b491195a, f_580032b39b0f].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_6000582b00b8, f_fa010749412c, f_67db6eaed387, f_e1676fd0564d, f_1f2f0cb16cbe, f_78735a4bc667, f_171cf9cc6e0c, f_ace3038cfb31, f_45af7af61e3b, f_6d00947cef68].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_037840ece79d, f_153396f220de, f_876405924b95, f_a32efb94bde2, f_f3559be5278b, f_0f05a9140a1d, f_f3dbed676356, f_171daf171840, f_1ecca9bec866, f_13cf6a68a12f].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_24040403141a, f_30d147bbd57b, f_164b4745b267, f_b1b7f71da4c9, f_abd88e615f67, f_327e1dda4118, f_57cd4c3ed737, f_48ffe3ac6108, f_7831bb31f6dc, f_777668f70c47].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_9b198a759486, f_6d5862ea7a62, f_5e833125f3bd, f_6f514ce42647, f_984a89c98dc8, f_3acc33b527e8, f_37c883c942ed, f_3a85f792acb3, f_da0e576ac7fe, f_1a277291e85c].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_068b9f79cba8, f_08b372094ad0, f_3f9132404412, f_944fe2dba2c6, f_7d938a3c67db, f_bc621b5d17c6, f_e75087b29eba, f_462308ad7a27, f_a5ed5dd38b3f, f_8d08df472098].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_2850873f16ec, f_77d323dbd5f1, f_595ec60ebb7e, f_6d49dfc7fe22, f_87ed49baae3f, f_3726bf5dd8dd, f_b235376b3a22, f_7c8e13cf0eb7, f_8cdd8392062d, f_c3b5b8fbdc1c].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_e62c6a8714a3, f_406a49aeccc3, f_54035c62f5d3, f_61811d519ae1, f_7285bbffba97, f_3549e6b85610, f_9beabf368ebe, f_c0e23f9d91e3, f_af81361f897f, f_8c9bef23f471].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_92edd5431d70, f_5667eaf1a80d, f_36153bcd818f, f_78f323130c5d, f_65d5585dff66, f_80d760c52812, f_e4a40e568f8c, f_d1eaa9e18d4a, f_1f69811546b6, f_1335bf6a9060].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_a2830b17355e, f_b86394f8ba6c, f_9e081c12c08a, f_e1bdcd2fd71a, f_89b733897e05, f_b2a631752f63, f_25a98fff63ec, f_e5a8193a485e, f_7f9f45c604cb, f_6fc86d4dd913, f_2f7b7f49c7bb, f_4682be3d375c, f_b09ce42fb3b1, f_164dc59b99b8, f_61b89a3a6de0, f_0735e3aa6b75, f_22719b8e6148, f_b66a8765be70, f_2631b491195a, f_580032b39b0f, f_6000582b00b8, f_fa010749412c, f_67db6eaed387, f_e1676fd0564d, f_1f2f0cb16cbe, f_78735a4bc667, f_171cf9cc6e0c, f_ace3038cfb31, f_45af7af61e3b, f_6d00947cef68, f_037840ece79d, f_153396f220de, f_876405924b95, f_a32efb94bde2, f_f3559be5278b, f_0f05a9140a1d, f_f3dbed676356, f_171daf171840, f_1ecca9bec866, f_13cf6a68a12f, f_24040403141a, f_30d147bbd57b, f_164b4745b267, f_b1b7f71da4c9, f_abd88e615f67, f_327e1dda4118, f_57cd4c3ed737, f_48ffe3ac6108, f_7831bb31f6dc, f_777668f70c47, f_9b198a759486, f_6d5862ea7a62, f_5e833125f3bd, f_6f514ce42647, f_984a89c98dc8, f_3acc33b527e8, f_37c883c942ed, f_3a85f792acb3, f_da0e576ac7fe, f_1a277291e85c, f_068b9f79cba8, f_08b372094ad0, f_3f9132404412, f_944fe2dba2c6, f_7d938a3c67db, f_bc621b5d17c6, f_e75087b29eba, f_462308ad7a27, f_a5ed5dd38b3f, f_8d08df472098, f_2850873f16ec, f_77d323dbd5f1, f_595ec60ebb7e, f_6d49dfc7fe22, f_87ed49baae3f, f_3726bf5dd8dd, f_b235376b3a22, f_7c8e13cf0eb7, f_8cdd8392062d, f_c3b5b8fbdc1c, f_e62c6a8714a3, f_406a49aeccc3, f_54035c62f5d3, f_61811d519ae1, f_7285bbffba97, f_3549e6b85610, f_9beabf368ebe, f_c0e23f9d91e3, f_af81361f897f, f_8c9bef23f471, f_92edd5431d70, f_5667eaf1a80d, f_36153bcd818f, f_78f323130c5d, f_65d5585dff66, f_80d760c52812, f_e4a40e568f8c, f_d1eaa9e18d4a, f_1f69811546b6, f_1335bf6a9060]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_a2830b17355e, f_b86394f8ba6c, f_9e081c12c08a, f_e1bdcd2fd71a, f_89b733897e05, f_b2a631752f63, f_25a98fff63ec, f_e5a8193a485e, f_7f9f45c604cb, f_6fc86d4dd913, f_2f7b7f49c7bb, f_4682be3d375c, f_b09ce42fb3b1, f_164dc59b99b8, f_61b89a3a6de0, f_0735e3aa6b75, f_22719b8e6148, f_b66a8765be70, f_2631b491195a, f_580032b39b0f, f_6000582b00b8, f_fa010749412c, f_67db6eaed387, f_e1676fd0564d, f_1f2f0cb16cbe, f_78735a4bc667, f_171cf9cc6e0c, f_ace3038cfb31, f_45af7af61e3b, f_6d00947cef68, f_037840ece79d, f_153396f220de, f_876405924b95, f_a32efb94bde2, f_f3559be5278b, f_0f05a9140a1d, f_f3dbed676356, f_171daf171840, f_1ecca9bec866, f_13cf6a68a12f, f_24040403141a, f_30d147bbd57b, f_164b4745b267, f_b1b7f71da4c9, f_abd88e615f67, f_327e1dda4118, f_57cd4c3ed737, f_48ffe3ac6108, f_7831bb31f6dc, f_777668f70c47, f_9b198a759486, f_6d5862ea7a62, f_5e833125f3bd, f_6f514ce42647, f_984a89c98dc8, f_3acc33b527e8, f_37c883c942ed, f_3a85f792acb3, f_da0e576ac7fe, f_1a277291e85c, f_068b9f79cba8, f_08b372094ad0, f_3f9132404412, f_944fe2dba2c6, f_7d938a3c67db, f_bc621b5d17c6, f_e75087b29eba, f_462308ad7a27, f_a5ed5dd38b3f, f_8d08df472098, f_2850873f16ec, f_77d323dbd5f1, f_595ec60ebb7e, f_6d49dfc7fe22, f_87ed49baae3f, f_3726bf5dd8dd, f_b235376b3a22, f_7c8e13cf0eb7, f_8cdd8392062d, f_c3b5b8fbdc1c, f_e62c6a8714a3, f_406a49aeccc3, f_54035c62f5d3, f_61811d519ae1, f_7285bbffba97, f_3549e6b85610, f_9beabf368ebe, f_c0e23f9d91e3, f_af81361f897f, f_8c9bef23f471, f_92edd5431d70, f_5667eaf1a80d, f_36153bcd818f, f_78f323130c5d, f_65d5585dff66, f_80d760c52812, f_e4a40e568f8c, f_d1eaa9e18d4a, f_1f69811546b6, f_1335bf6a9060].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F9
