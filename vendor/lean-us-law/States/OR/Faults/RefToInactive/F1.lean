import UsLaw.Kernel.Fault
import States.OR.Admin.T123.S1
import States.OR.Admin.T137.S0
import States.OR.Admin.T141.S1
import States.OR.Admin.T160.S0
import States.OR.Admin.T161.S0
import States.OR.Admin.T165.S0
import States.OR.Admin.T167.S0
import States.OR.Admin.T255.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T259.S0
import States.OR.Admin.T274.S0
import States.OR.Admin.T333.S6
import States.OR.Admin.T334.S0
import States.OR.Admin.T337.S0
import States.OR.Admin.T407.S0
import States.OR.Admin.T413.S0
import States.OR.Admin.T413.S2
import States.OR.Admin.T415.S0
import States.OR.Admin.T416.S0
import States.OR.Admin.T438.S0
import States.OR.Admin.T575.S0
import States.OR.Admin.T581.S0
import States.OR.Admin.T581.S2
import States.OR.Admin.T585.S0
import States.OR.Admin.T603.S4
import States.OR.Admin.T715.S0
import States.OR.Admin.T735.S0
import States.OR.Admin.T813.S0
import States.OR.Admin.T836.S0
import States.OR.Admin.T836.S2
import States.OR.Admin.T837.S0
import States.OR.Admin.T839.S0
import States.OR.Admin.T845.S0
import States.OR.Admin.T852.S0
import States.OR.Admin.T855.S0
import States.OR.Admin.T863.S0
import States.OR.Admin.T877.S0
import States.OR.Code.T181.S0
import States.OR.Code.T181A.S0
import States.OR.Code.T183.S0
import States.OR.Code.T184.S0

namespace States.OR.Faults.RefToInactive.F1
open UsLaw

/-- /us/or/admin/t415/s415-054-0479/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_c4101854c71e : Fault := { id := "c4101854c71e", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-054-0479», "1/b", some 2⟩, words := "ORS 181.533 through 181.575", evidence := .inactive States.OR.Code.T181.«s181.533» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t334/s334-010-0018/6: the provision cited is repealed or renumbered -/
noncomputable def f_d93e78abbf94 : Fault := { id := "d93e78abbf94", kind := .refToInactive, site := ⟨States.OR.Admin.T334.«s334-010-0018», "6", some 6⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t337/s337-010-0023/9: the provision cited is repealed or renumbered -/
noncomputable def f_0862761fe32e : Fault := { id := "0862761fe32e", kind := .refToInactive, site := ⟨States.OR.Admin.T337.«s337-010-0023», "9", some 26⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t715/s715-045-0003/7: the provision cited is repealed or renumbered -/
noncomputable def f_d40ec6916aa2 : Fault := { id := "d40ec6916aa2", kind := .refToInactive, site := ⟨States.OR.Admin.T715.«s715-045-0003», "7", some 6⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-072-0001/1: the provision cited is repealed or renumbered -/
noncomputable def f_15c60111da76 : Fault := { id := "15c60111da76", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0001», "1", some 0⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-072-0035/1: the provision cited is repealed or renumbered -/
noncomputable def f_e3a4da8d9569 : Fault := { id := "e3a4da8d9569", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0035», "1", some 0⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t845/s845-002-0200/2: the provision cited is repealed or renumbered -/
noncomputable def f_cf123910f7a0 : Fault := { id := "cf123910f7a0", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-002-0200», "2", some 1⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t852/s852-050-0025/6: the provision cited is repealed or renumbered -/
noncomputable def f_0937fce26ab2 : Fault := { id := "0937fce26ab2", kind := .refToInactive, site := ⟨States.OR.Admin.T852.«s852-050-0025», "6", some 31⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t877/s877-022-0005/2: the provision cited is repealed or renumbered -/
noncomputable def f_0631e23169df : Fault := { id := "0631e23169df", kind := .refToInactive, site := ⟨States.OR.Admin.T877.«s877-022-0005», "2", some 1⟩, words := "ORS 181.534", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-007-0210/9: the provision cited is not in the official text -/
noncomputable def f_ceecf3213308 : Fault := { id := "ceecf3213308", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0210», "9", some 11⟩, words := "ORS 181.534(1)(a)(B)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0300/4: the provision cited is not in the official text -/
noncomputable def f_48c6bcfd807f : Fault := { id := "48c6bcfd807f", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0300», "4", some 5⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0310/2/a: the provision cited is not in the official text -/
noncomputable def f_ebdbea5725ac : Fault := { id := "ebdbea5725ac", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0310», "2/a", some 2⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0310/3/a: the provision cited is not in the official text -/
noncomputable def f_e2418cb8213c : Fault := { id := "e2418cb8213c", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0310», "3/a", some 9⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t161/s161-030-0000/7: the provision cited is not in the official text -/
noncomputable def f_787e7b1b8642 : Fault := { id := "787e7b1b8642", kind := .refToInactive, site := ⟨States.OR.Admin.T161.«s161-030-0000», "7", some 12⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0190/4: the provision cited is not in the official text -/
noncomputable def f_8d5a6a70edd7 : Fault := { id := "8d5a6a70edd7", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0190», "4", some 6⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0210/1/a: the provision cited is not in the official text -/
noncomputable def f_cd4e89dff413 : Fault := { id := "cd4e89dff413", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0210», "1/a", some 1⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0210/3/a: the provision cited is not in the official text -/
noncomputable def f_162fbf1838f5 : Fault := { id := "162fbf1838f5", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0210», "3/a", some 7⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t274/s274-006-0018/3: the provision cited is not in the official text -/
noncomputable def f_2b5c2397c84b : Fault := { id := "2b5c2397c84b", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-006-0018», "3", some 4⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t416/s416-800-0080/4: the provision cited is not in the official text -/
noncomputable def f_c45bc379a1fc : Fault := { id := "c45bc379a1fc", kind := .refToInactive, site := ⟨States.OR.Admin.T416.«s416-800-0080», "4", some 6⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t813/s813-004-0290/3: the provision cited is not in the official text -/
noncomputable def f_187c0ae04b04 : Fault := { id := "187c0ae04b04", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-004-0290», "3", some 4⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-072-0035/4: the provision cited is not in the official text -/
noncomputable def f_1a8020854ca1 : Fault := { id := "1a8020854ca1", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0035», "4", some 3⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-072-0040/2: the provision cited is not in the official text -/
noncomputable def f_93da7e634737 : Fault := { id := "93da7e634737", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0040», "2", some 1⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-072-0040/8: the provision cited is not in the official text -/
noncomputable def f_e4eb10397933 : Fault := { id := "e4eb10397933", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0040», "8", some 7⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-002-0300/3/b: the provision cited is not in the official text -/
noncomputable def f_be7a59148976 : Fault := { id := "be7a59148976", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-002-0300», "3/b", some 10⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-002-0310/2/a: the provision cited is not in the official text -/
noncomputable def f_3fa88b1c7042 : Fault := { id := "3fa88b1c7042", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-002-0310», "2/a", some 2⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-002-0310/3/a: the provision cited is not in the official text -/
noncomputable def f_8b24a6f9aa0f : Fault := { id := "8b24a6f9aa0f", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-002-0310», "3/a", some 9⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-025-1080/5: the provision cited is not in the official text -/
noncomputable def f_57b865d4e2ad : Fault := { id := "57b865d4e2ad", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-025-1080», "5", some 13⟩, words := "ORS 181.534(15)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0200: the provision cited is not in the official text -/
noncomputable def f_51764a6bef5f : Fault := { id := "51764a6bef5f", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0200», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0210: the provision cited is not in the official text -/
noncomputable def f_7a02582b4042 : Fault := { id := "7a02582b4042", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0210», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0220: the provision cited is not in the official text -/
noncomputable def f_c83b178b16f8 : Fault := { id := "c83b178b16f8", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0220», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0240: the provision cited is not in the official text -/
noncomputable def f_0c41011ec76b : Fault := { id := "0c41011ec76b", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0240», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0250: the provision cited is not in the official text -/
noncomputable def f_04e782c0f32f : Fault := { id := "04e782c0f32f", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0250», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0260: the provision cited is not in the official text -/
noncomputable def f_1b35d103f7b7 : Fault := { id := "1b35d103f7b7", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0260», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0270: the provision cited is not in the official text -/
noncomputable def f_d5a3847f8421 : Fault := { id := "d5a3847f8421", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0270», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0280: the provision cited is not in the official text -/
noncomputable def f_e04e836e6cf7 : Fault := { id := "e04e836e6cf7", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0280», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0300: the provision cited is not in the official text -/
noncomputable def f_f979681eccbd : Fault := { id := "f979681eccbd", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0300», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0310: the provision cited is not in the official text -/
noncomputable def f_4285dea87642 : Fault := { id := "4285dea87642", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0310», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0320: the provision cited is not in the official text -/
noncomputable def f_739d18c2534a : Fault := { id := "739d18c2534a", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0320», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-007-0330: the provision cited is not in the official text -/
noncomputable def f_9389d61583b8 : Fault := { id := "9389d61583b8", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-007-0330», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0100: the provision cited is not in the official text -/
noncomputable def f_91910e09c8e2 : Fault := { id := "91910e09c8e2", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0100», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0110: the provision cited is not in the official text -/
noncomputable def f_2b2f60acfd93 : Fault := { id := "2b2f60acfd93", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0110», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0120: the provision cited is not in the official text -/
noncomputable def f_5131ba013c73 : Fault := { id := "5131ba013c73", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0120», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0130: the provision cited is not in the official text -/
noncomputable def f_fb518fa57348 : Fault := { id := "fb518fa57348", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0130», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0140: the provision cited is not in the official text -/
noncomputable def f_1321f0e3a6da : Fault := { id := "1321f0e3a6da", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0140», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0150: the provision cited is not in the official text -/
noncomputable def f_84b9f2f6e11d : Fault := { id := "84b9f2f6e11d", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0150», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0160: the provision cited is not in the official text -/
noncomputable def f_bf05b6fe0c36 : Fault := { id := "bf05b6fe0c36", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0160», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0170: the provision cited is not in the official text -/
noncomputable def f_8a835e5882ff : Fault := { id := "8a835e5882ff", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0170», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0180: the provision cited is not in the official text -/
noncomputable def f_74cb67f23807 : Fault := { id := "74cb67f23807", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0180», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0200: the provision cited is not in the official text -/
noncomputable def f_26fb9a29d4f1 : Fault := { id := "26fb9a29d4f1", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0200», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t167/s167-050-0210: the provision cited is not in the official text -/
noncomputable def f_37030f445fdc : Fault := { id := "37030f445fdc", kind := .refToInactive, site := ⟨States.OR.Admin.T167.«s167-050-0210», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t585/s585-005-0020: the provision cited is not in the official text -/
noncomputable def f_558085d86942 : Fault := { id := "558085d86942", kind := .refToInactive, site := ⟨States.OR.Admin.T585.«s585-005-0020», "", none⟩, words := "181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t877/s877-022-0005/1: the provision cited is not in the official text -/
noncomputable def f_74c88cbc27c3 : Fault := { id := "74c88cbc27c3", kind := .refToInactive, site := ⟨States.OR.Admin.T877.«s877-022-0005», "1", some 0⟩, words := "ORS 181.534(9)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-009-0007/4/e: the provision cited is not in the official text -/
noncomputable def f_71e130765843 : Fault := { id := "71e130765843", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-009-0007», "4/e", some 38⟩, words := "ORS 181.534(9)(g)", evidence := .inactive States.OR.Code.T181.«s181.534» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t413/s413-015-1100/1: the provision cited is repealed or renumbered -/
noncomputable def f_258c724d5cb9 : Fault := { id := "258c724d5cb9", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-015-1100», "1", some 0⟩, words := "ORS 181.537", evidence := .inactive States.OR.Code.T181.«s181.537» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-015-2270/3/b/B/ii: the provision cited is repealed or renumbered -/
noncomputable def f_5fe3447385c0 : Fault := { id := "5fe3447385c0", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-015-2270», "3/b/B/ii", some 19⟩, words := "ORS 181.539", evidence := .inactive States.OR.Code.T181.«s181.539» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-015-2275/3/a/E/ii: the provision cited is repealed or renumbered -/
noncomputable def f_13a5cd906e65 : Fault := { id := "13a5cd906e65", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-015-2275», "3/a/E/ii", some 19⟩, words := "ORS 181.539", evidence := .inactive States.OR.Code.T181.«s181.539» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-021-0072/4/c/H: the provision cited is repealed or renumbered -/
noncomputable def f_3d39485eb93d : Fault := { id := "3d39485eb93d", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0072», "4/c/H", some 14⟩, words := "ORS 181.539", evidence := .inactive States.OR.Code.T181.«s181.539» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-021-0072/5/r/B: the provision cited is repealed or renumbered -/
noncomputable def f_cd84b5beb27a : Fault := { id := "cd84b5beb27a", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0072», "5/r/B", some 37⟩, words := "ORS 181.539", evidence := .inactive States.OR.Code.T181.«s181.539» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-208-0030/1/a: the provision cited is not in the official text -/
noncomputable def f_20fac399b928 : Fault := { id := "20fac399b928", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-208-0030», "1/a", some 1⟩, words := "ORS 181.555(3)", evidence := .inactive States.OR.Code.T181.«s181.555» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t407/s407-007-0050/2: the provision cited is repealed or renumbered -/
noncomputable def f_617be328795b : Fault := { id := "617be328795b", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-007-0050», "2", some 3⟩, words := "ORS 181.585", evidence := .inactive States.OR.Code.T181.«s181.585» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t255/s255-060-0011/1/a: the provision cited is not in the official text -/
noncomputable def f_b9e2b018c728 : Fault := { id := "b9e2b018c728", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-060-0011», "1/a", some 1⟩, words := "ORS 181.585(2)", evidence := .inactive States.OR.Code.T181.«s181.585» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-060-0016/1/a: the provision cited is not in the official text -/
noncomputable def f_239c486c5b85 : Fault := { id := "239c486c5b85", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-060-0016», "1/a", some 1⟩, words := "ORS 181.585(2)", evidence := .inactive States.OR.Code.T181.«s181.585» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-060-0011/8: the provision cited is repealed or renumbered -/
noncomputable def f_b1226a6fd7f3 : Fault := { id := "b1226a6fd7f3", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-060-0011», "8", some 21⟩, words := "ORS 181.586", evidence := .inactive States.OR.Code.T181.«s181.586» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t255/s255-060-0016/7: the provision cited is repealed or renumbered -/
noncomputable def f_88a3a4694722 : Fault := { id := "88a3a4694722", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-060-0016», "7", some 17⟩, words := "ORS 181.586", evidence := .inactive States.OR.Code.T181.«s181.586» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/iiii: the provision cited is repealed or renumbered -/
noncomputable def f_ddf02d69288c : Fault := { id := "ddf02d69288c", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/iiii", some 78⟩, words := "ORS 181.599", evidence := .inactive States.OR.Code.T181.«s181.599» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-072-0020/1: the provision cited is repealed or renumbered -/
noncomputable def f_8ca38dfa2aa2 : Fault := { id := "8ca38dfa2aa2", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0020», "1", some 0⟩, words := "ORS 181.599", evidence := .inactive States.OR.Code.T181.«s181.599» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t863/s863-005-0030/1/xxxxx: the provision cited is repealed or renumbered -/
noncomputable def f_72b3f974924b : Fault := { id := "72b3f974924b", kind := .refToInactive, site := ⟨States.OR.Admin.T863.«s863-005-0030», "1/xxxxx", some 84⟩, words := "ORS 181.599", evidence := .inactive States.OR.Code.T181.«s181.599» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t165/s165-005-0130/10: the provision cited is repealed or renumbered -/
noncomputable def f_4b8252fb9793 : Fault := { id := "4b8252fb9793", kind := .refToInactive, site := ⟨States.OR.Admin.T165.«s165-005-0130», "10", some 26⟩, words := "ORS 181.610", evidence := .inactive States.OR.Code.T181.«s181.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-005-0170/4/c: the provision cited is repealed or renumbered -/
noncomputable def f_a08e4a36edbc : Fault := { id := "a08e4a36edbc", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-005-0170», "4/c", some 10⟩, words := "ORS 181.610", evidence := .inactive States.OR.Code.T181.«s181.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-009-0362/5/c: the provision cited is repealed or renumbered -/
noncomputable def f_6b54dc77dd6a : Fault := { id := "6b54dc77dd6a", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-009-0362», "5/c", some 9⟩, words := "ORS 181.610", evidence := .inactive States.OR.Code.T181.«s181.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-200-0080/1/e: the provision cited is repealed or renumbered -/
noncomputable def f_d6cb2ebd7ce6 : Fault := { id := "d6cb2ebd7ce6", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-200-0080», "1/e", some 5⟩, words := "ORS 181.640", evidence := .inactive States.OR.Code.T181.«s181.640» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-005-0170/4/c: the provision cited is repealed or renumbered -/
noncomputable def f_dcc2d18cee6f : Fault := { id := "dcc2d18cee6f", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-005-0170», "4/c", some 10⟩, words := "181.651", evidence := .inactive States.OR.Code.T181.«s181.651» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-009-0362/5/c: the provision cited is repealed or renumbered -/
noncomputable def f_352dfc2ba188 : Fault := { id := "352dfc2ba188", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-009-0362», "5/c", some 9⟩, words := "181.651", evidence := .inactive States.OR.Code.T181.«s181.651» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-015-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_1d96efc5edb4 : Fault := { id := "1d96efc5edb4", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-015-0010», "1", some 0⟩, words := "ORS 181.710", evidence := .inactive States.OR.Code.T181.«s181.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t255/s255-060-0009/1: the provision cited is repealed or renumbered -/
noncomputable def f_f30456ec1609 : Fault := { id := "f30456ec1609", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-060-0009», "1", some 0⟩, words := "ORS 181.765", evidence := .inactive States.OR.Code.T181.«s181.765» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t259/s259-008-0005/20/a: the provision cited is repealed or renumbered -/
noncomputable def f_a439f353b7b5 : Fault := { id := "a439f353b7b5", kind := .refToInactive, site := ⟨States.OR.Admin.T259.«s259-008-0005», "20/a", some 23⟩, words := "ORS 181A.680", evidence := .inactive States.OR.Code.T181A.«s181A.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t259/s259-008-0005/27/a/A: the provision cited is repealed or renumbered -/
noncomputable def f_48da03717cb5 : Fault := { id := "48da03717cb5", kind := .refToInactive, site := ⟨States.OR.Admin.T259.«s259-008-0005», "27/a/A", some 52⟩, words := "ORS 181A.680", evidence := .inactive States.OR.Code.T181A.«s181A.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t259/s259-008-0005/27/e: the provision cited is repealed or renumbered -/
noncomputable def f_71f750e0d6a8 : Fault := { id := "71f750e0d6a8", kind := .refToInactive, site := ⟨States.OR.Admin.T259.«s259-008-0005», "27/e", some 57⟩, words := "ORS 181A.680", evidence := .inactive States.OR.Code.T181A.«s181A.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t259/s259-008-0005/34/a: the provision cited is repealed or renumbered -/
noncomputable def f_e28db453f17e : Fault := { id := "e28db453f17e", kind := .refToInactive, site := ⟨States.OR.Admin.T259.«s259-008-0005», "34/a", some 68⟩, words := "ORS 181A.680", evidence := .inactive States.OR.Code.T181A.«s181A.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-080-0029/1/d: the provision cited is repealed or renumbered -/
noncomputable def f_3b8ff43cdec4 : Fault := { id := "3b8ff43cdec4", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-080-0029», "1/d", some 4⟩, words := "ORS 181A.680", evidence := .inactive States.OR.Code.T181A.«s181A.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-012-1080/6: the provision cited is repealed or renumbered -/
noncomputable def f_80a478be1eca : Fault := { id := "80a478be1eca", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-012-1080», "6", some 6⟩, words := "ORS 183.025 to 183.725", evidence := .inactive States.OR.Code.T183.«s183.025» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-012-1090/5: the provision cited is repealed or renumbered -/
noncomputable def f_7d2e6e15b76a : Fault := { id := "7d2e6e15b76a", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-012-1090», "5", some 4⟩, words := "ORS 183.025 to 183.725", evidence := .inactive States.OR.Code.T183.«s183.025» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-045-0095/4: the provision cited is repealed or renumbered -/
noncomputable def f_180ffc064645 : Fault := { id := "180ffc064645", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-045-0095», "4", some 5⟩, words := "ORS 183.025 to 183.725", evidence := .inactive States.OR.Code.T183.«s183.025» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-085-0360/4: the provision cited is repealed or renumbered -/
noncomputable def f_6470e206b53c : Fault := { id := "6470e206b53c", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-085-0360», "4", some 3⟩, words := "ORS 183.025 to 183.725", evidence := .inactive States.OR.Code.T183.«s183.025» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-090-1030/5: the provision cited is repealed or renumbered -/
noncomputable def f_080e5aa6ffa0 : Fault := { id := "080e5aa6ffa0", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-090-1030», "5", some 7⟩, words := "ORS 183.025 to 183.725", evidence := .inactive States.OR.Code.T183.«s183.025» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-077-0185/2: the provision cited is repealed or renumbered -/
noncomputable def f_0b21435f2a3b : Fault := { id := "0b21435f2a3b", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-077-0185», "2", some 1⟩, words := "183.090", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-045-0080/3: the provision cited is repealed or renumbered -/
noncomputable def f_c1971978947c : Fault := { id := "c1971978947c", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-045-0080», "3", some 7⟩, words := "ORS 183.090", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-045-0080/4/b: the provision cited is repealed or renumbered -/
noncomputable def f_d93db8bd2ba1 : Fault := { id := "d93db8bd2ba1", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-045-0080», "4/b", some 10⟩, words := "ORS 183.090", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-045-0090/1: the provision cited is repealed or renumbered -/
noncomputable def f_4226947aea04 : Fault := { id := "4226947aea04", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-045-0090», "1", some 0⟩, words := "ORS 183.090", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-045-0090/8: the provision cited is repealed or renumbered -/
noncomputable def f_e3191df96e4f : Fault := { id := "e3191df96e4f", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-045-0090», "8", some 9⟩, words := "ORS 183.090", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-045-0100/4: the provision cited is repealed or renumbered -/
noncomputable def f_289f197c5c52 : Fault := { id := "289f197c5c52", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-045-0100», "4", some 3⟩, words := "ORS 183.090", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-088-0009/7: the provision cited is not in the official text -/
noncomputable def f_e004aab5c1d7 : Fault := { id := "e004aab5c1d7", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-088-0009», "7", some 15⟩, words := "ORS 183.090(2)", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-122-0130/1: the provision cited is not in the official text -/
noncomputable def f_6edd3be8cfeb : Fault := { id := "6edd3be8cfeb", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-122-0130», "1", some 0⟩, words := "ORS 183.090(2)", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-123-0120/1: the provision cited is not in the official text -/
noncomputable def f_d0e39a4c07a2 : Fault := { id := "d0e39a4c07a2", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-123-0120», "1", some 0⟩, words := "ORS 183.090(2)", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-090-0100/4: the provision cited is not in the official text -/
noncomputable def f_edd599abdde0 : Fault := { id := "edd599abdde0", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-090-0100», "4", some 3⟩, words := "ORS 183.090(6)", evidence := .inactive States.OR.Code.T183.«s183.090» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-085-0825/4: the provision cited is repealed or renumbered -/
noncomputable def f_bff007bff0ba : Fault := { id := "bff007bff0ba", kind := .refToInactive, site := ⟨States.OR.Admin.T438.«s438-085-0825», "4", some 8⟩, words := "ORS 183.418", evidence := .inactive States.OR.Code.T183.«s183.418» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-001-0015: the provision cited is not in the official text -/
noncomputable def f_dfe590138d76 : Fault := { id := "dfe590138d76", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-001-0015», "", none⟩, words := "183.455(2)", evidence := .inactive States.OR.Code.T183.«s183.455» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-042-0040/2: the provision cited is repealed or renumbered -/
noncomputable def f_600a5b4fda87 : Fault := { id := "600a5b4fda87", kind := .refToInactive, site := ⟨States.OR.Admin.T735.«s735-042-0040», "2", some 7⟩, words := "183.550", evidence := .inactive States.OR.Code.T183.«s183.550» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-080-0040: the provision cited is not in the official text -/
noncomputable def f_58083f63a53a : Fault := { id := "58083f63a53a", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-080-0040», "", none⟩, words := "184.125(3)", evidence := .inactive States.OR.Code.T184.«s184.125» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-100-0610/34: the provision cited is repealed or renumbered -/
noncomputable def f_6019c3be8a09 : Fault := { id := "6019c3be8a09", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-100-0610», "34", some 33⟩, words := "ORS 184.230", evidence := .inactive States.OR.Code.T184.«s184.230» "", note := "the provision cited is repealed or renumbered" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_c4101854c71e, f_d93e78abbf94, f_0862761fe32e, f_d40ec6916aa2, f_15c60111da76, f_e3a4da8d9569, f_cf123910f7a0, f_0937fce26ab2, f_0631e23169df, f_ceecf3213308].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_48c6bcfd807f, f_ebdbea5725ac, f_e2418cb8213c, f_787e7b1b8642, f_8d5a6a70edd7, f_cd4e89dff413, f_162fbf1838f5, f_2b5c2397c84b, f_c45bc379a1fc, f_187c0ae04b04].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_1a8020854ca1, f_93da7e634737, f_e4eb10397933, f_be7a59148976, f_3fa88b1c7042, f_8b24a6f9aa0f, f_57b865d4e2ad, f_51764a6bef5f, f_7a02582b4042, f_c83b178b16f8].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_0c41011ec76b, f_04e782c0f32f, f_1b35d103f7b7, f_d5a3847f8421, f_e04e836e6cf7, f_f979681eccbd, f_4285dea87642, f_739d18c2534a, f_9389d61583b8, f_91910e09c8e2].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_2b2f60acfd93, f_5131ba013c73, f_fb518fa57348, f_1321f0e3a6da, f_84b9f2f6e11d, f_bf05b6fe0c36, f_8a835e5882ff, f_74cb67f23807, f_26fb9a29d4f1, f_37030f445fdc].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_558085d86942, f_74c88cbc27c3, f_71e130765843, f_258c724d5cb9, f_5fe3447385c0, f_13a5cd906e65, f_3d39485eb93d, f_cd84b5beb27a, f_20fac399b928, f_617be328795b].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_b9e2b018c728, f_239c486c5b85, f_b1226a6fd7f3, f_88a3a4694722, f_ddf02d69288c, f_8ca38dfa2aa2, f_72b3f974924b, f_4b8252fb9793, f_a08e4a36edbc, f_6b54dc77dd6a].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_d6cb2ebd7ce6, f_dcc2d18cee6f, f_352dfc2ba188, f_1d96efc5edb4, f_f30456ec1609, f_a439f353b7b5, f_48da03717cb5, f_71f750e0d6a8, f_e28db453f17e, f_3b8ff43cdec4].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_80a478be1eca, f_7d2e6e15b76a, f_180ffc064645, f_6470e206b53c, f_080e5aa6ffa0, f_0b21435f2a3b, f_c1971978947c, f_d93db8bd2ba1, f_4226947aea04, f_e3191df96e4f].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_289f197c5c52, f_e004aab5c1d7, f_6edd3be8cfeb, f_d0e39a4c07a2, f_edd599abdde0, f_bff007bff0ba, f_dfe590138d76, f_600a5b4fda87, f_58083f63a53a, f_6019c3be8a09].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_c4101854c71e, f_d93e78abbf94, f_0862761fe32e, f_d40ec6916aa2, f_15c60111da76, f_e3a4da8d9569, f_cf123910f7a0, f_0937fce26ab2, f_0631e23169df, f_ceecf3213308, f_48c6bcfd807f, f_ebdbea5725ac, f_e2418cb8213c, f_787e7b1b8642, f_8d5a6a70edd7, f_cd4e89dff413, f_162fbf1838f5, f_2b5c2397c84b, f_c45bc379a1fc, f_187c0ae04b04, f_1a8020854ca1, f_93da7e634737, f_e4eb10397933, f_be7a59148976, f_3fa88b1c7042, f_8b24a6f9aa0f, f_57b865d4e2ad, f_51764a6bef5f, f_7a02582b4042, f_c83b178b16f8, f_0c41011ec76b, f_04e782c0f32f, f_1b35d103f7b7, f_d5a3847f8421, f_e04e836e6cf7, f_f979681eccbd, f_4285dea87642, f_739d18c2534a, f_9389d61583b8, f_91910e09c8e2, f_2b2f60acfd93, f_5131ba013c73, f_fb518fa57348, f_1321f0e3a6da, f_84b9f2f6e11d, f_bf05b6fe0c36, f_8a835e5882ff, f_74cb67f23807, f_26fb9a29d4f1, f_37030f445fdc, f_558085d86942, f_74c88cbc27c3, f_71e130765843, f_258c724d5cb9, f_5fe3447385c0, f_13a5cd906e65, f_3d39485eb93d, f_cd84b5beb27a, f_20fac399b928, f_617be328795b, f_b9e2b018c728, f_239c486c5b85, f_b1226a6fd7f3, f_88a3a4694722, f_ddf02d69288c, f_8ca38dfa2aa2, f_72b3f974924b, f_4b8252fb9793, f_a08e4a36edbc, f_6b54dc77dd6a, f_d6cb2ebd7ce6, f_dcc2d18cee6f, f_352dfc2ba188, f_1d96efc5edb4, f_f30456ec1609, f_a439f353b7b5, f_48da03717cb5, f_71f750e0d6a8, f_e28db453f17e, f_3b8ff43cdec4, f_80a478be1eca, f_7d2e6e15b76a, f_180ffc064645, f_6470e206b53c, f_080e5aa6ffa0, f_0b21435f2a3b, f_c1971978947c, f_d93db8bd2ba1, f_4226947aea04, f_e3191df96e4f, f_289f197c5c52, f_e004aab5c1d7, f_6edd3be8cfeb, f_d0e39a4c07a2, f_edd599abdde0, f_bff007bff0ba, f_dfe590138d76, f_600a5b4fda87, f_58083f63a53a, f_6019c3be8a09]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_c4101854c71e, f_d93e78abbf94, f_0862761fe32e, f_d40ec6916aa2, f_15c60111da76, f_e3a4da8d9569, f_cf123910f7a0, f_0937fce26ab2, f_0631e23169df, f_ceecf3213308, f_48c6bcfd807f, f_ebdbea5725ac, f_e2418cb8213c, f_787e7b1b8642, f_8d5a6a70edd7, f_cd4e89dff413, f_162fbf1838f5, f_2b5c2397c84b, f_c45bc379a1fc, f_187c0ae04b04, f_1a8020854ca1, f_93da7e634737, f_e4eb10397933, f_be7a59148976, f_3fa88b1c7042, f_8b24a6f9aa0f, f_57b865d4e2ad, f_51764a6bef5f, f_7a02582b4042, f_c83b178b16f8, f_0c41011ec76b, f_04e782c0f32f, f_1b35d103f7b7, f_d5a3847f8421, f_e04e836e6cf7, f_f979681eccbd, f_4285dea87642, f_739d18c2534a, f_9389d61583b8, f_91910e09c8e2, f_2b2f60acfd93, f_5131ba013c73, f_fb518fa57348, f_1321f0e3a6da, f_84b9f2f6e11d, f_bf05b6fe0c36, f_8a835e5882ff, f_74cb67f23807, f_26fb9a29d4f1, f_37030f445fdc, f_558085d86942, f_74c88cbc27c3, f_71e130765843, f_258c724d5cb9, f_5fe3447385c0, f_13a5cd906e65, f_3d39485eb93d, f_cd84b5beb27a, f_20fac399b928, f_617be328795b, f_b9e2b018c728, f_239c486c5b85, f_b1226a6fd7f3, f_88a3a4694722, f_ddf02d69288c, f_8ca38dfa2aa2, f_72b3f974924b, f_4b8252fb9793, f_a08e4a36edbc, f_6b54dc77dd6a, f_d6cb2ebd7ce6, f_dcc2d18cee6f, f_352dfc2ba188, f_1d96efc5edb4, f_f30456ec1609, f_a439f353b7b5, f_48da03717cb5, f_71f750e0d6a8, f_e28db453f17e, f_3b8ff43cdec4, f_80a478be1eca, f_7d2e6e15b76a, f_180ffc064645, f_6470e206b53c, f_080e5aa6ffa0, f_0b21435f2a3b, f_c1971978947c, f_d93db8bd2ba1, f_4226947aea04, f_e3191df96e4f, f_289f197c5c52, f_e004aab5c1d7, f_6edd3be8cfeb, f_d0e39a4c07a2, f_edd599abdde0, f_bff007bff0ba, f_dfe590138d76, f_600a5b4fda87, f_58083f63a53a, f_6019c3be8a09].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F1
