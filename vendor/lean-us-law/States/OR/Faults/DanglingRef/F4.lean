import UsLaw.Kernel.Fault
import States.OR.Admin.T123.S2
import States.OR.Admin.T137.S0
import States.OR.Admin.T137.S2
import States.OR.Admin.T150.S0
import States.OR.Admin.T150.S1
import States.OR.Admin.T150.S2
import States.OR.Admin.T170.S0
import States.OR.Admin.T172.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T543.S0
import States.OR.Admin.T575.S0
import States.OR.Admin.T581.S0
import States.OR.Admin.T581.S1
import States.OR.Admin.T581.S2
import States.OR.Admin.T705.S0
import States.OR.Admin.T715.S0
import States.OR.Admin.T731.S0
import States.OR.Admin.T735.S1
import States.OR.Admin.T736.S0
import States.OR.Admin.T736.S1
import States.OR.Admin.T813.S0
import States.OR.Admin.T813.S2
import States.OR.Code.T285C.Index
import States.OR.Code.T285C.S0
import States.OR.Code.T289.S0
import States.OR.Code.T291.S0
import States.OR.Code.T295.S0
import States.OR.Code.T305.Index
import States.OR.Code.T305.S0
import States.OR.Code.T307.Index
import States.OR.Code.T308.S0
import States.OR.Code.T311.S0
import States.OR.Code.T314.S0
import States.OR.Code.T315.S0
import States.OR.Code.T316.S0
import States.OR.Code.T317.S0
import States.OR.Code.T317A.S0
import States.OR.Code.T319.S0
import States.OR.Code.T323.S0
import States.OR.Code.T324.Index
import States.OR.Code.T326.S0
import States.OR.Code.T327.Index
import States.OR.Code.T327.S0
import States.OR.Code.T329.Index
import States.OR.Code.T332.Index
import States.OR.Code.T333.Index
import States.OR.Code.T338.Index
import States.OR.Code.T338.S0
import States.OR.Code.T341.S0
import States.OR.Code.T350.S0
import States.OR.Code.T357.S0
import States.OR.Code.T358.S0
import States.OR.Code.T36.Index
import States.OR.Code.T36.S0
import States.OR.Code.T367.S0
import States.OR.Code.T383.Index
import States.OR.Code.T390.S0
import States.OR.Code.T671.S0

namespace States.OR.Faults.DanglingRef.F4
open UsLaw

/-- /us/or/admin/t123/s123-674-0250/2: the provision cited is not in the official text -/
noncomputable def f_32f99b39dce9 : Fault := { id := "32f99b39dce9", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-0250», "2", some 6⟩, words := "ORS 285C.135(3)(b)(A)", evidence := .missing States.OR.Code.T285C.«s285C.135» "3/b/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-1600: the provision cited is not in the official text -/
noncomputable def f_474a2e59556f : Fault := { id := "474a2e59556f", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-1600», "", none⟩, words := "ORS 285C.135(4)(a)", evidence := .missing States.OR.Code.T285C.«s285C.135» "4/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-1700: the provision cited is not in the official text -/
noncomputable def f_40ba541c8fa7 : Fault := { id := "40ba541c8fa7", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-1700», "", none⟩, words := "ORS 285C.135(4)(b)", evidence := .missing States.OR.Code.T285C.«s285C.135» "4/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-0500/7: the provision cited is not in the official text -/
noncomputable def f_4adb2b3959d0 : Fault := { id := "4adb2b3959d0", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-0500», "7", some 17⟩, words := "ORS 285C.160(1)(b)", evidence := .missing States.OR.Code.T285C.«s285C.160» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-0001/2/a: the provision cited is not in the official text -/
noncomputable def f_98df6a560522 : Fault := { id := "98df6a560522", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-0001», "2/a", some 2⟩, words := "ORS 285C.160(2)(b)(A)", evidence := .missing States.OR.Code.T285C.«s285C.160» "2/b/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-650-4400/4: the provision cited is not in the official text -/
noncomputable def f_059bcdd38468 : Fault := { id := "059bcdd38468", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-650-4400», "4", some 13⟩, words := "ORS 285C.160(2)(b)(B)", evidence := .missing States.OR.Code.T285C.«s285C.160» "2/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-650-4800/2/g: the provision cited is not in the official text -/
noncomputable def f_68eae1ddb156 : Fault := { id := "68eae1ddb156", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-650-4800», "2/g", some 15⟩, words := "ORS 285C.160(2)(b)(B)", evidence := .missing States.OR.Code.T285C.«s285C.160» "2/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-0001/2/a: the provision cited is not in the official text -/
noncomputable def f_005304804293 : Fault := { id := "005304804293", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-0001», "2/a", some 2⟩, words := "ORS 285C.160(2)(b)(B)", evidence := .missing States.OR.Code.T285C.«s285C.160» "2/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-0700/5: the provision cited is not in the official text -/
noncomputable def f_d2ecdd2493f7 : Fault := { id := "d2ecdd2493f7", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-0700», "5", some 6⟩, words := "ORS 285C.160(2)(b)(B)", evidence := .missing States.OR.Code.T285C.«s285C.160» "2/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-668-4300/2: the provision cited is not in the official text -/
noncomputable def f_19fb80a3254d : Fault := { id := "19fb80a3254d", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-668-4300», "2", some 4⟩, words := "ORS 285C.162(3)(c)", evidence := .missing States.OR.Code.T285C.«s285C.162» "3/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-668-4300/3: the provision cited is not in the official text -/
noncomputable def f_70ad699a2544 : Fault := { id := "70ad699a2544", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-668-4300», "3", some 7⟩, words := "ORS 285C.162(3)(c)", evidence := .missing States.OR.Code.T285C.«s285C.162» "3/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-650-9600/3: the provision cited is not in the official text -/
noncomputable def f_bc46b1c60637 : Fault := { id := "bc46b1c60637", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-650-9600», "3", some 20⟩, words := "ORS 285C.175 (SEZ)", evidence := .missing States.OR.Code.T285C.«s285C.175» "SEZ", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-0350/5: the provision cited is not in the official text -/
noncomputable def f_7d628f4cadad : Fault := { id := "7d628f4cadad", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-0350», "5", some 7⟩, words := "ORS 285C.200(2)(d)", evidence := .missing States.OR.Code.T285C.«s285C.200» "2/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-674-4300/4/c/A: the provision cited is not in the official text -/
noncomputable def f_10508f0f9461 : Fault := { id := "10508f0f9461", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-674-4300», "4/c/A", some 14⟩, words := "ORS 285C.200(3)(b)(B)", evidence := .missing States.OR.Code.T285C.«s285C.200» "3/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-650-9500/2/a/B: the provision cited is not in the official text -/
noncomputable def f_e924475ac95b : Fault := { id := "e924475ac95b", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-650-9500», "2/a/B", some 6⟩, words := "ORS 285C.255(3)", evidence := .missing States.OR.Code.T285C.«s285C.255» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-668-2300/4: the provision cited is not in the official text -/
noncomputable def f_397cf0f1d0f4 : Fault := { id := "397cf0f1d0f4", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-668-2300», "4", some 6⟩, words := "ORS 285C.402(4)", evidence := .notAmong "402" "/us/or/code/t285C/s285C." States.OR.Code.T285C.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-668-4300/2: the provision cited is not in the official text -/
noncomputable def f_2642f602a383 : Fault := { id := "2642f602a383", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-668-4300», "2", some 4⟩, words := "285C.405(3)(c)", evidence := .missing States.OR.Code.T285C.«s285C.405» "3/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-668-4300/3: the provision cited is not in the official text -/
noncomputable def f_5d1a3a8cc65f : Fault := { id := "5d1a3a8cc65f", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-668-4300», "3", some 7⟩, words := "285C.405(3)(c)", evidence := .missing States.OR.Code.T285C.«s285C.405» "3/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-630-0090/3: the provision cited is not in the official text -/
noncomputable def f_b74473d61e59 : Fault := { id := "b74473d61e59", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-630-0090», "3", some 4⟩, words := "ORS 285C.653(s)", evidence := .missing States.OR.Code.T285C.«s285C.653» "s", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t172/s172-005-0020: the provision cited is not in the official text -/
noncomputable def f_d06076d19f83 : Fault := { id := "d06076d19f83", kind := .danglingRef, site := ⟨States.OR.Admin.T172.«s172-005-0020», "", none⟩, words := "289.005(11)", evidence := .missing States.OR.Code.T289.«s289.005» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t172/s172-005-0060: the provision cited is not in the official text -/
noncomputable def f_080a409bf7be : Fault := { id := "080a409bf7be", kind := .danglingRef, site := ⟨States.OR.Admin.T172.«s172-005-0060», "", none⟩, words := "289.005(6)", evidence := .missing States.OR.Code.T289.«s289.005» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t172/s172-005-0010: the provision cited is not in the official text -/
noncomputable def f_4a6f1b979042 : Fault := { id := "4a6f1b979042", kind := .danglingRef, site := ⟨States.OR.Admin.T172.«s172-005-0010», "", none⟩, words := "289.005(9)", evidence := .missing States.OR.Code.T289.«s289.005» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t172/s172-005-0040: the provision cited is not in the official text -/
noncomputable def f_a8c59f2fd070 : Fault := { id := "a8c59f2fd070", kind := .danglingRef, site := ⟨States.OR.Admin.T172.«s172-005-0040», "", none⟩, words := "289.125(5)(c)", evidence := .missing States.OR.Code.T289.«s289.125» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-045-0015: the provision cited is not in the official text -/
noncomputable def f_0bb077eca544 : Fault := { id := "0bb077eca544", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-045-0015», "", none⟩, words := "291.045(7)", evidence := .missing States.OR.Code.T291.«s291.045» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t813/s813-003-0001: the provision cited is not in the official text -/
noncomputable def f_a4e912c8bb3e : Fault := { id := "a4e912c8bb3e", kind := .danglingRef, site := ⟨States.OR.Admin.T813.«s813-003-0001», "", none⟩, words := "ORS 291.055(c)", evidence := .missing States.OR.Code.T291.«s291.055» "c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0030: the provision cited is not in the official text -/
noncomputable def f_f992a24acebd : Fault := { id := "f992a24acebd", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0030», "", none⟩, words := "295.001(19)(f)", evidence := .missing States.OR.Code.T295.«s295.001» "19/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0040: the provision cited is not in the official text -/
noncomputable def f_9cf0303e871e : Fault := { id := "9cf0303e871e", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0040», "", none⟩, words := "295.001(19)(g)", evidence := .missing States.OR.Code.T295.«s295.001» "19/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0080/1: the provision cited is not in the official text -/
noncomputable def f_779fc52a59d7 : Fault := { id := "779fc52a59d7", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0080», "1", some 0⟩, words := "ORS 295.001(6)(b)", evidence := .missing States.OR.Code.T295.«s295.001» "6/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0080/2: the provision cited is not in the official text -/
noncomputable def f_029ee34f1ad4 : Fault := { id := "029ee34f1ad4", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0080», "2", some 1⟩, words := "ORS 295.001(6)(b)(C)", evidence := .missing States.OR.Code.T295.«s295.001» "6/b/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0080/4: the provision cited is not in the official text -/
noncomputable def f_c845898bd2be : Fault := { id := "c845898bd2be", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0080», "4", some 3⟩, words := "ORS 295.001(6)(b)(C)", evidence := .missing States.OR.Code.T295.«s295.001» "6/b/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0080/5: the provision cited is not in the official text -/
noncomputable def f_99365045f606 : Fault := { id := "99365045f606", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0080», "5", some 4⟩, words := "ORS 295.001(6)(b)(C)", evidence := .missing States.OR.Code.T295.«s295.001» "6/b/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-040-0050: the provision cited is not in the official text -/
noncomputable def f_186de684b95c : Fault := { id := "186de684b95c", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-040-0050», "", none⟩, words := "295.006(2)(3)", evidence := .missing States.OR.Code.T295.«s295.006» "2/3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-315-0012/2: the provision cited is not in the official text -/
noncomputable def f_a9b8f5d615d6 : Fault := { id := "a9b8f5d615d6", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-315-0012», "2", some 1⟩, words := "ORS 305.104(5)", evidence := .notAmong "104" "/us/or/code/t305/s305." States.OR.Code.T305.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0285/4/b/A: the provision cited is not in the official text -/
noncomputable def f_27aab0666cce : Fault := { id := "27aab0666cce", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0285», "4/b/A", some 6⟩, words := "ORS 305.275(5)", evidence := .missing States.OR.Code.T305.«s305.275» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-690-2300/4: the provision cited is not in the official text -/
noncomputable def f_56d97a0c2780 : Fault := { id := "56d97a0c2780", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-690-2300», "4", some 8⟩, words := "307.124", evidence := .notAmong "124" "/us/or/code/t307/s307." States.OR.Code.T307.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0050/2: the provision cited is not in the official text -/
noncomputable def f_04db970d2c5a : Fault := { id := "04db970d2c5a", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-308-0050», "2", some 3⟩, words := "ORS 308.010(4)(a)", evidence := .missing States.OR.Code.T308.«s308.010» "4/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0060/3: the provision cited is not in the official text -/
noncomputable def f_49502de4c7d5 : Fault := { id := "49502de4c7d5", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-308-0060», "3", some 2⟩, words := "ORS 308.010(4)(a)", evidence := .missing States.OR.Code.T308.«s308.010» "4/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0615/3/a: the provision cited is not in the official text -/
noncomputable def f_f98f39c9a3e3 : Fault := { id := "f98f39c9a3e3", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-308-0615», "3/a", some 3⟩, words := "ORS 308.256(2)(b)", evidence := .missing States.OR.Code.T308.«s308.256» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0540/2/b: the provision cited is not in the official text -/
noncomputable def f_08cd8109333a : Fault := { id := "08cd8109333a", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-308-0540», "2/b", some 7⟩, words := "ORS 308.510(4)(c)", evidence := .missing States.OR.Code.T308.«s308.510» "4/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0550/2: the provision cited is not in the official text -/
noncomputable def f_4168e870a251 : Fault := { id := "4168e870a251", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-308-0550», "2", some 1⟩, words := "ORS 308.515(2)(b)", evidence := .missing States.OR.Code.T308.«s308.515» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-310-0050/9: the provision cited is not in the official text -/
noncomputable def f_fa9831327850 : Fault := { id := "fa9831327850", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-310-0050», "9", some 8⟩, words := "ORS 311.105(A)", evidence := .missing States.OR.Code.T311.«s311.105» "A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0285/2: the provision cited is not in the official text -/
noncomputable def f_ec6473ebc613 : Fault := { id := "ec6473ebc613", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0285», "2", some 1⟩, words := "ORS 314.400(2)(a)(B)", evidence := .missing States.OR.Code.T314.«s314.400» "2/a/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0285/2: the provision cited is not in the official text -/
noncomputable def f_316cfd7ab5c2 : Fault := { id := "316cfd7ab5c2", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0285», "2", some 1⟩, words := "314.400(2)(a)(B)", evidence := .missing States.OR.Code.T314.«s314.400» "2/a/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0385/3: the provision cited is not in the official text -/
noncomputable def f_25814adb06a9 : Fault := { id := "25814adb06a9", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0385», "3", some 2⟩, words := "ORS 314.650(2)(a)", evidence := .missing States.OR.Code.T314.«s314.650» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0437/1/a: the provision cited is not in the official text -/
noncomputable def f_5524483d7b02 : Fault := { id := "5524483d7b02", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0437», "1/a", some 1⟩, words := "ORS 314.665(6)(a)", evidence := .missing States.OR.Code.T314.«s314.665» "6/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0437/2: the provision cited is not in the official text -/
noncomputable def f_4a7dc9a80224 : Fault := { id := "4a7dc9a80224", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0437», "2", some 3⟩, words := "ORS 314.665(6)(a)", evidence := .missing States.OR.Code.T314.«s314.665» "6/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0437/1/b: the provision cited is not in the official text -/
noncomputable def f_7c3658b451fb : Fault := { id := "7c3658b451fb", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0437», "1/b", some 2⟩, words := "ORS 314.665(6)(b)", evidence := .missing States.OR.Code.T314.«s314.665» "6/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-105-0050/2/j: the provision cited is not in the official text -/
noncomputable def f_bf88ea9ca2e8 : Fault := { id := "bf88ea9ca2e8", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-105-0050», "2/j", some 16⟩, words := "ORS 314.835(2)(b)", evidence := .missing States.OR.Code.T314.«s314.835» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/code/t315/s315.056/4/a: Says 'subsection (5) of this subsection' instead of 'subsection (5) of this section'. -/
noncomputable def f_3ff817aac008 : Fault := { id := "3ff817aac008", kind := .danglingRef, site := ⟨States.OR.Code.T315.«s315.056», "4/a", some 12⟩, words := "subsection (5) of this subsection", evidence := .missing States.OR.Code.T315.«s315.056» "4/5", note := "Says 'subsection (5) of this subsection' instead of 'subsection (5) of this section'." }
/-- /us/or/admin/t813/s813-300-0010: the provision cited is not in the official text -/
noncomputable def f_a3b71aca673f : Fault := { id := "a3b71aca673f", kind := .danglingRef, site := ⟨States.OR.Admin.T813.«s813-300-0010», "", none⟩, words := "ORS 316.027 (16)", evidence := .missing States.OR.Code.T316.«s316.027» "16", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0285/4/b/C: the provision cited is not in the official text -/
noncomputable def f_3edc1021c21f : Fault := { id := "3edc1021c21f", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0285», "4/b/C", some 8⟩, words := "ORS 316.162(3)(b)", evidence := .missing States.OR.Code.T316.«s316.162» "3/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-305-0068/2: the provision cited is not in the official text -/
noncomputable def f_074ad9ce76e6 : Fault := { id := "074ad9ce76e6", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-305-0068», "2", some 1⟩, words := "ORS 316.177(4)", evidence := .missing States.OR.Code.T316.«s316.177» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-305-0062/3: the provision cited is not in the official text -/
noncomputable def f_10fb370e43c2 : Fault := { id := "10fb370e43c2", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-305-0062», "3", some 6⟩, words := "316.202(5)(b)", evidence := .missing States.OR.Code.T316.«s316.202» "5/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-316-0359/6/d: the provision cited is not in the official text -/
noncomputable def f_4b1c51a2924f : Fault := { id := "4b1c51a2924f", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-316-0359», "6/d", some 50⟩, words := "ORS 316.202(5)(b)", evidence := .missing States.OR.Code.T316.«s316.202» "5/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-317-0240/2: the provision cited is not in the official text -/
noncomputable def f_9cb42236c081 : Fault := { id := "9cb42236c081", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-317-0240», "2", some 1⟩, words := "ORS 317.080(12)", evidence := .missing States.OR.Code.T317.«s317.080» "12", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-317-0640: the provision cited is not in the official text -/
noncomputable def f_16fb7d50fed4 : Fault := { id := "16fb7d50fed4", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-317-0640», "", none⟩, words := "subsection (2)(b) of ORS 317.715", evidence := .missing States.OR.Code.T317.«s317.715» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-317-1500/2: the provision cited is not in the official text -/
noncomputable def f_a38f65c2e6fe : Fault := { id := "a38f65c2e6fe", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-317-1500», "2", some 6⟩, words := "ORS 317A.161(2)", evidence := .missing States.OR.Code.T317A.«s317A.161» "2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-176-0100/3: the provision cited is not in the official text -/
noncomputable def f_33eb10d4a2ed : Fault := { id := "33eb10d4a2ed", kind := .danglingRef, site := ⟨States.OR.Admin.T735.«s735-176-0100», "3", some 2⟩, words := "ORS 319.030 (6)", evidence := .missing States.OR.Code.T319.«s319.030» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-176-0170/3: the provision cited is not in the official text -/
noncomputable def f_f4728519c266 : Fault := { id := "f4728519c266", kind := .danglingRef, site := ⟨States.OR.Admin.T735.«s735-176-0170», "3", some 11⟩, words := "ORS 319.520(13)(b)", evidence := .missing States.OR.Code.T319.«s319.520» "13/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-105-0020/2: the provision cited is not in the official text -/
noncomputable def f_f5d381a87d3b : Fault := { id := "f5d381a87d3b", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-105-0020», "2", some 1⟩, words := "ORS 323.806(2)(a)(A)", evidence := .missing States.OR.Code.T323.«s323.806» "2/a/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t715/s715-045-0003/11: the provision cited is not in the official text -/
noncomputable def f_6c989ce36f67 : Fault := { id := "6c989ce36f67", kind := .danglingRef, site := ⟨States.OR.Admin.T715.«s715-045-0003», "11", some 16⟩, words := "ORS 324.143", evidence := .notAmong "143" "/us/or/code/t324/s324." States.OR.Code.T324.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-021-0023: the provision cited is not in the official text -/
noncomputable def f_935cc6896eb1 : Fault := { id := "935cc6896eb1", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-021-0023», "", none⟩, words := "326.051(g)", evidence := .missing States.OR.Code.T326.«s326.051» "g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-023-0102/2: the provision cited is not in the official text -/
noncomputable def f_b37125155c71 : Fault := { id := "b37125155c71", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-023-0102», "2", some 4⟩, words := "ORS 327.013(1)(c)(A)(v)(i)", evidence := .missing States.OR.Code.T327.«s327.013» "1/c/A/v/i", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-023-0006/9: the provision cited is not in the official text -/
noncomputable def f_ffc03061b091 : Fault := { id := "ffc03061b091", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-023-0006», "9", some 70⟩, words := "ORS 327.013(7)(a)", evidence := .missing States.OR.Code.T327.«s327.013» "7/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-023-0100/2: the provision cited is not in the official text -/
noncomputable def f_abeeb4d970a4 : Fault := { id := "abeeb4d970a4", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-023-0100», "2", some 10⟩, words := "ORS 327.013(7)(a)(A)", evidence := .missing States.OR.Code.T327.«s327.013» "7/a/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-023-0100/4: the provision cited is not in the official text -/
noncomputable def f_a201249de7cb : Fault := { id := "a201249de7cb", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-023-0100», "4", some 27⟩, words := "ORS 327.013(7)(a)(B)", evidence := .missing States.OR.Code.T327.«s327.013» "7/a/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-015-2940/5: the provision cited is not in the official text -/
noncomputable def f_6a696eb35032 : Fault := { id := "6a696eb35032", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-015-2940», "5", some 16⟩, words := "ORS 327.036", evidence := .notAmong "036" "/us/or/code/t327/s327." States.OR.Code.T327.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-003-0065/7: the provision cited is not in the official text -/
noncomputable def f_695986352f62 : Fault := { id := "695986352f62", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-003-0065», "7", some 10⟩, words := "ORS 327.169(3)(a)(A)", evidence := .missing States.OR.Code.T327.«s327.169» "3/a/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-017-0359/2: the provision cited is not in the official text -/
noncomputable def f_89a5c8b6fe80 : Fault := { id := "89a5c8b6fe80", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-017-0359», "2", some 1⟩, words := "327.820(3)(a)(D)", evidence := .missing States.OR.Code.T327.«s327.820» "3/a/D", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-017-0807/3/b: the provision cited is not in the official text -/
noncomputable def f_ab99e2aa6ce2 : Fault := { id := "ab99e2aa6ce2", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-017-0807», "3/b", some 8⟩, words := "ORS 327.843(1)(d)", evidence := .missing States.OR.Code.T327.«s327.843» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-021-0003/4: the provision cited is not in the official text -/
noncomputable def f_168fdf9b99d7 : Fault := { id := "168fdf9b99d7", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-021-0003», "4", some 11⟩, words := "ORS 329.251 (2)(a)(D)", evidence := .notAmong "251" "/us/or/code/t329/s329." States.OR.Code.T329.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t705/s705-010-0070/1: the provision cited is not in the official text -/
noncomputable def f_a98f3da12d8d : Fault := { id := "a98f3da12d8d", kind := .danglingRef, site := ⟨States.OR.Admin.T705.«s705-010-0070», "1", some 0⟩, words := "ORS 332.022", evidence := .notAmong "022" "/us/or/code/t332/s332." States.OR.Code.T332.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-017-0011/9: the provision cited is not in the official text -/
noncomputable def f_f2a8c9ffc744 : Fault := { id := "f2a8c9ffc744", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-017-0011», "9", some 8⟩, words := "ORS 332.480(2)", evidence := .notAmong "480" "/us/or/code/t332/s332." States.OR.Code.T332.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-017-0011/10: the provision cited is not in the official text -/
noncomputable def f_d1bcd84a1189 : Fault := { id := "d1bcd84a1189", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-017-0011», "10", some 9⟩, words := "ORS 332.480(3)", evidence := .notAmong "480" "/us/or/code/t332/s332." States.OR.Code.T332.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-017-0011/11: the provision cited is not in the official text -/
noncomputable def f_a17fe114592f : Fault := { id := "a17fe114592f", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-017-0011», "11", some 10⟩, words := "ORS 332.480(4)", evidence := .notAmong "480" "/us/or/code/t332/s332." States.OR.Code.T332.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-021-0037/3/c/B: the provision cited is not in the official text -/
noncomputable def f_edd66404302b : Fault := { id := "edd66404302b", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-021-0037», "3/c/B", some 25⟩, words := "ORS 333.055", evidence := .notAmong "055" "/us/or/code/t333/s333." States.OR.Code.T333.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-026-0005/8: the provision cited is not in the official text -/
noncomputable def f_1338fb233fab : Fault := { id := "1338fb233fab", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-026-0005», "8", some 16⟩, words := "ORS 338.005(6)", evidence := .missing States.OR.Code.T338.«s338.005» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-017-0438/3/a: the provision cited is not in the official text -/
noncomputable def f_e25424758173 : Fault := { id := "e25424758173", kind := .danglingRef, site := ⟨States.OR.Admin.T581.«s581-017-0438», "3/a", some 11⟩, words := "ORS 338.431", evidence := .notAmong "431" "/us/or/code/t338/s338." States.OR.Code.T338.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t575/s575-039-0070/1: the provision cited is not in the official text -/
noncomputable def f_93d8b937c5e2 : Fault := { id := "93d8b937c5e2", kind := .danglingRef, site := ⟨States.OR.Admin.T575.«s575-039-0070», "1", some 0⟩, words := "ORS 341.522(6)(a)(D)", evidence := .missing States.OR.Code.T341.«s341.522» "6/a/D", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t715/s715-013-0030: the provision cited is not in the official text -/
noncomputable def f_5cd335882bef : Fault := { id := "5cd335882bef", kind := .danglingRef, site := ⟨States.OR.Admin.T715.«s715-013-0030», "", none⟩, words := "350.075(3)(E)(B)(iii)(f)", evidence := .missing States.OR.Code.T350.«s350.075» "3/E/B/iii/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t715/s715-013-0062: the provision cited is not in the official text -/
noncomputable def f_e8c65314a7f7 : Fault := { id := "e8c65314a7f7", kind := .danglingRef, site := ⟨States.OR.Admin.T715.«s715-013-0062», "", none⟩, words := "350.075(3)(iiI)(f)", evidence := .missing States.OR.Code.T350.«s350.075» "3/iiI/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t715/s715-013-0060: the provision cited is not in the official text -/
noncomputable def f_1f98489c4a58 : Fault := { id := "1f98489c4a58", kind := .danglingRef, site := ⟨States.OR.Admin.T715.«s715-013-0060», "", none⟩, words := "350.075(3)(iii)(f)", evidence := .missing States.OR.Code.T350.«s350.075» "3/iii/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t715/s715-013-0064: the provision cited is not in the official text -/
noncomputable def f_ea6fae22dd71 : Fault := { id := "ea6fae22dd71", kind := .danglingRef, site := ⟨States.OR.Admin.T715.«s715-013-0064», "", none⟩, words := "350.075(3)(iii)(f)", evidence := .missing States.OR.Code.T350.«s350.075» "3/iii/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t715/s715-013-0066: the provision cited is not in the official text -/
noncomputable def f_7a3f26b3383d : Fault := { id := "7a3f26b3383d", kind := .danglingRef, site := ⟨States.OR.Admin.T715.«s715-013-0066», "", none⟩, words := "350.075(3)(iii)(f)", evidence := .missing States.OR.Code.T350.«s350.075» "3/iii/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t543/s543-020-0080: the provision cited is not in the official text -/
noncomputable def f_b47512b6f016 : Fault := { id := "b47512b6f016", kind := .danglingRef, site := ⟨States.OR.Admin.T543.«s543-020-0080», "", none⟩, words := "357.115(1)(2)", evidence := .missing States.OR.Code.T357.«s357.115» "1/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-050-0125/2/e: the provision cited is not in the official text -/
noncomputable def f_0669537aca5c : Fault := { id := "0669537aca5c", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-050-0125», "2/e", some 6⟩, words := "ORS 358.500(4)(a)(C)", evidence := .missing States.OR.Code.T358.«s358.500» "4/a/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-050-0125/8: the provision cited is not in the official text -/
noncomputable def f_46d4dc697c10 : Fault := { id := "46d4dc697c10", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-050-0125», "8", some 13⟩, words := "ORS 358.500(5)(a)", evidence := .missing States.OR.Code.T358.«s358.500» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-050-0125/9: the provision cited is not in the official text -/
noncomputable def f_6d6012464d9f : Fault := { id := "6d6012464d9f", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-050-0125», "9", some 14⟩, words := "ORS 358.500(5)(b)", evidence := .missing States.OR.Code.T358.«s358.500» "5/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-053-0300: the provision cited is not in the official text -/
noncomputable def f_6ffd231869c0 : Fault := { id := "6ffd231869c0", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-053-0300», "", none⟩, words := "358.595(2f)", evidence := .missing States.OR.Code.T358.«s358.595» "2f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-053-0305: the provision cited is not in the official text -/
noncomputable def f_221dec156792 : Fault := { id := "221dec156792", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-053-0305», "", none⟩, words := "358.595(2f)", evidence := .missing States.OR.Code.T358.«s358.595» "2f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-053-0315: the provision cited is not in the official text -/
noncomputable def f_915f9b0964bf : Fault := { id := "915f9b0964bf", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-053-0315», "", none⟩, words := "358.595(2f)", evidence := .missing States.OR.Code.T358.«s358.595» "2f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-053-0325: the provision cited is not in the official text -/
noncomputable def f_65a497b4ce70 : Fault := { id := "65a497b4ce70", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-053-0325», "", none⟩, words := "358.595(2f)", evidence := .missing States.OR.Code.T358.«s358.595» "2f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-052-0010/1/i/A: the provision cited is not in the official text -/
noncomputable def f_0589ccd80474 : Fault := { id := "0589ccd80474", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-052-0010», "1/i/A", some 14⟩, words := "ORS 358.595(3)", evidence := .missing States.OR.Code.T358.«s358.595» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-020-0707/1: the provision cited is not in the official text -/
noncomputable def f_6d77af698536 : Fault := { id := "6d77af698536", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-020-0707», "1", some 0⟩, words := "ORS 36.155(1)(b)", evidence := .missing States.OR.Code.T36.«s36.155» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/code/t671/s671.703/4/d: ORS 36.760 does not exist; context shows it is a typo for ORS 36.710. -/
noncomputable def f_b9f48ae67be2 : Fault := { id := "b9f48ae67be2", kind := .danglingRef, site := ⟨States.OR.Code.T671.«s671.703», "4/d", some 7⟩, words := "36.760", evidence := .notAmong "760" "/us/or/code/t36/s36." States.OR.Code.T36.Idx.index 1 0, note := "ORS 36.760 does not exist; context shows it is a typo for ORS 36.710." }
/-- /us/or/admin/t731/s731-036-0020/23: the provision cited is not in the official text -/
noncomputable def f_c8f07edacdc6 : Fault := { id := "c8f07edacdc6", kind := .danglingRef, site := ⟨States.OR.Admin.T731.«s731-036-0020», "23", some 28⟩, words := "ORS 367.080(1)(e)", evidence := .missing States.OR.Code.T367.«s367.080» "1/e", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t731/s731-040-0039/3: the provision cited is not in the official text -/
noncomputable def f_a46b22523774 : Fault := { id := "a46b22523774", kind := .danglingRef, site := ⟨States.OR.Admin.T731.«s731-040-0039», "3", some 2⟩, words := "ORS 383.0004", evidence := .notAmong "0004" "/us/or/code/t383/s383." States.OR.Code.T383.Idx.index 0 0, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-045-0006: the provision cited is not in the official text -/
noncomputable def f_d79b181783ec : Fault := { id := "d79b181783ec", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-045-0006», "", none⟩, words := "390.124(4)", evidence := .missing States.OR.Code.T390.«s390.124» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-045-0011: the provision cited is not in the official text -/
noncomputable def f_bd128f861dd4 : Fault := { id := "bd128f861dd4", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-045-0011», "", none⟩, words := "390.124(4)", evidence := .missing States.OR.Code.T390.«s390.124» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-045-0100: the provision cited is not in the official text -/
noncomputable def f_1feac1039b93 : Fault := { id := "1feac1039b93", kind := .danglingRef, site := ⟨States.OR.Admin.T736.«s736-045-0100», "", none⟩, words := "390.124(4)", evidence := .missing States.OR.Code.T390.«s390.124» "4", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_32f99b39dce9, f_474a2e59556f, f_40ba541c8fa7, f_4adb2b3959d0, f_98df6a560522, f_059bcdd38468, f_68eae1ddb156, f_005304804293, f_d2ecdd2493f7, f_19fb80a3254d].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_70ad699a2544, f_bc46b1c60637, f_7d628f4cadad, f_10508f0f9461, f_e924475ac95b, f_397cf0f1d0f4, f_2642f602a383, f_5d1a3a8cc65f, f_b74473d61e59, f_d06076d19f83].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_080a409bf7be, f_4a6f1b979042, f_a8c59f2fd070, f_0bb077eca544, f_a4e912c8bb3e, f_f992a24acebd, f_9cf0303e871e, f_779fc52a59d7, f_029ee34f1ad4, f_c845898bd2be].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_99365045f606, f_186de684b95c, f_a9b8f5d615d6, f_27aab0666cce, f_56d97a0c2780, f_04db970d2c5a, f_49502de4c7d5, f_f98f39c9a3e3, f_08cd8109333a, f_4168e870a251].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_fa9831327850, f_ec6473ebc613, f_316cfd7ab5c2, f_25814adb06a9, f_5524483d7b02, f_4a7dc9a80224, f_7c3658b451fb, f_bf88ea9ca2e8, f_3ff817aac008, f_a3b71aca673f].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_3edc1021c21f, f_074ad9ce76e6, f_10fb370e43c2, f_4b1c51a2924f, f_9cb42236c081, f_16fb7d50fed4, f_a38f65c2e6fe, f_33eb10d4a2ed, f_f4728519c266, f_f5d381a87d3b].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_6c989ce36f67, f_935cc6896eb1, f_b37125155c71, f_ffc03061b091, f_abeeb4d970a4, f_a201249de7cb, f_6a696eb35032, f_695986352f62, f_89a5c8b6fe80, f_ab99e2aa6ce2].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_168fdf9b99d7, f_a98f3da12d8d, f_f2a8c9ffc744, f_d1bcd84a1189, f_a17fe114592f, f_edd66404302b, f_1338fb233fab, f_e25424758173, f_93d8b937c5e2, f_5cd335882bef].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_e8c65314a7f7, f_1f98489c4a58, f_ea6fae22dd71, f_7a3f26b3383d, f_b47512b6f016, f_0669537aca5c, f_46d4dc697c10, f_6d6012464d9f, f_6ffd231869c0, f_221dec156792].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_915f9b0964bf, f_65a497b4ce70, f_0589ccd80474, f_6d77af698536, f_b9f48ae67be2, f_c8f07edacdc6, f_a46b22523774, f_d79b181783ec, f_bd128f861dd4, f_1feac1039b93].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_32f99b39dce9, f_474a2e59556f, f_40ba541c8fa7, f_4adb2b3959d0, f_98df6a560522, f_059bcdd38468, f_68eae1ddb156, f_005304804293, f_d2ecdd2493f7, f_19fb80a3254d, f_70ad699a2544, f_bc46b1c60637, f_7d628f4cadad, f_10508f0f9461, f_e924475ac95b, f_397cf0f1d0f4, f_2642f602a383, f_5d1a3a8cc65f, f_b74473d61e59, f_d06076d19f83, f_080a409bf7be, f_4a6f1b979042, f_a8c59f2fd070, f_0bb077eca544, f_a4e912c8bb3e, f_f992a24acebd, f_9cf0303e871e, f_779fc52a59d7, f_029ee34f1ad4, f_c845898bd2be, f_99365045f606, f_186de684b95c, f_a9b8f5d615d6, f_27aab0666cce, f_56d97a0c2780, f_04db970d2c5a, f_49502de4c7d5, f_f98f39c9a3e3, f_08cd8109333a, f_4168e870a251, f_fa9831327850, f_ec6473ebc613, f_316cfd7ab5c2, f_25814adb06a9, f_5524483d7b02, f_4a7dc9a80224, f_7c3658b451fb, f_bf88ea9ca2e8, f_3ff817aac008, f_a3b71aca673f, f_3edc1021c21f, f_074ad9ce76e6, f_10fb370e43c2, f_4b1c51a2924f, f_9cb42236c081, f_16fb7d50fed4, f_a38f65c2e6fe, f_33eb10d4a2ed, f_f4728519c266, f_f5d381a87d3b, f_6c989ce36f67, f_935cc6896eb1, f_b37125155c71, f_ffc03061b091, f_abeeb4d970a4, f_a201249de7cb, f_6a696eb35032, f_695986352f62, f_89a5c8b6fe80, f_ab99e2aa6ce2, f_168fdf9b99d7, f_a98f3da12d8d, f_f2a8c9ffc744, f_d1bcd84a1189, f_a17fe114592f, f_edd66404302b, f_1338fb233fab, f_e25424758173, f_93d8b937c5e2, f_5cd335882bef, f_e8c65314a7f7, f_1f98489c4a58, f_ea6fae22dd71, f_7a3f26b3383d, f_b47512b6f016, f_0669537aca5c, f_46d4dc697c10, f_6d6012464d9f, f_6ffd231869c0, f_221dec156792, f_915f9b0964bf, f_65a497b4ce70, f_0589ccd80474, f_6d77af698536, f_b9f48ae67be2, f_c8f07edacdc6, f_a46b22523774, f_d79b181783ec, f_bd128f861dd4, f_1feac1039b93]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_32f99b39dce9, f_474a2e59556f, f_40ba541c8fa7, f_4adb2b3959d0, f_98df6a560522, f_059bcdd38468, f_68eae1ddb156, f_005304804293, f_d2ecdd2493f7, f_19fb80a3254d, f_70ad699a2544, f_bc46b1c60637, f_7d628f4cadad, f_10508f0f9461, f_e924475ac95b, f_397cf0f1d0f4, f_2642f602a383, f_5d1a3a8cc65f, f_b74473d61e59, f_d06076d19f83, f_080a409bf7be, f_4a6f1b979042, f_a8c59f2fd070, f_0bb077eca544, f_a4e912c8bb3e, f_f992a24acebd, f_9cf0303e871e, f_779fc52a59d7, f_029ee34f1ad4, f_c845898bd2be, f_99365045f606, f_186de684b95c, f_a9b8f5d615d6, f_27aab0666cce, f_56d97a0c2780, f_04db970d2c5a, f_49502de4c7d5, f_f98f39c9a3e3, f_08cd8109333a, f_4168e870a251, f_fa9831327850, f_ec6473ebc613, f_316cfd7ab5c2, f_25814adb06a9, f_5524483d7b02, f_4a7dc9a80224, f_7c3658b451fb, f_bf88ea9ca2e8, f_3ff817aac008, f_a3b71aca673f, f_3edc1021c21f, f_074ad9ce76e6, f_10fb370e43c2, f_4b1c51a2924f, f_9cb42236c081, f_16fb7d50fed4, f_a38f65c2e6fe, f_33eb10d4a2ed, f_f4728519c266, f_f5d381a87d3b, f_6c989ce36f67, f_935cc6896eb1, f_b37125155c71, f_ffc03061b091, f_abeeb4d970a4, f_a201249de7cb, f_6a696eb35032, f_695986352f62, f_89a5c8b6fe80, f_ab99e2aa6ce2, f_168fdf9b99d7, f_a98f3da12d8d, f_f2a8c9ffc744, f_d1bcd84a1189, f_a17fe114592f, f_edd66404302b, f_1338fb233fab, f_e25424758173, f_93d8b937c5e2, f_5cd335882bef, f_e8c65314a7f7, f_1f98489c4a58, f_ea6fae22dd71, f_7a3f26b3383d, f_b47512b6f016, f_0669537aca5c, f_46d4dc697c10, f_6d6012464d9f, f_6ffd231869c0, f_221dec156792, f_915f9b0964bf, f_65a497b4ce70, f_0589ccd80474, f_6d77af698536, f_b9f48ae67be2, f_c8f07edacdc6, f_a46b22523774, f_d79b181783ec, f_bd128f861dd4, f_1feac1039b93].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DanglingRef.F4
