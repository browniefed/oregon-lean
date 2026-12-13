import UsLaw.Kernel.Fault
import States.OR.Admin.T137.S0
import States.OR.Admin.T141.S0
import States.OR.Admin.T150.S2
import States.OR.Admin.T160.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T330.S0
import States.OR.Admin.T345.S0
import States.OR.Admin.T409.S0
import States.OR.Admin.T413.S2
import States.OR.Admin.T438.S0
import States.OR.Admin.T603.S0
import States.OR.Admin.T603.S1
import States.OR.Admin.T603.S3
import States.OR.Admin.T603.S4
import States.OR.Admin.T603.S5
import States.OR.Admin.T628.S0
import States.OR.Admin.T629.S1
import States.OR.Admin.T632.S0
import States.OR.Admin.T635.S1
import States.OR.Admin.T635.S4
import States.OR.Admin.T660.S1
import States.OR.Admin.T669.S0
import States.OR.Admin.T670.S0
import States.OR.Admin.T678.S0
import States.OR.Admin.T690.S0
import States.OR.Admin.T690.S1
import States.OR.Admin.T695.S0
import States.OR.Admin.T813.S2
import States.OR.Admin.T837.S0
import States.OR.Admin.T839.S0
import States.OR.Admin.T839.S1
import States.OR.Admin.T845.S0
import States.OR.Admin.T860.S1
import States.OR.Admin.T918.S0
import States.OR.Code.T469.Index
import States.OR.Code.T469.S0
import States.OR.Code.T469B.S0
import States.OR.Code.T470.S0
import States.OR.Code.T471.S0
import States.OR.Code.T475.S0
import States.OR.Code.T475C.Index
import States.OR.Code.T475C.S0
import States.OR.Code.T476.S0
import States.OR.Code.T479.S0
import States.OR.Code.T485.Index
import States.OR.Code.T497.S0
import States.OR.Code.T498.S0
import States.OR.Code.T501.Index
import States.OR.Code.T506.S0
import States.OR.Code.T509.S0
import States.OR.Code.T517.Index
import States.OR.Code.T517.S0
import States.OR.Code.T522.Index
import States.OR.Code.T526.S0
import States.OR.Code.T537.Index
import States.OR.Code.T537.S0
import States.OR.Code.T541.S0
import States.OR.Code.T547.Index
import States.OR.Code.T56.S0
import States.OR.Code.T570.Index
import States.OR.Code.T576.S0
import States.OR.Code.T578.S0
import States.OR.Code.T596.S0
import States.OR.Code.T609.S0
import States.OR.Code.T616.S0
import States.OR.Code.T618.Index
import States.OR.Code.T622.Index
import States.OR.Code.T622.S0
import States.OR.Code.T624.S0
import States.OR.Code.T628.S0
import States.OR.Code.T633.S0
import States.OR.Code.T634.S0
import States.OR.Code.T646.S0
import States.OR.Code.T652.Index
import States.OR.Code.T652.S0
import States.OR.Code.T653.S0
import States.OR.Code.T656.S0

namespace States.OR.Faults.DanglingRef.F7
open UsLaw

/-- /us/or/admin/t330/s330-010-0010: the provision cited is not in the official text -/
noncomputable def f_3d4ceec057dc : Fault := { id := "3d4ceec057dc", kind := .danglingRef, site := ⟨States.OR.Admin.T330.«s330-010-0010», "", none⟩, words := "ORS 469.040(a)", evidence := .missing States.OR.Code.T469.«s469.040» "a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-025-0005/1: the provision cited is not in the official text -/
noncomputable def f_d318a16d3487 : Fault := { id := "d318a16d3487", kind := .danglingRef, site := ⟨States.OR.Admin.T330.«s330-025-0005», "1", some 0⟩, words := "ORS 469.040(i)(d)", evidence := .missing States.OR.Code.T469.«s469.040» "i/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-022-0000/3/g: the provision cited is not in the official text -/
noncomputable def f_d434948d4d61 : Fault := { id := "d434948d4d61", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-022-0000», "3/g", some 22⟩, words := "ORS 469.300(11)(a)", evidence := .missing States.OR.Code.T469.«s469.300» "11/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-022-0030/6: the provision cited is not in the official text -/
noncomputable def f_14b19acc5aac : Fault := { id := "14b19acc5aac", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-022-0030», "6", some 16⟩, words := "ORS 469.300(11)(a)(C)", evidence := .missing States.OR.Code.T469.«s469.300» "11/a/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-001-0250/2: the provision cited is not in the official text -/
noncomputable def f_63cfacd689ca : Fault := { id := "63cfacd689ca", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-001-0250», "2", some 5⟩, words := "ORS 469.300(11)(a)(D)", evidence := .missing States.OR.Code.T469.«s469.300» "11/a/D", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-001-0250/3: the provision cited is not in the official text -/
noncomputable def f_4a0bff754ed9 : Fault := { id := "4a0bff754ed9", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-001-0250», "3", some 16⟩, words := "ORS 469.300(11)(a)(D)", evidence := .missing States.OR.Code.T469.«s469.300» "11/a/D", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-033-0130/38/h/H/n: the provision cited is not in the official text -/
noncomputable def f_80334ac0a2ad : Fault := { id := "80334ac0a2ad", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-033-0130», "38/h/H/n", some 330⟩, words := "ORS 469.300(11)(a)(D)", evidence := .missing States.OR.Code.T469.«s469.300» "11/a/D", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-030-0035/5: the provision cited is not in the official text -/
noncomputable def f_7952e3d4d812 : Fault := { id := "7952e3d4d812", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-030-0035», "5", some 14⟩, words := "ORS 469.333", evidence := .notAmong "333" "/us/or/code/t469/s469." States.OR.Code.T469.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-070-0014/2: the provision cited is not in the official text -/
noncomputable def f_55cfb7a6847a : Fault := { id := "55cfb7a6847a", kind := .danglingRef, site := ⟨States.OR.Admin.T330.«s330-070-0014», "2", some 1⟩, words := "ORS 469B.106(10)", evidence := .missing States.OR.Code.T469B.«s469B.106» "10", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-110-0040/11: the provision cited is not in the official text -/
noncomputable def f_38713f705c7e : Fault := { id := "38713f705c7e", kind := .danglingRef, site := ⟨States.OR.Admin.T330.«s330-110-0040», "11", some 22⟩, words := "ORS 470.050(27)(g)", evidence := .missing States.OR.Code.T470.«s470.050» "27/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-005-0421/9/d: the provision cited is not in the official text -/
noncomputable def f_ee1e69066dbc : Fault := { id := "ee1e69066dbc", kind := .danglingRef, site := ⟨States.OR.Admin.T845.«s845-005-0421», "9/d", some 32⟩, words := "ORS 470.130(1)", evidence := .missing States.OR.Code.T470.«s470.130» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-006-0475: the provision cited is not in the official text -/
noncomputable def f_dfc255b9c7d4 : Fault := { id := "dfc255b9c7d4", kind := .danglingRef, site := ⟨States.OR.Admin.T845.«s845-006-0475», "", none⟩, words := "471.313 (4) (h)", evidence := .missing States.OR.Code.T471.«s471.313» "4/h", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-003-0270/1/a/i: the provision cited is not in the official text -/
noncomputable def f_906a127f8a20 : Fault := { id := "906a127f8a20", kind := .danglingRef, site := ⟨States.OR.Admin.T845.«s845-003-0270», "1/a/i", some 2⟩, words := "ORS 471.313(5)", evidence := .missing States.OR.Code.T471.«s471.313» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-019-0010/3: the provision cited is not in the official text -/
noncomputable def f_eb2facadfb5a : Fault := { id := "eb2facadfb5a", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-019-0010», "3", some 2⟩, words := "ORS 475.900(2)(b)", evidence := .missing States.OR.Code.T475.«s475.900» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t413/s413-208-0015/5/c/ZZ/III: the provision cited is not in the official text -/
noncomputable def f_13162b7f4e22 : Fault := { id := "13162b7f4e22", kind := .danglingRef, site := ⟨States.OR.Admin.T413.«s413-208-0015», "5/c/ZZ/III", some 117⟩, words := "ORS 475C.346", evidence := .notAmong "346" "/us/or/code/t475C/s475C." States.OR.Code.T475C.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/code/t475C/s475C.297: ORS 475C.925 does not exist in chapter 475C. -/
noncomputable def f_24b06d0baa2c : Fault := { id := "24b06d0baa2c", kind := .danglingRef, site := ⟨States.OR.Code.T475C.«s475C.297», "", none⟩, words := "475C.925", evidence := .notAmong "925" "/us/or/code/t475C/s475C." States.OR.Code.T475C.Idx.index 0 1, note := "ORS 475C.925 does not exist in chapter 475C." }
/-- /us/or/admin/t837/s837-039-0045/3/b/A: the provision cited is not in the official text -/
noncomputable def f_91ed7230da95 : Fault := { id := "91ed7230da95", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-039-0045», "3/b/A", some 5⟩, words := "ORS 476.030(5)", evidence := .missing States.OR.Code.T476.«s476.030» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-041-0050: the provision cited is not in the official text -/
noncomputable def f_5f3ab5cd6074 : Fault := { id := "5f3ab5cd6074", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-041-0050», "", none⟩, words := "476.030(C)", evidence := .missing States.OR.Code.T476.«s476.030» "C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-041-0050/8/a: the provision cited is not in the official text -/
noncomputable def f_3b2077b2071e : Fault := { id := "3b2077b2071e", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-041-0050», "8/a", some 26⟩, words := "ORS 476.030(c)", evidence := .missing States.OR.Code.T476.«s476.030» "c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-035-0120/3/b: the provision cited is not in the official text -/
noncomputable def f_60b14e64ab31 : Fault := { id := "60b14e64ab31", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-035-0120», "3/b", some 4⟩, words := "ORS 476.775(b)", evidence := .missing States.OR.Code.T476.«s476.775» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t918/s918-261-0020: the provision cited is not in the official text -/
noncomputable def f_f8961993a476 : Fault := { id := "f8961993a476", kind := .danglingRef, site := ⟨States.OR.Admin.T918.«s918-261-0020», "", none⟩, words := "479.540(l)", evidence := .missing States.OR.Code.T479.«s479.540» "l", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-045-0070/1: the provision cited is not in the official text -/
noncomputable def f_855f28660004 : Fault := { id := "855f28660004", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-045-0070», "1", some 0⟩, words := "ORS 479.990(6)", evidence := .missing States.OR.Code.T479.«s479.990» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-045-0070/2: the provision cited is not in the official text -/
noncomputable def f_a70c5735b193 : Fault := { id := "a70c5735b193", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-045-0070», "2", some 1⟩, words := "ORS 479.990(6)", evidence := .missing States.OR.Code.T479.«s479.990» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-045-0070/3: the provision cited is not in the official text -/
noncomputable def f_e6a714bee3b1 : Fault := { id := "e6a714bee3b1", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-045-0070», "3", some 2⟩, words := "ORS 479.990(6)", evidence := .missing States.OR.Code.T479.«s479.990» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t837/s837-045-0085/2: the provision cited is not in the official text -/
noncomputable def f_a6527ad3a184 : Fault := { id := "a6527ad3a184", kind := .danglingRef, site := ⟨States.OR.Admin.T837.«s837-045-0085», "2", some 1⟩, words := "ORS 479.990(6)", evidence := .missing States.OR.Code.T479.«s479.990» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t813/s813-380-0015/1: the provision cited is not in the official text -/
noncomputable def f_cde34354868f : Fault := { id := "cde34354868f", kind := .danglingRef, site := ⟨States.OR.Admin.T813.«s813-380-0015», "1", some 0⟩, words := "ORS 485.610", evidence := .notAmong "610" "/us/or/code/t485/s485." States.OR.Code.T485.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t635/s635-010-0150: the provision cited is not in the official text -/
noncomputable def f_6fde7a221870 : Fault := { id := "6fde7a221870", kind := .danglingRef, site := ⟨States.OR.Admin.T635.«s635-010-0150», "", none⟩, words := "497.121(h)", evidence := .missing States.OR.Code.T497.«s497.121» "h", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t635/s635-200-0135/3: the provision cited is not in the official text -/
noncomputable def f_cf904259bf5b : Fault := { id := "cf904259bf5b", kind := .danglingRef, site := ⟨States.OR.Admin.T635.«s635-200-0135», "3", some 11⟩, words := "ORS 498.022(h)(A)", evidence := .missing States.OR.Code.T498.«s498.022» "h/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t409/s409-070-0082/1: the provision cited is not in the official text -/
noncomputable def f_8d0a6952a5d0 : Fault := { id := "8d0a6952a5d0", kind := .danglingRef, site := ⟨States.OR.Admin.T409.«s409-070-0082», "1", some 0⟩, words := "ORS 501.501(19)", evidence := .notAmong "501" "/us/or/code/t501/s501." States.OR.Code.T501.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/code/t506/s506.045: ORS 509.025 has no subsection (1). -/
noncomputable def f_8ae01b8ab75e : Fault := { id := "8ae01b8ab75e", kind := .danglingRef, site := ⟨States.OR.Code.T506.«s506.045», "", none⟩, words := "509.025 (1)", evidence := .missing States.OR.Code.T509.«s509.025» "1", note := "ORS 509.025 has no subsection (1)." }
/-- /us/or/admin/t632/s632-030-0010/1: the provision cited is not in the official text -/
noncomputable def f_8fbb16f261d9 : Fault := { id := "8fbb16f261d9", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0010», "1", some 0⟩, words := "ORS 517.750(15)(a)", evidence := .missing States.OR.Code.T517.«s517.750» "15/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-035-0010/1: the provision cited is not in the official text -/
noncomputable def f_6490f498b448 : Fault := { id := "6490f498b448", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-035-0010», "1", some 0⟩, words := "ORS 517.750(15)(a)", evidence := .missing States.OR.Code.T517.«s517.750» "15/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-035-0010/2: the provision cited is not in the official text -/
noncomputable def f_f4c434393922 : Fault := { id := "f4c434393922", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-035-0010», "2", some 1⟩, words := "ORS 517.750(15)(a)", evidence := .missing States.OR.Code.T517.«s517.750» "15/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0016/1/b: the provision cited is not in the official text -/
noncomputable def f_d21ee47d445a : Fault := { id := "d21ee47d445a", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0016», "1/b", some 2⟩, words := "ORS 517.750(15)(b)(B)", evidence := .missing States.OR.Code.T517.«s517.750» "15/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-037-0155/1: the provision cited is not in the official text -/
noncomputable def f_7f20aa530efd : Fault := { id := "7f20aa530efd", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-037-0155», "1", some 0⟩, words := "ORS 517.793", evidence := .notAmong "793" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0005: the provision cited is not in the official text -/
noncomputable def f_0b1c20981778 : Fault := { id := "0b1c20981778", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0005», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0010: the provision cited is not in the official text -/
noncomputable def f_0b0e782ae874 : Fault := { id := "0b0e782ae874", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0010», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0020: the provision cited is not in the official text -/
noncomputable def f_cda32b5bfd94 : Fault := { id := "cda32b5bfd94", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0020», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0030: the provision cited is not in the official text -/
noncomputable def f_be58ad918269 : Fault := { id := "be58ad918269", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0030», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0050: the provision cited is not in the official text -/
noncomputable def f_cb55ef903854 : Fault := { id := "cb55ef903854", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0050», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0060: the provision cited is not in the official text -/
noncomputable def f_d3f9a65aa25c : Fault := { id := "d3f9a65aa25c", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0060», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0070: the provision cited is not in the official text -/
noncomputable def f_1d1a430edcbc : Fault := { id := "1d1a430edcbc", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0070», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0080: the provision cited is not in the official text -/
noncomputable def f_ef471e8286a7 : Fault := { id := "ef471e8286a7", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0080», "", none⟩, words := "517.840(1)(E)", evidence := .missing States.OR.Code.T517.«s517.840» "1/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0005: the provision cited is not in the official text -/
noncomputable def f_02108a068ef8 : Fault := { id := "02108a068ef8", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0005», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0018: the provision cited is not in the official text -/
noncomputable def f_ff7ae10849a0 : Fault := { id := "ff7ae10849a0", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0018», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0019: the provision cited is not in the official text -/
noncomputable def f_69a8962f3a2a : Fault := { id := "69a8962f3a2a", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0019», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0024: the provision cited is not in the official text -/
noncomputable def f_9a02950f0ca2 : Fault := { id := "9a02950f0ca2", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0024», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0025: the provision cited is not in the official text -/
noncomputable def f_390c4e0f572b : Fault := { id := "390c4e0f572b", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0025», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0035: the provision cited is not in the official text -/
noncomputable def f_a4c030ca43db : Fault := { id := "a4c030ca43db", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0035», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0042: the provision cited is not in the official text -/
noncomputable def f_368a08b566f9 : Fault := { id := "368a08b566f9", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0042», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0045: the provision cited is not in the official text -/
noncomputable def f_e68c35ae2484 : Fault := { id := "e68c35ae2484", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0045», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-030-0070: the provision cited is not in the official text -/
noncomputable def f_a969af0013f1 : Fault := { id := "a969af0013f1", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-030-0070», "", none⟩, words := "517.840(1)(d)", evidence := .missing States.OR.Code.T517.«s517.840» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-038-0005: the provision cited is not in the official text -/
noncomputable def f_2e6972ce149b : Fault := { id := "2e6972ce149b", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-038-0005», "", none⟩, words := "ORS 517.840(1)(e)", evidence := .missing States.OR.Code.T517.«s517.840» "1/e", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-020-0032/2: the provision cited is not in the official text -/
noncomputable def f_edbd89aa460e : Fault := { id := "edbd89aa460e", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-020-0032», "2", some 1⟩, words := "ORS 522.0065", evidence := .notAmong "0065" "/us/or/code/t522/s522." States.OR.Code.T522.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t632/s632-020-0032/3: the provision cited is not in the official text -/
noncomputable def f_aa21fd6165cc : Fault := { id := "aa21fd6165cc", kind := .danglingRef, site := ⟨States.OR.Admin.T632.«s632-020-0032», "3", some 2⟩, words := "ORS 522.0065", evidence := .notAmong "0065" "/us/or/code/t522/s522." States.OR.Code.T522.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-067-0150/40: the provision cited is not in the official text -/
noncomputable def f_61738a23cc05 : Fault := { id := "61738a23cc05", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-067-0150», "40", some 47⟩, words := "ORS 526.005(03)", evidence := .missing States.OR.Code.T526.«s526.005» "03", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-065-0005: the provision cited is not in the official text -/
noncomputable def f_11cf15ae27b0 : Fault := { id := "11cf15ae27b0", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-065-0005», "", none⟩, words := "526.610(2)(a)", evidence := .missing States.OR.Code.T526.«s526.610» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-065-0200: the provision cited is not in the official text -/
noncomputable def f_979f2fc1b1f4 : Fault := { id := "979f2fc1b1f4", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-065-0200», "", none⟩, words := "526.610(2)(a)", evidence := .missing States.OR.Code.T526.«s526.610» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-065-0210: the provision cited is not in the official text -/
noncomputable def f_ebf90c961117 : Fault := { id := "ebf90c961117", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-065-0210», "", none⟩, words := "526.610(2)(a)", evidence := .missing States.OR.Code.T526.«s526.610» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-065-0220: the provision cited is not in the official text -/
noncomputable def f_303686da18ec : Fault := { id := "303686da18ec", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-065-0220», "", none⟩, words := "526.610(2)(a)", evidence := .missing States.OR.Code.T526.«s526.610» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-065-0400: the provision cited is not in the official text -/
noncomputable def f_22acb8850de9 : Fault := { id := "22acb8850de9", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-065-0400», "", none⟩, words := "526.610(2)(a)", evidence := .missing States.OR.Code.T526.«s526.610» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-065-0410: the provision cited is not in the official text -/
noncomputable def f_298053f20236 : Fault := { id := "298053f20236", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-065-0410», "", none⟩, words := "526.610(2)(a)", evidence := .missing States.OR.Code.T526.«s526.610» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t628/s628-020-0000/4: the provision cited is not in the official text -/
noncomputable def f_babbc3b47db6 : Fault := { id := "babbc3b47db6", kind := .danglingRef, site := ⟨States.OR.Admin.T628.«s628-020-0000», "4", some 3⟩, words := "ORS 526.610(2)(b)", evidence := .missing States.OR.Code.T526.«s526.610» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t690/s690-077-0043/1: the provision cited is not in the official text -/
noncomputable def f_956c8d7807bc : Fault := { id := "956c8d7807bc", kind := .danglingRef, site := ⟨States.OR.Admin.T690.«s690-077-0043», "1", some 0⟩, words := "ORS 537.077", evidence := .notAmong "077" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t690/s690-025-0040/8: the provision cited is not in the official text -/
noncomputable def f_c95c01b5eb7a : Fault := { id := "c95c01b5eb7a", kind := .danglingRef, site := ⟨States.OR.Admin.T690.«s690-025-0040», "8", some 9⟩, words := "ORS 537.780(2)(a)", evidence := .missing States.OR.Code.T537.«s537.780» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t695/s695-040-0020/4: the provision cited is not in the official text -/
noncomputable def f_ba928178f1a3 : Fault := { id := "ba928178f1a3", kind := .danglingRef, site := ⟨States.OR.Admin.T695.«s695-040-0020», "4", some 3⟩, words := "ORS 541.890(15)", evidence := .missing States.OR.Code.T541.«s541.890» "15", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t690/s690-077-0015/11: the provision cited is not in the official text -/
noncomputable def f_a5ea157b28f6 : Fault := { id := "a5ea157b28f6", kind := .danglingRef, site := ⟨States.OR.Admin.T690.«s690-077-0015», "11", some 12⟩, words := "ORS 547.346(1)", evidence := .notAmong "346" "/us/or/code/t547/s547." States.OR.Code.T547.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-070-0060/4: the provision cited is not in the official text -/
noncomputable def f_8243b4731460 : Fault := { id := "8243b4731460", kind := .danglingRef, site := ⟨States.OR.Admin.T160.«s160-070-0060», "4", some 3⟩, words := "ORS 56.206(b)", evidence := .missing States.OR.Code.T56.«s56.206» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-052-0882/4/a/D: the provision cited is not in the official text -/
noncomputable def f_3b60495bfcf2 : Fault := { id := "3b60495bfcf2", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-052-0882», "4/a/D", some 32⟩, words := "ORS 570.400", evidence := .notAmong "400" "/us/or/code/t570/s570." States.OR.Code.T570.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t670/s670-010-0005: the provision cited is not in the official text -/
noncomputable def f_8ec1cf190157 : Fault := { id := "8ec1cf190157", kind := .danglingRef, site := ⟨States.OR.Admin.T670.«s670-010-0005», "", none⟩, words := "576.325(1)(c)", evidence := .missing States.OR.Code.T576.«s576.325» "1/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t669/s669-010-0020: the provision cited is not in the official text -/
noncomputable def f_1a1b6e52e36d : Fault := { id := "1a1b6e52e36d", kind := .danglingRef, site := ⟨States.OR.Admin.T669.«s669-010-0020», "", none⟩, words := "576.325(2)(a)(b)", evidence := .missing States.OR.Code.T576.«s576.325» "2/a/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t678/s678-001-0000: the provision cited is not in the official text -/
noncomputable def f_0b8ae2fe1c7e : Fault := { id := "0b8ae2fe1c7e", kind := .danglingRef, site := ⟨States.OR.Admin.T678.«s678-001-0000», "", none⟩, words := "578.090(2)(n)", evidence := .missing States.OR.Code.T578.«s578.090» "2/n", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-011-1245: the provision cited is not in the official text -/
noncomputable def f_06d074afc73f : Fault := { id := "06d074afc73f", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-011-1245», "", none⟩, words := "596.020(1)(a)(b)", evidence := .missing States.OR.Code.T596.«s596.020» "1/a/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-015-0500: the provision cited is not in the official text -/
noncomputable def f_efa4851a62ca : Fault := { id := "efa4851a62ca", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-015-0500», "", none⟩, words := "ORS 609.335(3)", evidence := .missing States.OR.Code.T609.«s609.335» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-022-0400/3: the provision cited is not in the official text -/
noncomputable def f_c2023515a4e3 : Fault := { id := "c2023515a4e3", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-022-0400», "3", some 2⟩, words := "ORS 616.683(3)(d)", evidence := .missing States.OR.Code.T616.«s616.683» "3/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-022-0535/2/a/B: the provision cited is not in the official text -/
noncomputable def f_fd1a873f706e : Fault := { id := "fd1a873f706e", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-022-0535», "2/a/B", some 4⟩, words := "ORS 616.683(3)(d)", evidence := .missing States.OR.Code.T616.«s616.683» "3/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-321-0550/3/b: the provision cited is not in the official text -/
noncomputable def f_0cb657a58a20 : Fault := { id := "0cb657a58a20", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-321-0550», "3/b", some 53⟩, words := "ORS 618.020", evidence := .notAmong "020" "/us/or/code/t618/s618." States.OR.Code.T618.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-024-0920/28: the provision cited is not in the official text -/
noncomputable def f_c0b33a914b53 : Fault := { id := "c0b33a914b53", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-024-0920», "28", some 45⟩, words := "ORS 622.161", evidence := .notAmong "161" "/us/or/code/t622/s622." States.OR.Code.T622.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-100-0920/8: the provision cited is not in the official text -/
noncomputable def f_bba69b557d2e : Fault := { id := "bba69b557d2e", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-100-0920», "8", some 16⟩, words := "ORS 622.180(1)(c)", evidence := .missing States.OR.Code.T622.«s622.180» "1/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-024-0920/34: the provision cited is not in the official text -/
noncomputable def f_c9625cd6d091 : Fault := { id := "c9625cd6d091", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-024-0920», "34", some 63⟩, words := "ORS 622.207(2)", evidence := .notAmong "207" "/us/or/code/t622/s622." States.OR.Code.T622.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-024-0920/35: the provision cited is not in the official text -/
noncomputable def f_a37c21538986 : Fault := { id := "a37c21538986", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-024-0920», "35", some 67⟩, words := "ORS 622.207(3)", evidence := .notAmong "207" "/us/or/code/t622/s622." States.OR.Code.T622.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-082-0255/75: the provision cited is not in the official text -/
noncomputable def f_5aaee7e8a057 : Fault := { id := "5aaee7e8a057", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-082-0255», "75", some 87⟩, words := "ORS 624.010(9)(10)", evidence := .missing States.OR.Code.T624.«s624.010» "9/10", note := "the provision cited is not in the official text" }
/-- /us/or/code/t628/s628.260: ORS 628.990 has no subsection (2). -/
noncomputable def f_ed8b2aaf52a1 : Fault := { id := "ed8b2aaf52a1", kind := .danglingRef, site := ⟨States.OR.Code.T628.«s628.260», "", none⟩, words := "628.990 (2)", evidence := .missing States.OR.Code.T628.«s628.990» "2", note := "ORS 628.990 has no subsection (2)." }
/-- /us/or/admin/t603/s603-058-0130/4/h/D: the provision cited is not in the official text -/
noncomputable def f_db931b3e66ca : Fault := { id := "db931b3e66ca", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-058-0130», "4/h/D", some 249⟩, words := "ORS 633.026(b)", evidence := .missing States.OR.Code.T633.«s633.026» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-057-0378: the provision cited is not in the official text -/
noncomputable def f_3f9a85d1a86b : Fault := { id := "3f9a85d1a86b", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-057-0378», "", none⟩, words := "634.026(1e)", evidence := .missing States.OR.Code.T634.«s634.026» "1e", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-020-0010/5/a: the provision cited is not in the official text -/
noncomputable def f_f533e3b38994 : Fault := { id := "f533e3b38994", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-020-0010», "5/a", some 5⟩, words := "ORS 646.605(1975)", evidence := .missing States.OR.Code.T646.«s646.605» "1975", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0160/4/a: the provision cited is not in the official text -/
noncomputable def f_a6063935ba37 : Fault := { id := "a6063935ba37", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0160», "4/a", some 4⟩, words := "ORS 652.0250(2)(b)", evidence := .notAmong "0250" "/us/or/code/t652/s652." States.OR.Code.T652.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0700: the provision cited is not in the official text -/
noncomputable def f_ae0ec250c4a6 : Fault := { id := "ae0ec250c4a6", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0700», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0710: the provision cited is not in the official text -/
noncomputable def f_25ba26309729 : Fault := { id := "25ba26309729", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0710», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0720: the provision cited is not in the official text -/
noncomputable def f_cd4ea828be2b : Fault := { id := "cd4ea828be2b", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0720», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0730: the provision cited is not in the official text -/
noncomputable def f_c751c9cc7132 : Fault := { id := "c751c9cc7132", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0730», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0740: the provision cited is not in the official text -/
noncomputable def f_a3a6ae5d4b00 : Fault := { id := "a3a6ae5d4b00", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0740», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0760: the provision cited is not in the official text -/
noncomputable def f_edc5f22411bf : Fault := { id := "edc5f22411bf", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0760», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0770: the provision cited is not in the official text -/
noncomputable def f_0f0e97128780 : Fault := { id := "0f0e97128780", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0770», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0780: the provision cited is not in the official text -/
noncomputable def f_db4202c05329 : Fault := { id := "db4202c05329", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0780», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0790: the provision cited is not in the official text -/
noncomputable def f_7be4ce1d5392 : Fault := { id := "7be4ce1d5392", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0790», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-001-0800: the provision cited is not in the official text -/
noncomputable def f_c73aeb6bca98 : Fault := { id := "c73aeb6bca98", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-001-0800», "", none⟩, words := "652.710(11)", evidence := .missing States.OR.Code.T652.«s652.710» "11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-020-1010/1/j: the provision cited is not in the official text -/
noncomputable def f_3f54caa44f53 : Fault := { id := "3f54caa44f53", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-020-1010», "1/j", some 13⟩, words := "ORS 653.261(5)(b)", evidence := .missing States.OR.Code.T653.«s653.261» "5/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-020-1010/2: the provision cited is not in the official text -/
noncomputable def f_a2963e7ae9b8 : Fault := { id := "a2963e7ae9b8", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-020-1010», "2", some 27⟩, words := "ORS 653.261(5)(c)", evidence := .missing States.OR.Code.T653.«s653.261» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-012-0035: the provision cited is not in the official text -/
noncomputable def f_0013c5643ccb : Fault := { id := "0013c5643ccb", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-012-0035», "", none⟩, words := "656.005(30)", evidence := .missing States.OR.Code.T656.«s656.005» "30", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_3d4ceec057dc, f_d318a16d3487, f_d434948d4d61, f_14b19acc5aac, f_63cfacd689ca, f_4a0bff754ed9, f_80334ac0a2ad, f_7952e3d4d812, f_55cfb7a6847a, f_38713f705c7e].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_ee1e69066dbc, f_dfc255b9c7d4, f_906a127f8a20, f_eb2facadfb5a, f_13162b7f4e22, f_24b06d0baa2c, f_91ed7230da95, f_5f3ab5cd6074, f_3b2077b2071e, f_60b14e64ab31].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_f8961993a476, f_855f28660004, f_a70c5735b193, f_e6a714bee3b1, f_a6527ad3a184, f_cde34354868f, f_6fde7a221870, f_cf904259bf5b, f_8d0a6952a5d0, f_8ae01b8ab75e].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_8fbb16f261d9, f_6490f498b448, f_f4c434393922, f_d21ee47d445a, f_7f20aa530efd, f_0b1c20981778, f_0b0e782ae874, f_cda32b5bfd94, f_be58ad918269, f_cb55ef903854].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_d3f9a65aa25c, f_1d1a430edcbc, f_ef471e8286a7, f_02108a068ef8, f_ff7ae10849a0, f_69a8962f3a2a, f_9a02950f0ca2, f_390c4e0f572b, f_a4c030ca43db, f_368a08b566f9].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_e68c35ae2484, f_a969af0013f1, f_2e6972ce149b, f_edbd89aa460e, f_aa21fd6165cc, f_61738a23cc05, f_11cf15ae27b0, f_979f2fc1b1f4, f_ebf90c961117, f_303686da18ec].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_22acb8850de9, f_298053f20236, f_babbc3b47db6, f_956c8d7807bc, f_c95c01b5eb7a, f_ba928178f1a3, f_a5ea157b28f6, f_8243b4731460, f_3b60495bfcf2, f_8ec1cf190157].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_1a1b6e52e36d, f_0b8ae2fe1c7e, f_06d074afc73f, f_efa4851a62ca, f_c2023515a4e3, f_fd1a873f706e, f_0cb657a58a20, f_c0b33a914b53, f_bba69b557d2e, f_c9625cd6d091].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_a37c21538986, f_5aaee7e8a057, f_ed8b2aaf52a1, f_db931b3e66ca, f_3f9a85d1a86b, f_f533e3b38994, f_a6063935ba37, f_ae0ec250c4a6, f_25ba26309729, f_cd4ea828be2b].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_c751c9cc7132, f_a3a6ae5d4b00, f_edc5f22411bf, f_0f0e97128780, f_db4202c05329, f_7be4ce1d5392, f_c73aeb6bca98, f_3f54caa44f53, f_a2963e7ae9b8, f_0013c5643ccb].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_3d4ceec057dc, f_d318a16d3487, f_d434948d4d61, f_14b19acc5aac, f_63cfacd689ca, f_4a0bff754ed9, f_80334ac0a2ad, f_7952e3d4d812, f_55cfb7a6847a, f_38713f705c7e, f_ee1e69066dbc, f_dfc255b9c7d4, f_906a127f8a20, f_eb2facadfb5a, f_13162b7f4e22, f_24b06d0baa2c, f_91ed7230da95, f_5f3ab5cd6074, f_3b2077b2071e, f_60b14e64ab31, f_f8961993a476, f_855f28660004, f_a70c5735b193, f_e6a714bee3b1, f_a6527ad3a184, f_cde34354868f, f_6fde7a221870, f_cf904259bf5b, f_8d0a6952a5d0, f_8ae01b8ab75e, f_8fbb16f261d9, f_6490f498b448, f_f4c434393922, f_d21ee47d445a, f_7f20aa530efd, f_0b1c20981778, f_0b0e782ae874, f_cda32b5bfd94, f_be58ad918269, f_cb55ef903854, f_d3f9a65aa25c, f_1d1a430edcbc, f_ef471e8286a7, f_02108a068ef8, f_ff7ae10849a0, f_69a8962f3a2a, f_9a02950f0ca2, f_390c4e0f572b, f_a4c030ca43db, f_368a08b566f9, f_e68c35ae2484, f_a969af0013f1, f_2e6972ce149b, f_edbd89aa460e, f_aa21fd6165cc, f_61738a23cc05, f_11cf15ae27b0, f_979f2fc1b1f4, f_ebf90c961117, f_303686da18ec, f_22acb8850de9, f_298053f20236, f_babbc3b47db6, f_956c8d7807bc, f_c95c01b5eb7a, f_ba928178f1a3, f_a5ea157b28f6, f_8243b4731460, f_3b60495bfcf2, f_8ec1cf190157, f_1a1b6e52e36d, f_0b8ae2fe1c7e, f_06d074afc73f, f_efa4851a62ca, f_c2023515a4e3, f_fd1a873f706e, f_0cb657a58a20, f_c0b33a914b53, f_bba69b557d2e, f_c9625cd6d091, f_a37c21538986, f_5aaee7e8a057, f_ed8b2aaf52a1, f_db931b3e66ca, f_3f9a85d1a86b, f_f533e3b38994, f_a6063935ba37, f_ae0ec250c4a6, f_25ba26309729, f_cd4ea828be2b, f_c751c9cc7132, f_a3a6ae5d4b00, f_edc5f22411bf, f_0f0e97128780, f_db4202c05329, f_7be4ce1d5392, f_c73aeb6bca98, f_3f54caa44f53, f_a2963e7ae9b8, f_0013c5643ccb]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_3d4ceec057dc, f_d318a16d3487, f_d434948d4d61, f_14b19acc5aac, f_63cfacd689ca, f_4a0bff754ed9, f_80334ac0a2ad, f_7952e3d4d812, f_55cfb7a6847a, f_38713f705c7e, f_ee1e69066dbc, f_dfc255b9c7d4, f_906a127f8a20, f_eb2facadfb5a, f_13162b7f4e22, f_24b06d0baa2c, f_91ed7230da95, f_5f3ab5cd6074, f_3b2077b2071e, f_60b14e64ab31, f_f8961993a476, f_855f28660004, f_a70c5735b193, f_e6a714bee3b1, f_a6527ad3a184, f_cde34354868f, f_6fde7a221870, f_cf904259bf5b, f_8d0a6952a5d0, f_8ae01b8ab75e, f_8fbb16f261d9, f_6490f498b448, f_f4c434393922, f_d21ee47d445a, f_7f20aa530efd, f_0b1c20981778, f_0b0e782ae874, f_cda32b5bfd94, f_be58ad918269, f_cb55ef903854, f_d3f9a65aa25c, f_1d1a430edcbc, f_ef471e8286a7, f_02108a068ef8, f_ff7ae10849a0, f_69a8962f3a2a, f_9a02950f0ca2, f_390c4e0f572b, f_a4c030ca43db, f_368a08b566f9, f_e68c35ae2484, f_a969af0013f1, f_2e6972ce149b, f_edbd89aa460e, f_aa21fd6165cc, f_61738a23cc05, f_11cf15ae27b0, f_979f2fc1b1f4, f_ebf90c961117, f_303686da18ec, f_22acb8850de9, f_298053f20236, f_babbc3b47db6, f_956c8d7807bc, f_c95c01b5eb7a, f_ba928178f1a3, f_a5ea157b28f6, f_8243b4731460, f_3b60495bfcf2, f_8ec1cf190157, f_1a1b6e52e36d, f_0b8ae2fe1c7e, f_06d074afc73f, f_efa4851a62ca, f_c2023515a4e3, f_fd1a873f706e, f_0cb657a58a20, f_c0b33a914b53, f_bba69b557d2e, f_c9625cd6d091, f_a37c21538986, f_5aaee7e8a057, f_ed8b2aaf52a1, f_db931b3e66ca, f_3f9a85d1a86b, f_f533e3b38994, f_a6063935ba37, f_ae0ec250c4a6, f_25ba26309729, f_cd4ea828be2b, f_c751c9cc7132, f_a3a6ae5d4b00, f_edc5f22411bf, f_0f0e97128780, f_db4202c05329, f_7be4ce1d5392, f_c73aeb6bca98, f_3f54caa44f53, f_a2963e7ae9b8, f_0013c5643ccb].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DanglingRef.F7
