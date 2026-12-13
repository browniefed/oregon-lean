import UsLaw.Kernel.Fault
import States.OR.Admin.T101.S0
import States.OR.Admin.T115.S0
import States.OR.Admin.T123.S2
import States.OR.Admin.T125.S0
import States.OR.Admin.T137.S1
import States.OR.Admin.T141.S0
import States.OR.Admin.T141.S1
import States.OR.Admin.T199.S0
import States.OR.Admin.T330.S0
import States.OR.Admin.T340.S0
import States.OR.Admin.T414.S0
import States.OR.Admin.T459.S0
import States.OR.Admin.T628.S0
import States.OR.Admin.T629.S0
import States.OR.Admin.T660.S0
import States.OR.Admin.T660.S1
import States.OR.Admin.T731.S0
import States.OR.Admin.T808.S0
import States.OR.Code.T196.S0
import States.OR.Code.T197.Index
import States.OR.Code.T197.S0
import States.OR.Code.T197A.S0
import States.OR.Code.T198.Index
import States.OR.Code.T210.Index
import States.OR.Code.T215.Index
import States.OR.Code.T238.S0
import States.OR.Code.T238A.S0
import States.OR.Code.T242.Index
import States.OR.Code.T243.S0
import States.OR.Code.T244.S0
import States.OR.Code.T25.S0
import States.OR.Code.T253.Index
import States.OR.Code.T253.S0
import States.OR.Code.T262.S0
import States.OR.Code.T270.S0
import States.OR.Code.T271.Index
import States.OR.Code.T273.Index
import States.OR.Code.T274.Index
import States.OR.Code.T276.S0
import States.OR.Code.T279.S0
import States.OR.Code.T279A.Index
import States.OR.Code.T279A.S0

namespace States.OR.Faults.DanglingRef.F1
open UsLaw

/-- /us/or/admin/t141/s141-083-0820/12: the provision cited is not in the official text -/
noncomputable def f_32613a5ff505 : Fault := { id := "32613a5ff505", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-083-0820», "12", some 11⟩, words := "ORS 196.405(7)", evidence := .missing States.OR.Code.T196.«s196.405» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-082-0255/77: the provision cited is not in the official text -/
noncomputable def f_9db97f9cb9f0 : Fault := { id := "9db97f9cb9f0", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-082-0255», "77", some 89⟩, words := "ORS 196.815(2)(e)(D)", evidence := .missing States.OR.Code.T196.«s196.815» "2/e/D", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-041-0030/1: the provision cited is not in the official text -/
noncomputable def f_9643f167df8d : Fault := { id := "9643f167df8d", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-041-0030», "1", some 0⟩, words := "ORS 197.015(11)(b)(B)", evidence := .missing States.OR.Code.T197.«s197.015» "11/b/B", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-095-0005/2: the provision cited is not in the official text -/
noncomputable def f_f6895cc489d3 : Fault := { id := "f6895cc489d3", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-095-0005», "2", some 1⟩, words := "ORS 197.180(3)(a)", evidence := .missing States.OR.Code.T197.«s197.180» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-095-0010/13: the provision cited is not in the official text -/
noncomputable def f_ac27e07deb7d : Fault := { id := "ac27e07deb7d", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-095-0010», "13", some 24⟩, words := "ORS 197.180(3)(a)", evidence := .missing States.OR.Code.T197.«s197.180» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t141/s141-095-0010/3: the provision cited is not in the official text -/
noncomputable def f_8d3bf21be236 : Fault := { id := "8d3bf21be236", kind := .danglingRef, site := ⟨States.OR.Admin.T141.«s141-095-0010», "3", some 2⟩, words := "ORS 197.180(3)(a)", evidence := .missing States.OR.Code.T197.«s197.180» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-018-0020/14: the provision cited is not in the official text -/
noncomputable def f_c20ed965f73e : Fault := { id := "c20ed965f73e", kind := .danglingRef, site := ⟨States.OR.Admin.T340.«s340-018-0020», "14", some 13⟩, words := "ORS 197.222", evidence := .notAmong "222" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-023-0250/7/b: the provision cited is not in the official text -/
noncomputable def f_625e87f19a2c : Fault := { id := "625e87f19a2c", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-023-0250», "7/b", some 14⟩, words := "ORS 197.633(3)(g)", evidence := .missing States.OR.Code.T197.«s197.633» "3/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-023-0250/8: the provision cited is not in the official text -/
noncomputable def f_6079676dfbce : Fault := { id := "6079676dfbce", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-023-0250», "8", some 15⟩, words := "ORS 197.633(3)(g)", evidence := .missing States.OR.Code.T197.«s197.633» "3/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-043-0100/4/e: the provision cited is not in the official text -/
noncomputable def f_b7f10d550d21 : Fault := { id := "b7f10d550d21", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-043-0100», "4/e", some 17⟩, words := "ORS 197.646(4)", evidence := .missing States.OR.Code.T197.«s197.646» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-046-0115: the provision cited is not in the official text -/
noncomputable def f_f10d371d28f5 : Fault := { id := "f10d371d28f5", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-046-0115», "", none⟩, words := "ORS 197A.400(6)", evidence := .missing States.OR.Code.T197A.«s197A.400» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-046-0215: the provision cited is not in the official text -/
noncomputable def f_cf2817593378 : Fault := { id := "cf2817593378", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-046-0215», "", none⟩, words := "ORS 197A.400(6)", evidence := .missing States.OR.Code.T197A.«s197A.400» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-668-3500/2/b: the provision cited is not in the official text -/
noncomputable def f_7636c596fa3c : Fault := { id := "7636c596fa3c", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-668-3500», "2/b", some 3⟩, words := "198.080", evidence := .notAmong "080" "/us/or/code/t198/s198." States.OR.Code.T198.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-041-0560: the provision cited is not in the official text -/
noncomputable def f_5d39d3e671fb : Fault := { id := "5d39d3e671fb", kind := .danglingRef, site := ⟨States.OR.Admin.T629.«s629-041-0560», "", none⟩, words := "ORS 210.080", evidence := .notAmong "080" "/us/or/code/t210/s210." States.OR.Code.T210.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t808/s808-002-0145: the provision cited is not in the official text -/
noncomputable def f_e6c08e9c7b47 : Fault := { id := "e6c08e9c7b47", kind := .danglingRef, site := ⟨States.OR.Admin.T808.«s808-002-0145», "", none⟩, words := "ORS 215.2023", evidence := .notAmong "2023" "/us/or/code/t215/s215." States.OR.Code.T215.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-006-0029/5/e: the provision cited is not in the official text -/
noncomputable def f_177654924279 : Fault := { id := "177654924279", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-006-0029», "5/e", some 16⟩, words := "215.383", evidence := .notAmong "383" "/us/or/code/t215/s215." States.OR.Code.T215.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-011-0200: the provision cited is not in the official text -/
noncomputable def f_fd1bc4a46ed5 : Fault := { id := "fd1bc4a46ed5", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-011-0200», "", none⟩, words := "ORS 238.015(9)(b)", evidence := .missing States.OR.Code.T238.«s238.015» "9/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-005-0001/16: the provision cited is not in the official text -/
noncomputable def f_20411265c40d : Fault := { id := "20411265c40d", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-005-0001», "16", some 31⟩, words := "ORS 238.225(1)", evidence := .missing States.OR.Code.T238.«s238.225» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-009-0070/11: the provision cited is not in the official text -/
noncomputable def f_7c7108096176 : Fault := { id := "7c7108096176", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-009-0070», "11", some 47⟩, words := "ORS 238.225(8)", evidence := .missing States.OR.Code.T238.«s238.225» "8", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-005-0001/2/a: the provision cited is not in the official text -/
noncomputable def f_c95670a5c62f : Fault := { id := "c95670a5c62f", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-005-0001», "2/a", some 2⟩, words := "238.515(b)", evidence := .missing States.OR.Code.T238.«s238.515» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-005-0001/3: the provision cited is not in the official text -/
noncomputable def f_a5444d00c594 : Fault := { id := "a5444d00c594", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-005-0001», "3", some 4⟩, words := "238.515(b)", evidence := .missing States.OR.Code.T238.«s238.515» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-005-0506: the provision cited is not in the official text -/
noncomputable def f_f4ae8f01d849 : Fault := { id := "f4ae8f01d849", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-005-0506», "", none⟩, words := "238.630(3)(h)", evidence := .missing States.OR.Code.T238.«s238.630» "3/h", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-070-0001/19: the provision cited is not in the official text -/
noncomputable def f_b7bced52f542 : Fault := { id := "b7bced52f542", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-070-0001», "19", some 29⟩, words := "ORS 238A.140(7)", evidence := .missing States.OR.Code.T238A.«s238A.140» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t101/s101-005-0020: the provision cited is not in the official text -/
noncomputable def f_32726aa8c262 : Fault := { id := "32726aa8c262", kind := .danglingRef, site := ⟨States.OR.Admin.T101.«s101-005-0020», "", none⟩, words := "ORS 242.135", evidence := .notAmong "135" "/us/or/code/t242/s242." States.OR.Code.T242.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t115/s115-040-0015/3: the provision cited is not in the official text -/
noncomputable def f_5bb459c2fbe0 : Fault := { id := "5bb459c2fbe0", kind := .danglingRef, site := ⟨States.OR.Admin.T115.«s115-040-0015», "3", some 2⟩, words := "243.712(2)(e)", evidence := .missing States.OR.Code.T243.«s243.712» "2/e", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t199/s199-008-0035: the provision cited is not in the official text -/
noncomputable def f_67485a4ea3e0 : Fault := { id := "67485a4ea3e0", kind := .danglingRef, site := ⟨States.OR.Admin.T199.«s199-008-0035», "", none⟩, words := "244.290(5)(d)", evidence := .missing States.OR.Code.T244.«s244.290» "5/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-050-0715/8/d: the provision cited is not in the official text -/
noncomputable def f_967ddb3c104c : Fault := { id := "967ddb3c104c", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-050-0715», "8/d", some 17⟩, words := "ORS 25.527(12)", evidence := .missing States.OR.Code.T25.«s25.527» "12", note := "the provision cited is not in the official text" }
/-- /us/or/code/t253/s253.065/3: Typo for ORS 253.510, which defines military or overseas elector. -/
noncomputable def f_0743df1e57da : Fault := { id := "0743df1e57da", kind := .danglingRef, site := ⟨States.OR.Code.T253.«s253.065», "3", some 7⟩, words := "ORS 253.501", evidence := .notAmong "501" "/us/or/code/t253/s253." States.OR.Code.T253.Idx.index 0 1, note := "Typo for ORS 253.510, which defines military or overseas elector." }
/-- /us/or/admin/t330/s330-040-0015/2: the provision cited is not in the official text -/
noncomputable def f_f6b7dba684d8 : Fault := { id := "f6b7dba684d8", kind := .danglingRef, site := ⟨States.OR.Admin.T330.«s330-040-0015», "2", some 1⟩, words := "ORS 262.005(1)(1975)", evidence := .missing States.OR.Code.T262.«s262.005» "1/1975", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-045-0216: the provision cited is not in the official text -/
noncomputable def f_c2c1bad691db : Fault := { id := "c2c1bad691db", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-045-0216», "", none⟩, words := "270.100(8)", evidence := .missing States.OR.Code.T270.«s270.100» "8", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t731/s731-146-0060/2: the provision cited is not in the official text -/
noncomputable def f_b5e0ad44fd6a : Fault := { id := "b5e0ad44fd6a", kind := .danglingRef, site := ⟨States.OR.Admin.T731.«s731-146-0060», "2", some 12⟩, words := "ORS 271.047", evidence := .notAmong "047" "/us/or/code/t271/s271." States.OR.Code.T271.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-070-0000/2: the provision cited is not in the official text -/
noncomputable def f_e49f8dbb86f1 : Fault := { id := "e49f8dbb86f1", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-070-0000», "2", some 1⟩, words := "ORS 273.004(2)", evidence := .notAmong "004" "/us/or/code/t273/s273." States.OR.Code.T273.Idx.index 0 0, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t628/s628-010-0005/6: the provision cited is not in the official text -/
noncomputable def f_8251f1ddcd0b : Fault := { id := "8251f1ddcd0b", kind := .danglingRef, site := ⟨States.OR.Admin.T628.«s628-010-0005», "6", some 7⟩, words := "ORS 274.109", evidence := .notAmong "109" "/us/or/code/t274/s274." States.OR.Code.T274.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-049-0610/15: the provision cited is not in the official text -/
noncomputable def f_e4c3f2eba952 : Fault := { id := "e4c3f2eba952", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-049-0610», "15", some 16⟩, words := "ORS 276.915(3)(g)", evidence := .missing States.OR.Code.T276.«s276.915» "3/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-049-0680/7/a: the provision cited is not in the official text -/
noncomputable def f_3e620f3b462b : Fault := { id := "3e620f3b462b", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-049-0680», "7/a", some 69⟩, words := "ORS 276.915(3)(g)", evidence := .missing States.OR.Code.T276.«s276.915» "3/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/1: the provision cited is not in the official text -/
noncomputable def f_88687bb1b8f5 : Fault := { id := "88687bb1b8f5", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "1", some 0⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/11: the provision cited is not in the official text -/
noncomputable def f_76c430634345 : Fault := { id := "76c430634345", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "11", some 35⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/4/a: the provision cited is not in the official text -/
noncomputable def f_f290253be8e4 : Fault := { id := "f290253be8e4", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "4/a", some 16⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/4/c/A: the provision cited is not in the official text -/
noncomputable def f_88b34eee6bd4 : Fault := { id := "88b34eee6bd4", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "4/c/A", some 19⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/4/e: the provision cited is not in the official text -/
noncomputable def f_546df5a51c5f : Fault := { id := "546df5a51c5f", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "4/e", some 22⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/6: the provision cited is not in the official text -/
noncomputable def f_1ffaeb4b4f20 : Fault := { id := "1ffaeb4b4f20", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "6", some 24⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/8: the provision cited is not in the official text -/
noncomputable def f_2c92b30a3f4e : Fault := { id := "2c92b30a3f4e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "8", some 26⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/8/c: the provision cited is not in the official text -/
noncomputable def f_6bc0ffcedd93 : Fault := { id := "6bc0ffcedd93", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "8/c", some 29⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0035/9: the provision cited is not in the official text -/
noncomputable def f_e32dec78a959 : Fault := { id := "e32dec78a959", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0035», "9", some 33⟩, words := "ORS 279.835(5)(c)", evidence := .missing States.OR.Code.T279.«s279.835» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0800: the provision cited is not in the official text -/
noncomputable def f_6b6401a4204e : Fault := { id := "6b6401a4204e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0800», "", none⟩, words := "279A.010(x)", evidence := .missing States.OR.Code.T279A.«s279A.010» "x", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t414/s414-070-0370: the provision cited is not in the official text -/
noncomputable def f_17a87796b979 : Fault := { id := "17a87796b979", kind := .danglingRef, site := ⟨States.OR.Admin.T414.«s414-070-0370», "", none⟩, words := "279A.010(x)", evidence := .missing States.OR.Code.T279A.«s279A.010» "x", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0045/1: the provision cited is not in the official text -/
noncomputable def f_54a3a016b7a7 : Fault := { id := "54a3a016b7a7", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-055-0045», "1", some 0⟩, words := "ORS 279A.040", evidence := .notAmong "040" "/us/or/code/t279A/s279A." States.OR.Code.T279A.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0140: the provision cited is not in the official text -/
noncomputable def f_a02a992c33cb : Fault := { id := "a02a992c33cb", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0140», "", none⟩, words := "279A.050(1)(2)", evidence := .missing States.OR.Code.T279A.«s279A.050» "1/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0800: the provision cited is not in the official text -/
noncomputable def f_67957aee2d9b : Fault := { id := "67957aee2d9b", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0800», "", none⟩, words := "279A.050(1)(2)", evidence := .missing States.OR.Code.T279A.«s279A.050» "1/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t414/s414-070-0005: the provision cited is not in the official text -/
noncomputable def f_93e7ca16ba30 : Fault := { id := "93e7ca16ba30", kind := .danglingRef, site := ⟨States.OR.Admin.T414.«s414-070-0005», "", none⟩, words := "279A.050(1)(2)", evidence := .missing States.OR.Code.T279A.«s279A.050» "1/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-050-0100: the provision cited is not in the official text -/
noncomputable def f_4b4b9c713857 : Fault := { id := "4b4b9c713857", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-050-0100», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-050-0300: the provision cited is not in the official text -/
noncomputable def f_6703f09de15d : Fault := { id := "6703f09de15d", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-050-0300», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-050-0310: the provision cited is not in the official text -/
noncomputable def f_fe48db9c8161 : Fault := { id := "fe48db9c8161", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-050-0310», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-050-0400: the provision cited is not in the official text -/
noncomputable def f_685eed233bd0 : Fault := { id := "685eed233bd0", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-050-0400», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0100: the provision cited is not in the official text -/
noncomputable def f_c54362f08d8d : Fault := { id := "c54362f08d8d", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0100», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0110: the provision cited is not in the official text -/
noncomputable def f_cf7220e51c28 : Fault := { id := "cf7220e51c28", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0110», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0120: the provision cited is not in the official text -/
noncomputable def f_ae8d960fbacf : Fault := { id := "ae8d960fbacf", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0120», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0130: the provision cited is not in the official text -/
noncomputable def f_e320549abf7b : Fault := { id := "e320549abf7b", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0130», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0135: the provision cited is not in the official text -/
noncomputable def f_cf445f461c19 : Fault := { id := "cf445f461c19", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0135», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0140: the provision cited is not in the official text -/
noncomputable def f_bf026a309df0 : Fault := { id := "bf026a309df0", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0140», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0150: the provision cited is not in the official text -/
noncomputable def f_d81d35c60e6e : Fault := { id := "d81d35c60e6e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0150», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0165: the provision cited is not in the official text -/
noncomputable def f_92634a910e62 : Fault := { id := "92634a910e62", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0165», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0170: the provision cited is not in the official text -/
noncomputable def f_3d72817aae39 : Fault := { id := "3d72817aae39", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0170», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0200: the provision cited is not in the official text -/
noncomputable def f_a0e2b5e6195c : Fault := { id := "a0e2b5e6195c", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0200», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0210: the provision cited is not in the official text -/
noncomputable def f_a76fc3b375c8 : Fault := { id := "a76fc3b375c8", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0210», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0220: the provision cited is not in the official text -/
noncomputable def f_3a71fe60402e : Fault := { id := "3a71fe60402e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0220», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0300: the provision cited is not in the official text -/
noncomputable def f_0fb9a9ddfdda : Fault := { id := "0fb9a9ddfdda", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0300», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0310: the provision cited is not in the official text -/
noncomputable def f_ebaeb5b3e905 : Fault := { id := "ebaeb5b3e905", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0310», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0314: the provision cited is not in the official text -/
noncomputable def f_fab0831a929e : Fault := { id := "fab0831a929e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0314», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0316: the provision cited is not in the official text -/
noncomputable def f_1828af3fe95e : Fault := { id := "1828af3fe95e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0316», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0318: the provision cited is not in the official text -/
noncomputable def f_457453480107 : Fault := { id := "457453480107", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0318», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0319: the provision cited is not in the official text -/
noncomputable def f_957ed6a69293 : Fault := { id := "957ed6a69293", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0319», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0320: the provision cited is not in the official text -/
noncomputable def f_c206f7ab013e : Fault := { id := "c206f7ab013e", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0320», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0321: the provision cited is not in the official text -/
noncomputable def f_2425c1ebbbd7 : Fault := { id := "2425c1ebbbd7", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0321», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0322: the provision cited is not in the official text -/
noncomputable def f_43d41cb505ba : Fault := { id := "43d41cb505ba", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0322», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0323: the provision cited is not in the official text -/
noncomputable def f_62586a4b05fc : Fault := { id := "62586a4b05fc", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0323», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0324: the provision cited is not in the official text -/
noncomputable def f_78acfa0e857c : Fault := { id := "78acfa0e857c", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0324», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0330: the provision cited is not in the official text -/
noncomputable def f_e3cb67229160 : Fault := { id := "e3cb67229160", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0330», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0333: the provision cited is not in the official text -/
noncomputable def f_f26a40569f7a : Fault := { id := "f26a40569f7a", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0333», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0335: the provision cited is not in the official text -/
noncomputable def f_c52c9bf4e804 : Fault := { id := "c52c9bf4e804", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0335», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0345: the provision cited is not in the official text -/
noncomputable def f_dae76882b7bd : Fault := { id := "dae76882b7bd", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0345», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0350: the provision cited is not in the official text -/
noncomputable def f_ef55cf4a8d5c : Fault := { id := "ef55cf4a8d5c", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0350», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0351: the provision cited is not in the official text -/
noncomputable def f_7c708446af9c : Fault := { id := "7c708446af9c", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0351», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0353: the provision cited is not in the official text -/
noncomputable def f_bca58468c51a : Fault := { id := "bca58468c51a", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0353», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0360: the provision cited is not in the official text -/
noncomputable def f_2c14f4fa8d13 : Fault := { id := "2c14f4fa8d13", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0360», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0365: the provision cited is not in the official text -/
noncomputable def f_2bc1c0536216 : Fault := { id := "2bc1c0536216", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0365», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0400: the provision cited is not in the official text -/
noncomputable def f_07bc72865a89 : Fault := { id := "07bc72865a89", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0400», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0500: the provision cited is not in the official text -/
noncomputable def f_b93a84e0b885 : Fault := { id := "b93a84e0b885", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0500», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0555: the provision cited is not in the official text -/
noncomputable def f_e6e7731f5a2f : Fault := { id := "e6e7731f5a2f", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0555», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0556: the provision cited is not in the official text -/
noncomputable def f_3b0f7ddb58bd : Fault := { id := "3b0f7ddb58bd", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0556», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0570: the provision cited is not in the official text -/
noncomputable def f_d6ba77a66939 : Fault := { id := "d6ba77a66939", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0570», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0576: the provision cited is not in the official text -/
noncomputable def f_766760eecdd0 : Fault := { id := "766760eecdd0", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0576», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0580: the provision cited is not in the official text -/
noncomputable def f_88ccda4573c3 : Fault := { id := "88ccda4573c3", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0580», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0600: the provision cited is not in the official text -/
noncomputable def f_27a5fbc11e49 : Fault := { id := "27a5fbc11e49", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0600», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0605: the provision cited is not in the official text -/
noncomputable def f_1b08016a7b8d : Fault := { id := "1b08016a7b8d", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0605», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0610: the provision cited is not in the official text -/
noncomputable def f_57a556937ea3 : Fault := { id := "57a556937ea3", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0610», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0615: the provision cited is not in the official text -/
noncomputable def f_b83924528df9 : Fault := { id := "b83924528df9", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0615», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0620: the provision cited is not in the official text -/
noncomputable def f_5562b50a0632 : Fault := { id := "5562b50a0632", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0620», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0621: the provision cited is not in the official text -/
noncomputable def f_d965ff2d7660 : Fault := { id := "d965ff2d7660", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0621», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0625: the provision cited is not in the official text -/
noncomputable def f_87d19f6e2cef : Fault := { id := "87d19f6e2cef", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0625», "", none⟩, words := "279A.065(5)(a)", evidence := .missing States.OR.Code.T279A.«s279A.065» "5/a", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_32613a5ff505, f_9db97f9cb9f0, f_9643f167df8d, f_f6895cc489d3, f_ac27e07deb7d, f_8d3bf21be236, f_c20ed965f73e, f_625e87f19a2c, f_6079676dfbce, f_b7f10d550d21].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_f10d371d28f5, f_cf2817593378, f_7636c596fa3c, f_5d39d3e671fb, f_e6c08e9c7b47, f_177654924279, f_fd1bc4a46ed5, f_20411265c40d, f_7c7108096176, f_c95670a5c62f].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_a5444d00c594, f_f4ae8f01d849, f_b7bced52f542, f_32726aa8c262, f_5bb459c2fbe0, f_67485a4ea3e0, f_967ddb3c104c, f_0743df1e57da, f_f6b7dba684d8, f_c2c1bad691db].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_b5e0ad44fd6a, f_e49f8dbb86f1, f_8251f1ddcd0b, f_e4c3f2eba952, f_3e620f3b462b, f_88687bb1b8f5, f_76c430634345, f_f290253be8e4, f_88b34eee6bd4, f_546df5a51c5f].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_1ffaeb4b4f20, f_2c92b30a3f4e, f_6bc0ffcedd93, f_e32dec78a959, f_6b6401a4204e, f_17a87796b979, f_54a3a016b7a7, f_a02a992c33cb, f_67957aee2d9b, f_93e7ca16ba30].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_4b4b9c713857, f_6703f09de15d, f_fe48db9c8161, f_685eed233bd0, f_c54362f08d8d, f_cf7220e51c28, f_ae8d960fbacf, f_e320549abf7b, f_cf445f461c19, f_bf026a309df0].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_d81d35c60e6e, f_92634a910e62, f_3d72817aae39, f_a0e2b5e6195c, f_a76fc3b375c8, f_3a71fe60402e, f_0fb9a9ddfdda, f_ebaeb5b3e905, f_fab0831a929e, f_1828af3fe95e].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_457453480107, f_957ed6a69293, f_c206f7ab013e, f_2425c1ebbbd7, f_43d41cb505ba, f_62586a4b05fc, f_78acfa0e857c, f_e3cb67229160, f_f26a40569f7a, f_c52c9bf4e804].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_dae76882b7bd, f_ef55cf4a8d5c, f_7c708446af9c, f_bca58468c51a, f_2c14f4fa8d13, f_2bc1c0536216, f_07bc72865a89, f_b93a84e0b885, f_e6e7731f5a2f, f_3b0f7ddb58bd].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_d6ba77a66939, f_766760eecdd0, f_88ccda4573c3, f_27a5fbc11e49, f_1b08016a7b8d, f_57a556937ea3, f_b83924528df9, f_5562b50a0632, f_d965ff2d7660, f_87d19f6e2cef].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_32613a5ff505, f_9db97f9cb9f0, f_9643f167df8d, f_f6895cc489d3, f_ac27e07deb7d, f_8d3bf21be236, f_c20ed965f73e, f_625e87f19a2c, f_6079676dfbce, f_b7f10d550d21, f_f10d371d28f5, f_cf2817593378, f_7636c596fa3c, f_5d39d3e671fb, f_e6c08e9c7b47, f_177654924279, f_fd1bc4a46ed5, f_20411265c40d, f_7c7108096176, f_c95670a5c62f, f_a5444d00c594, f_f4ae8f01d849, f_b7bced52f542, f_32726aa8c262, f_5bb459c2fbe0, f_67485a4ea3e0, f_967ddb3c104c, f_0743df1e57da, f_f6b7dba684d8, f_c2c1bad691db, f_b5e0ad44fd6a, f_e49f8dbb86f1, f_8251f1ddcd0b, f_e4c3f2eba952, f_3e620f3b462b, f_88687bb1b8f5, f_76c430634345, f_f290253be8e4, f_88b34eee6bd4, f_546df5a51c5f, f_1ffaeb4b4f20, f_2c92b30a3f4e, f_6bc0ffcedd93, f_e32dec78a959, f_6b6401a4204e, f_17a87796b979, f_54a3a016b7a7, f_a02a992c33cb, f_67957aee2d9b, f_93e7ca16ba30, f_4b4b9c713857, f_6703f09de15d, f_fe48db9c8161, f_685eed233bd0, f_c54362f08d8d, f_cf7220e51c28, f_ae8d960fbacf, f_e320549abf7b, f_cf445f461c19, f_bf026a309df0, f_d81d35c60e6e, f_92634a910e62, f_3d72817aae39, f_a0e2b5e6195c, f_a76fc3b375c8, f_3a71fe60402e, f_0fb9a9ddfdda, f_ebaeb5b3e905, f_fab0831a929e, f_1828af3fe95e, f_457453480107, f_957ed6a69293, f_c206f7ab013e, f_2425c1ebbbd7, f_43d41cb505ba, f_62586a4b05fc, f_78acfa0e857c, f_e3cb67229160, f_f26a40569f7a, f_c52c9bf4e804, f_dae76882b7bd, f_ef55cf4a8d5c, f_7c708446af9c, f_bca58468c51a, f_2c14f4fa8d13, f_2bc1c0536216, f_07bc72865a89, f_b93a84e0b885, f_e6e7731f5a2f, f_3b0f7ddb58bd, f_d6ba77a66939, f_766760eecdd0, f_88ccda4573c3, f_27a5fbc11e49, f_1b08016a7b8d, f_57a556937ea3, f_b83924528df9, f_5562b50a0632, f_d965ff2d7660, f_87d19f6e2cef]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_32613a5ff505, f_9db97f9cb9f0, f_9643f167df8d, f_f6895cc489d3, f_ac27e07deb7d, f_8d3bf21be236, f_c20ed965f73e, f_625e87f19a2c, f_6079676dfbce, f_b7f10d550d21, f_f10d371d28f5, f_cf2817593378, f_7636c596fa3c, f_5d39d3e671fb, f_e6c08e9c7b47, f_177654924279, f_fd1bc4a46ed5, f_20411265c40d, f_7c7108096176, f_c95670a5c62f, f_a5444d00c594, f_f4ae8f01d849, f_b7bced52f542, f_32726aa8c262, f_5bb459c2fbe0, f_67485a4ea3e0, f_967ddb3c104c, f_0743df1e57da, f_f6b7dba684d8, f_c2c1bad691db, f_b5e0ad44fd6a, f_e49f8dbb86f1, f_8251f1ddcd0b, f_e4c3f2eba952, f_3e620f3b462b, f_88687bb1b8f5, f_76c430634345, f_f290253be8e4, f_88b34eee6bd4, f_546df5a51c5f, f_1ffaeb4b4f20, f_2c92b30a3f4e, f_6bc0ffcedd93, f_e32dec78a959, f_6b6401a4204e, f_17a87796b979, f_54a3a016b7a7, f_a02a992c33cb, f_67957aee2d9b, f_93e7ca16ba30, f_4b4b9c713857, f_6703f09de15d, f_fe48db9c8161, f_685eed233bd0, f_c54362f08d8d, f_cf7220e51c28, f_ae8d960fbacf, f_e320549abf7b, f_cf445f461c19, f_bf026a309df0, f_d81d35c60e6e, f_92634a910e62, f_3d72817aae39, f_a0e2b5e6195c, f_a76fc3b375c8, f_3a71fe60402e, f_0fb9a9ddfdda, f_ebaeb5b3e905, f_fab0831a929e, f_1828af3fe95e, f_457453480107, f_957ed6a69293, f_c206f7ab013e, f_2425c1ebbbd7, f_43d41cb505ba, f_62586a4b05fc, f_78acfa0e857c, f_e3cb67229160, f_f26a40569f7a, f_c52c9bf4e804, f_dae76882b7bd, f_ef55cf4a8d5c, f_7c708446af9c, f_bca58468c51a, f_2c14f4fa8d13, f_2bc1c0536216, f_07bc72865a89, f_b93a84e0b885, f_e6e7731f5a2f, f_3b0f7ddb58bd, f_d6ba77a66939, f_766760eecdd0, f_88ccda4573c3, f_27a5fbc11e49, f_1b08016a7b8d, f_57a556937ea3, f_b83924528df9, f_5562b50a0632, f_d965ff2d7660, f_87d19f6e2cef].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DanglingRef.F1
