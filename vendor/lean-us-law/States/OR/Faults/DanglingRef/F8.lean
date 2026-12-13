import UsLaw.Kernel.Fault
import States.OR.Admin.T137.S1
import States.OR.Admin.T250.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T331.S0
import States.OR.Admin.T338.S0
import States.OR.Admin.T339.S0
import States.OR.Admin.T410.S2
import States.OR.Admin.T415.S0
import States.OR.Admin.T438.S0
import States.OR.Admin.T471.S0
import States.OR.Admin.T800.S0
import States.OR.Admin.T804.S0
import States.OR.Admin.T808.S0
import States.OR.Admin.T809.S0
import States.OR.Admin.T811.S0
import States.OR.Admin.T817.S0
import States.OR.Admin.T818.S0
import States.OR.Admin.T839.S0
import States.OR.Admin.T847.S0
import States.OR.Admin.T848.S0
import States.OR.Admin.T850.S0
import States.OR.Admin.T851.S0
import States.OR.Admin.T852.S0
import States.OR.Admin.T858.S0
import States.OR.Admin.T863.S0
import States.OR.Admin.T875.S0
import States.OR.Admin.T877.S0
import States.OR.Code.T656.Index
import States.OR.Code.T656.S0
import States.OR.Code.T656.S1
import States.OR.Code.T657.S0
import States.OR.Code.T659.Index
import States.OR.Code.T659A.S0
import States.OR.Code.T660.S0
import States.OR.Code.T671.Index
import States.OR.Code.T671.S0
import States.OR.Code.T672.Index
import States.OR.Code.T673.S0
import States.OR.Code.T675.Index
import States.OR.Code.T675.S0
import States.OR.Code.T676.S0
import States.OR.Code.T677.Index
import States.OR.Code.T677.S0
import States.OR.Code.T678.S0
import States.OR.Code.T679.S0
import States.OR.Code.T680.S0
import States.OR.Code.T683.S0
import States.OR.Code.T684.S0
import States.OR.Code.T685.S0
import States.OR.Code.T686.Index
import States.OR.Code.T688.S0
import States.OR.Code.T690.S0
import States.OR.Code.T700.S0
import States.OR.Code.T701.S0
import States.OR.Code.T703.Index
import States.OR.Code.T704.S0
import States.OR.Code.T71.S0

namespace States.OR.Faults.DanglingRef.F8
open UsLaw

/-- /us/or/admin/t438/s438-012-0035/1/c: the provision cited is not in the official text -/
noncomputable def f_e1fc48e74b64 : Fault := { id := "e1fc48e74b64", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-012-0035», "1/c", some 3⟩, words := "ORS 656.005(30)", evidence := .missing States.OR.Code.T656.«s656.005» "30", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-012-0035/2/b: the provision cited is not in the official text -/
noncomputable def f_c0c1e232a60b : Fault := { id := "c0c1e232a60b", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-012-0035», "2/b", some 6⟩, words := "ORS 656.005(30)", evidence := .missing States.OR.Code.T656.«s656.005» "30", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t875/s875-010-0095: the provision cited is not in the official text -/
noncomputable def f_b5146c5cf98e : Fault := { id := "b5146c5cf98e", kind := .danglingRef, site := ⟨States.OR.Admin.T875.«s875-010-0095», "", none⟩, words := "ORS 656.255(c)", evidence := .notAmong "255" "/us/or/code/t656/s656." States.OR.Code.T656.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-012-0001: the provision cited is not in the official text -/
noncomputable def f_b75e54bf1cea : Fault := { id := "b75e54bf1cea", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-012-0001», "", none⟩, words := "656.267(1)(3)", evidence := .missing States.OR.Code.T656.«s656.267» "1/3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-012-0110: the provision cited is not in the official text -/
noncomputable def f_47c4341b1031 : Fault := { id := "47c4341b1031", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-012-0110», "", none⟩, words := "656.267(1)(3)", evidence := .missing States.OR.Code.T656.«s656.267» "1/3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-006-0062: the provision cited is not in the official text -/
noncomputable def f_092fb93c0a7d : Fault := { id := "092fb93c0a7d", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-006-0062», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-019-0000: the provision cited is not in the official text -/
noncomputable def f_2e3e581a87cd : Fault := { id := "2e3e581a87cd", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-019-0000», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-019-0020: the provision cited is not in the official text -/
noncomputable def f_47d68f261828 : Fault := { id := "47d68f261828", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-019-0020», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-019-0030: the provision cited is not in the official text -/
noncomputable def f_ccf936562a83 : Fault := { id := "ccf936562a83", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-019-0030», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-019-0040: the provision cited is not in the official text -/
noncomputable def f_f8b7fb12fe5d : Fault := { id := "f8b7fb12fe5d", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-019-0040», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-019-0050: the provision cited is not in the official text -/
noncomputable def f_d6b996ce03f9 : Fault := { id := "d6b996ce03f9", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-019-0050», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-019-0060: the provision cited is not in the official text -/
noncomputable def f_051d043ac273 : Fault := { id := "051d043ac273", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-019-0060», "", none⟩, words := "656.283(9)", evidence := .missing States.OR.Code.T656.«s656.283» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-007-0018/5: the provision cited is not in the official text -/
noncomputable def f_b4be8e6647cc : Fault := { id := "b4be8e6647cc", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-007-0018», "5", some 6⟩, words := "ORS 656.287(l)", evidence := .missing States.OR.Code.T656.«s656.287» "l", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-013-0030: the provision cited is not in the official text -/
noncomputable def f_83ee5235ed82 : Fault := { id := "83ee5235ed82", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-013-0030», "", none⟩, words := "656.291(4)(6)", evidence := .missing States.OR.Code.T656.«s656.291» "4/6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-011-0005: the provision cited is not in the official text -/
noncomputable def f_894d7b7cf193 : Fault := { id := "894d7b7cf193", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-011-0005», "", none⟩, words := "656.295(1)(2)", evidence := .missing States.OR.Code.T656.«s656.295» "1/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-011-0022: the provision cited is not in the official text -/
noncomputable def f_c235188d8b8a : Fault := { id := "c235188d8b8a", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-011-0022», "", none⟩, words := "656.313(1)(6)", evidence := .missing States.OR.Code.T656.«s656.313» "1/6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-085-0718: the provision cited is not in the official text -/
noncomputable def f_340d9d724b8f : Fault := { id := "340d9d724b8f", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-085-0718», "", none⟩, words := "656.725(4)", evidence := .missing States.OR.Code.T656.«s656.725» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t471/s471-030-0215: the provision cited is not in the official text -/
noncomputable def f_6f8697b8d8e6 : Fault := { id := "6f8697b8d8e6", kind := .danglingRef, site := ⟨States.OR.Admin.T471.«s471-030-0215», "", none⟩, words := "ORS 657.176(11)(c)", evidence := .missing States.OR.Code.T657.«s657.176» "11/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t471/s471-030-0125/2/c: the provision cited is not in the official text -/
noncomputable def f_4e459832d9c3 : Fault := { id := "4e459832d9c3", kind := .danglingRef, site := ⟨States.OR.Admin.T471.«s471-030-0125», "2/c", some 4⟩, words := "657.176(13)", evidence := .missing States.OR.Code.T657.«s657.176» "13", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t471/s471-030-0125/2/g: the provision cited is not in the official text -/
noncomputable def f_b282965f6450 : Fault := { id := "b282965f6450", kind := .danglingRef, site := ⟨States.OR.Admin.T471.«s471-030-0125», "2/g", some 10⟩, words := "657.176(13)", evidence := .missing States.OR.Code.T657.«s657.176» "13", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t471/s471-030-0125/7: the provision cited is not in the official text -/
noncomputable def f_86b8bc59bb51 : Fault := { id := "86b8bc59bb51", kind := .danglingRef, site := ⟨States.OR.Admin.T471.«s471-030-0125», "7", some 33⟩, words := "ORS 657.176(13)", evidence := .missing States.OR.Code.T657.«s657.176» "13", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t339/s339-020-0100: the provision cited is not in the official text -/
noncomputable def f_f21e46e71aca : Fault := { id := "f21e46e71aca", kind := .danglingRef, site := ⟨States.OR.Admin.T339.«s339-020-0100», "", none⟩, words := "657.320(12)", evidence := .missing States.OR.Code.T657.«s657.320» "12", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-005-0036/7: the provision cited is not in the official text -/
noncomputable def f_4de27185b338 : Fault := { id := "4de27185b338", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-005-0036», "7", some 13⟩, words := "ORS 659.885(3)", evidence := .notAmong "885" "/us/or/code/t659/s659." States.OR.Code.T659.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-006-0205/8: the provision cited is not in the official text -/
noncomputable def f_f43cea59a583 : Fault := { id := "f43cea59a583", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-006-0205», "8", some 60⟩, words := "ORS 659A.104(b)", evidence := .missing States.OR.Code.T659A.«s659A.104» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0141: the provision cited is not in the official text -/
noncomputable def f_2f42a95f1a1b : Fault := { id := "2f42a95f1a1b", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0141», "", none⟩, words := "660.120(2)(a)", evidence := .missing States.OR.Code.T660.«s660.120» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0145: the provision cited is not in the official text -/
noncomputable def f_365e1b14ed1a : Fault := { id := "365e1b14ed1a", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0145», "", none⟩, words := "660.120(2)(a)", evidence := .missing States.OR.Code.T660.«s660.120» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0310: the provision cited is not in the official text -/
noncomputable def f_3602117ef0fb : Fault := { id := "3602117ef0fb", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0310», "", none⟩, words := "660.120(2)(a)", evidence := .missing States.OR.Code.T660.«s660.120» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0320: the provision cited is not in the official text -/
noncomputable def f_d82067231ce4 : Fault := { id := "d82067231ce4", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0320», "", none⟩, words := "660.120(2)(a)", evidence := .missing States.OR.Code.T660.«s660.120» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0140: the provision cited is not in the official text -/
noncomputable def f_fb709c37578b : Fault := { id := "fb709c37578b", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0140», "", none⟩, words := "660.120(2)(b)", evidence := .missing States.OR.Code.T660.«s660.120» "2/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0072: the provision cited is not in the official text -/
noncomputable def f_248ba2dfef1d : Fault := { id := "248ba2dfef1d", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0072», "", none⟩, words := "660.120(2)(c)", evidence := .missing States.OR.Code.T660.«s660.120» "2/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0078: the provision cited is not in the official text -/
noncomputable def f_9abaef9a1446 : Fault := { id := "9abaef9a1446", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0078», "", none⟩, words := "660.120(2)(d)", evidence := .missing States.OR.Code.T660.«s660.120» "2/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0090: the provision cited is not in the official text -/
noncomputable def f_3976c3a32bea : Fault := { id := "3976c3a32bea", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0090», "", none⟩, words := "660.120(2)(d)", evidence := .missing States.OR.Code.T660.«s660.120» "2/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0093: the provision cited is not in the official text -/
noncomputable def f_057dd6ff48b0 : Fault := { id := "057dd6ff48b0", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0093», "", none⟩, words := "660.120(2)(d)", evidence := .missing States.OR.Code.T660.«s660.120» "2/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0145: the provision cited is not in the official text -/
noncomputable def f_30ee3b99d979 : Fault := { id := "30ee3b99d979", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0145», "", none⟩, words := "660.120(2)(f)", evidence := .missing States.OR.Code.T660.«s660.120» "2/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0270: the provision cited is not in the official text -/
noncomputable def f_6bf64f95bb48 : Fault := { id := "6bf64f95bb48", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0270», "", none⟩, words := "660.120(2)(f)", evidence := .missing States.OR.Code.T660.«s660.120» "2/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0020: the provision cited is not in the official text -/
noncomputable def f_e3bc7b41b272 : Fault := { id := "e3bc7b41b272", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0020», "", none⟩, words := "660.120(2)(g)", evidence := .missing States.OR.Code.T660.«s660.120» "2/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-011-0082: the provision cited is not in the official text -/
noncomputable def f_333bb9ace37e : Fault := { id := "333bb9ace37e", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-011-0082», "", none⟩, words := "660.120(d)", evidence := .missing States.OR.Code.T660.«s660.120» "d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t804/s804-035-0040/5: the provision cited is not in the official text -/
noncomputable def f_0324f9932ef9 : Fault := { id := "0324f9932ef9", kind := .danglingRef, site := ⟨States.OR.Admin.T804.«s804-035-0040», "5", some 4⟩, words := "671.005", evidence := .notAmong "005" "/us/or/code/t671/s671." States.OR.Code.T671.Idx.index 0 0, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-049-0670/5: the provision cited is not in the official text -/
noncomputable def f_533a1ac353a1 : Fault := { id := "533a1ac353a1", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-049-0670», "5", some 9⟩, words := "ORS 671.030(2)(g)", evidence := .missing States.OR.Code.T671.«s671.030» "2/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-049-0680/8/d: the provision cited is not in the official text -/
noncomputable def f_fbb870f3f00b : Fault := { id := "fbb870f3f00b", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-049-0680», "8/d", some 96⟩, words := "ORS 671.030(5)", evidence := .missing States.OR.Code.T671.«s671.030» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t808/s808-002-0780: the provision cited is not in the official text -/
noncomputable def f_426bba3d34ae : Fault := { id := "426bba3d34ae", kind := .danglingRef, site := ⟨States.OR.Admin.T808.«s808-002-0780», "", none⟩, words := "ORS 671.520(2)(a)", evidence := .missing States.OR.Code.T671.«s671.520» "2/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t808/s808-002-0328: the provision cited is not in the official text -/
noncomputable def f_37949f4192b3 : Fault := { id := "37949f4192b3", kind := .danglingRef, site := ⟨States.OR.Admin.T808.«s808-002-0328», "", none⟩, words := "671.540(15)", evidence := .missing States.OR.Code.T671.«s671.540» "15", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t809/s809-025-0015/2/d/D: the provision cited is not in the official text -/
noncomputable def f_6ca59cff94b2 : Fault := { id := "6ca59cff94b2", kind := .danglingRef, site := ⟨States.OR.Admin.T809.«s809-025-0015», "2/d/D", some 15⟩, words := "ORS 672.5050(7)", evidence := .notAmong "5050" "/us/or/code/t672/s672." States.OR.Code.T672.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-001-0020: the provision cited is not in the official text -/
noncomputable def f_a99b65b6cf1a : Fault := { id := "a99b65b6cf1a", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-001-0020», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0020: the provision cited is not in the official text -/
noncomputable def f_2917fc73b229 : Fault := { id := "2917fc73b229", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0020», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0025: the provision cited is not in the official text -/
noncomputable def f_fc198bb792a9 : Fault := { id := "fc198bb792a9", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0025», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0030: the provision cited is not in the official text -/
noncomputable def f_3362c8deaf51 : Fault := { id := "3362c8deaf51", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0030», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0035: the provision cited is not in the official text -/
noncomputable def f_364f2bb6fdef : Fault := { id := "364f2bb6fdef", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0035», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0040: the provision cited is not in the official text -/
noncomputable def f_54d3dc87edc5 : Fault := { id := "54d3dc87edc5", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0040», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0041: the provision cited is not in the official text -/
noncomputable def f_260d46dcf089 : Fault := { id := "260d46dcf089", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0041», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0042: the provision cited is not in the official text -/
noncomputable def f_ee1c6651b956 : Fault := { id := "ee1c6651b956", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0042», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0045: the provision cited is not in the official text -/
noncomputable def f_75bd5a909a2a : Fault := { id := "75bd5a909a2a", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0045», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-010-0050: the provision cited is not in the official text -/
noncomputable def f_dc59a96cd63f : Fault := { id := "dc59a96cd63f", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-010-0050», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-015-0005: the provision cited is not in the official text -/
noncomputable def f_6f4d0a0e1ff3 : Fault := { id := "6f4d0a0e1ff3", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-015-0005», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-015-0010: the provision cited is not in the official text -/
noncomputable def f_ec25612321a0 : Fault := { id := "ec25612321a0", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-015-0010», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-015-0015: the provision cited is not in the official text -/
noncomputable def f_91f2b886a6a8 : Fault := { id := "91f2b886a6a8", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-015-0015», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-015-0020: the provision cited is not in the official text -/
noncomputable def f_e9693eff2c9e : Fault := { id := "e9693eff2c9e", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-015-0020», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-015-0030: the provision cited is not in the official text -/
noncomputable def f_d0aaeed695bf : Fault := { id := "d0aaeed695bf", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-015-0030», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-020-0015: the provision cited is not in the official text -/
noncomputable def f_71d65ec18f7d : Fault := { id := "71d65ec18f7d", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-020-0015», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-020-0020: the provision cited is not in the official text -/
noncomputable def f_fa2495fc8e2d : Fault := { id := "fa2495fc8e2d", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-020-0020», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-020-0022: the provision cited is not in the official text -/
noncomputable def f_85037507d356 : Fault := { id := "85037507d356", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-020-0022», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-020-0026: the provision cited is not in the official text -/
noncomputable def f_f152f9eb81fa : Fault := { id := "f152f9eb81fa", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-020-0026», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-030-0025: the provision cited is not in the official text -/
noncomputable def f_652b37fe309a : Fault := { id := "652b37fe309a", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-030-0025», "", none⟩, words := "673.310(1)", evidence := .missing States.OR.Code.T673.«s673.310» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-015-0005/9: the provision cited is not in the official text -/
noncomputable def f_598db27b2461 : Fault := { id := "598db27b2461", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-015-0005», "9", some 20⟩, words := "ORS 673.610(2)(4)", evidence := .missing States.OR.Code.T673.«s673.610» "2/4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t858/s858-010-0010: the provision cited is not in the official text -/
noncomputable def f_97be7f6b6197 : Fault := { id := "97be7f6b6197", kind := .danglingRef, site := ⟨States.OR.Admin.T858.«s858-010-0010», "", none⟩, words := "675.030(1)(b)(c)", evidence := .missing States.OR.Code.T675.«s675.030» "1/b/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t339/s339-010-0015/2: the provision cited is not in the official text -/
noncomputable def f_ccd719b97e6a : Fault := { id := "ccd719b97e6a", kind := .danglingRef, site := ⟨States.OR.Admin.T339.«s339-010-0015», "2", some 1⟩, words := "ORS 675.250(3)", evidence := .missing States.OR.Code.T675.«s675.250» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t339/s339-010-0030: the provision cited is not in the official text -/
noncomputable def f_b5f74f4b89ed : Fault := { id := "b5f74f4b89ed", kind := .danglingRef, site := ⟨States.OR.Admin.T339.«s339-010-0030», "", none⟩, words := "675.250(4)", evidence := .missing States.OR.Code.T675.«s675.250» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t339/s339-010-0023: the provision cited is not in the official text -/
noncomputable def f_c5e02c17d038 : Fault := { id := "c5e02c17d038", kind := .danglingRef, site := ⟨States.OR.Admin.T339.«s339-010-0023», "", none⟩, words := "675.320(10)(11)", evidence := .missing States.OR.Code.T675.«s675.320» "10/11", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t877/s877-022-0005: the provision cited is not in the official text -/
noncomputable def f_f236c78ffae1 : Fault := { id := "f236c78ffae1", kind := .danglingRef, site := ⟨States.OR.Admin.T877.«s877-022-0005», "", none⟩, words := "675.530(1)(3)", evidence := .missing States.OR.Code.T675.«s675.530» "1/3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t877/s877-022-0005: the provision cited is not in the official text -/
noncomputable def f_4fee1af96d02 : Fault := { id := "4fee1af96d02", kind := .danglingRef, site := ⟨States.OR.Admin.T877.«s877-022-0005», "", none⟩, words := "675.537(1)(3)", evidence := .missing States.OR.Code.T675.«s675.537» "1/3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t877/s877-022-0005: the provision cited is not in the official text -/
noncomputable def f_2746a9bdb870 : Fault := { id := "2746a9bdb870", kind := .danglingRef, site := ⟨States.OR.Admin.T877.«s877-022-0005», "", none⟩, words := "675.600(1)(a)", evidence := .missing States.OR.Code.T675.«s675.600» "1/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-095-0030/6/e: the provision cited is not in the official text -/
noncomputable def f_dd0c0b8ca89b : Fault := { id := "dd0c0b8ca89b", kind := .danglingRef, site := ⟨States.OR.Admin.T257.«s257-095-0030», "6/e", some 10⟩, words := "ORS 675.615", evidence := .notAmong "615" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t410/s410-173-0030/5: the provision cited is not in the official text -/
noncomputable def f_8e3c9f00b96b : Fault := { id := "8e3c9f00b96b", kind := .danglingRef, site := ⟨States.OR.Admin.T410.«s410-173-0030», "5", some 15⟩, words := "675.825(c)", evidence := .missing States.OR.Code.T675.«s675.825» "c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t852/s852-060-0027/4: the provision cited is not in the official text -/
noncomputable def f_98137b8c24e1 : Fault := { id := "98137b8c24e1", kind := .danglingRef, site := ⟨States.OR.Admin.T852.«s852-060-0027», "4", some 7⟩, words := "ORS 676.110(5)", evidence := .missing States.OR.Code.T676.«s676.110» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t818/s818-013-0001/17: the provision cited is not in the official text -/
noncomputable def f_e2b71f7697dd : Fault := { id := "e2b71f7697dd", kind := .danglingRef, site := ⟨States.OR.Admin.T818.«s818-013-0001», "17", some 16⟩, words := "ORS 676.190(1)(f)", evidence := .missing States.OR.Code.T676.«s676.190» "1/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t415/s415-065-0010/18: the provision cited is not in the official text -/
noncomputable def f_52ad92b84bef : Fault := { id := "52ad92b84bef", kind := .danglingRef, site := ⟨States.OR.Admin.T415.«s415-065-0010», "18", some 22⟩, words := "ORS 676.190(5)(g)", evidence := .missing States.OR.Code.T676.«s676.190» "5/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t331/s331-430-0030/2: the provision cited is not in the official text -/
noncomputable def f_bcfb3fab3a91 : Fault := { id := "bcfb3fab3a91", kind := .danglingRef, site := ⟨States.OR.Admin.T331.«s331-430-0030», "2", some 1⟩, words := "ORS 676.612(i)", evidence := .missing States.OR.Code.T676.«s676.612» "i", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t847/s847-028-0020/3/b: the provision cited is not in the official text -/
noncomputable def f_278e5d9cbd61 : Fault := { id := "278e5d9cbd61", kind := .danglingRef, site := ⟨States.OR.Admin.T847.«s847-028-0020», "3/b", some 4⟩, words := "677.489", evidence := .notAmong "489" "/us/or/code/t677/s677." States.OR.Code.T677.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t851/s851-048-0010/5: the provision cited is not in the official text -/
noncomputable def f_c600c6e2b6df : Fault := { id := "c600c6e2b6df", kind := .danglingRef, site := ⟨States.OR.Admin.T851.«s851-048-0010», "5", some 4⟩, words := "ORS 678.010 (8)(c)", evidence := .missing States.OR.Code.T678.«s678.010» "8/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t818/s818-001-0002: the provision cited is not in the official text -/
noncomputable def f_a1916c2dbd18 : Fault := { id := "a1916c2dbd18", kind := .danglingRef, site := ⟨States.OR.Admin.T818.«s818-001-0002», "", none⟩, words := "ORS 679.020(4)(h)", evidence := .missing States.OR.Code.T679.«s679.020» "4/h", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t818/s818-012-0030: the provision cited is not in the official text -/
noncomputable def f_9f269c27e6c5 : Fault := { id := "9f269c27e6c5", kind := .danglingRef, site := ⟨States.OR.Admin.T818.«s818-012-0030», "", none⟩, words := "ORS 680.205(1)(2)", evidence := .missing States.OR.Code.T680.«s680.205» "1/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t852/s852-020-0070: the provision cited is not in the official text -/
noncomputable def f_d77e647762a0 : Fault := { id := "d77e647762a0", kind := .danglingRef, site := ⟨States.OR.Admin.T852.«s852-020-0070», "", none⟩, words := "683.270(1)(k)", evidence := .missing States.OR.Code.T683.«s683.270» "1/k", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t852/s852-080-0020: the provision cited is not in the official text -/
noncomputable def f_ce0191df1240 : Fault := { id := "ce0191df1240", kind := .danglingRef, site := ⟨States.OR.Admin.T852.«s852-080-0020», "", none⟩, words := "683.270(j)", evidence := .missing States.OR.Code.T683.«s683.270» "j", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t852/s852-020-0035: the provision cited is not in the official text -/
noncomputable def f_495932c14bfb : Fault := { id := "495932c14bfb", kind := .danglingRef, site := ⟨States.OR.Admin.T852.«s852-020-0035», "", none⟩, words := "683.270(k)", evidence := .missing States.OR.Code.T683.«s683.270» "k", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t852/s852-050-0021: the provision cited is not in the official text -/
noncomputable def f_1039bd28ad68 : Fault := { id := "1039bd28ad68", kind := .danglingRef, site := ⟨States.OR.Admin.T852.«s852-050-0021», "", none⟩, words := "683.270(k)", evidence := .missing States.OR.Code.T683.«s683.270» "k", note := "the provision cited is not in the official text" }
/-- /us/or/code/t677/s677.060/11: ORS 684.155(1)(c) has no subparagraph (A). -/
noncomputable def f_9df623fb060f : Fault := { id := "9df623fb060f", kind := .danglingRef, site := ⟨States.OR.Code.T677.«s677.060», "11", some 16⟩, words := "ORS 684.155 (1)(c)(A)", evidence := .missing States.OR.Code.T684.«s684.155» "1/c/A", note := "ORS 684.155(1)(c) has no subparagraph (A)." }
/-- /us/or/admin/t811/s811-015-0000: the provision cited is not in the official text -/
noncomputable def f_ad121c926c85 : Fault := { id := "ad121c926c85", kind := .danglingRef, site := ⟨States.OR.Admin.T811.«s811-015-0000», "", none⟩, words := "684.155(b)", evidence := .missing States.OR.Code.T684.«s684.155» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t811/s811-015-0080: the provision cited is not in the official text -/
noncomputable def f_c66703df30a3 : Fault := { id := "c66703df30a3", kind := .danglingRef, site := ⟨States.OR.Admin.T811.«s811-015-0080», "", none⟩, words := "684.155(b)", evidence := .missing States.OR.Code.T684.«s684.155» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t811/s811-010-0110: the provision cited is not in the official text -/
noncomputable def f_866496b7b473 : Fault := { id := "866496b7b473", kind := .danglingRef, site := ⟨States.OR.Admin.T811.«s811-010-0110», "", none⟩, words := "684.155(c)(A)", evidence := .missing States.OR.Code.T684.«s684.155» "c/A", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t850/s850-030-0035: the provision cited is not in the official text -/
noncomputable def f_15bf96d3aa39 : Fault := { id := "15bf96d3aa39", kind := .danglingRef, site := ⟨States.OR.Admin.T850.«s850-030-0035», "", none⟩, words := "685.100(6)(c)", evidence := .missing States.OR.Code.T685.«s685.100» "6/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t863/s863-015-0133/4: the provision cited is not in the official text -/
noncomputable def f_895c8bcbb331 : Fault := { id := "895c8bcbb331", kind := .danglingRef, site := ⟨States.OR.Admin.T863.«s863-015-0133», "4", some 2⟩, words := "ORS 686.810", evidence := .notAmong "810" "/us/or/code/t686/s686." States.OR.Code.T686.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t848/s848-005-0010: the provision cited is not in the official text -/
noncomputable def f_7be59fc09f8c : Fault := { id := "7be59fc09f8c", kind := .danglingRef, site := ⟨States.OR.Admin.T848.«s848-005-0010», "", none⟩, words := "688.160(5)(c)", evidence := .missing States.OR.Code.T688.«s688.160» "5/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t848/s848-040-0180: the provision cited is not in the official text -/
noncomputable def f_359733875ed9 : Fault := { id := "359733875ed9", kind := .danglingRef, site := ⟨States.OR.Admin.T848.«s848-040-0180», "", none⟩, words := "688.160(6)(C)", evidence := .missing States.OR.Code.T688.«s688.160» "6/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t331/s331-718-0010/1: the provision cited is not in the official text -/
noncomputable def f_3eeac4cc4751 : Fault := { id := "3eeac4cc4751", kind := .danglingRef, site := ⟨States.OR.Admin.T331.«s331-718-0010», "1", some 0⟩, words := "ORS 688.800(3)(a)", evidence := .missing States.OR.Code.T688.«s688.800» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t817/s817-015-0045/1: the provision cited is not in the official text -/
noncomputable def f_cfddedfbaaec : Fault := { id := "cfddedfbaaec", kind := .danglingRef, site := ⟨States.OR.Admin.T817.«s817-015-0045», "1", some 0⟩, words := "ORS 690.005(5)(a)", evidence := .missing States.OR.Code.T690.«s690.005» "5/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t331/s331-950-0010/2: the provision cited is not in the official text -/
noncomputable def f_590aa9fc1f26 : Fault := { id := "590aa9fc1f26", kind := .danglingRef, site := ⟨States.OR.Admin.T331.«s331-950-0010», "2", some 13⟩, words := "ORS 690.360(f)", evidence := .missing States.OR.Code.T690.«s690.360» "f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t338/s338-010-0017/3/c/C: the provision cited is not in the official text -/
noncomputable def f_2b85789f1add : Fault := { id := "2b85789f1add", kind := .danglingRef, site := ⟨States.OR.Admin.T338.«s338-010-0017», "3/c/C", some 8⟩, words := "ORS 700.240(d)", evidence := .missing States.OR.Code.T700.«s700.240» "d", note := "the provision cited is not in the official text" }
/-- /us/or/code/t701/s701.529/3: ORS 703.532 does not exist; context shows it is a typo for ORS 701.532. -/
noncomputable def f_f29568cf40e1 : Fault := { id := "f29568cf40e1", kind := .danglingRef, site := ⟨States.OR.Code.T701.«s701.529», "3", some 4⟩, words := "ORS 703.532", evidence := .notAmong "532" "/us/or/code/t703/s703." States.OR.Code.T703.Idx.index 0 1, note := "ORS 703.532 does not exist; context shows it is a typo for ORS 701.532." }
/-- /us/or/admin/t250/s250-016-0050/2: the provision cited is not in the official text -/
noncomputable def f_2c09d871ab83 : Fault := { id := "2c09d871ab83", kind := .danglingRef, site := ⟨States.OR.Admin.T250.«s250-016-0050», "2", some 1⟩, words := "ORS 704.040(4)(5)(6)", evidence := .missing States.OR.Code.T704.«s704.040» "4/5/6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t250/s250-010-0300/7: the provision cited is not in the official text -/
noncomputable def f_bf22f1849e11 : Fault := { id := "bf22f1849e11", kind := .danglingRef, site := ⟨States.OR.Admin.T250.«s250-010-0300», "7", some 6⟩, words := "subsection (37) of ORS 71.2010", evidence := .missing States.OR.Code.T71.«s71.2010» "37", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_e1fc48e74b64, f_c0c1e232a60b, f_b5146c5cf98e, f_b75e54bf1cea, f_47c4341b1031, f_092fb93c0a7d, f_2e3e581a87cd, f_47d68f261828, f_ccf936562a83, f_f8b7fb12fe5d].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_d6b996ce03f9, f_051d043ac273, f_b4be8e6647cc, f_83ee5235ed82, f_894d7b7cf193, f_c235188d8b8a, f_340d9d724b8f, f_6f8697b8d8e6, f_4e459832d9c3, f_b282965f6450].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_86b8bc59bb51, f_f21e46e71aca, f_4de27185b338, f_f43cea59a583, f_2f42a95f1a1b, f_365e1b14ed1a, f_3602117ef0fb, f_d82067231ce4, f_fb709c37578b, f_248ba2dfef1d].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_9abaef9a1446, f_3976c3a32bea, f_057dd6ff48b0, f_30ee3b99d979, f_6bf64f95bb48, f_e3bc7b41b272, f_333bb9ace37e, f_0324f9932ef9, f_533a1ac353a1, f_fbb870f3f00b].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_426bba3d34ae, f_37949f4192b3, f_6ca59cff94b2, f_a99b65b6cf1a, f_2917fc73b229, f_fc198bb792a9, f_3362c8deaf51, f_364f2bb6fdef, f_54d3dc87edc5, f_260d46dcf089].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_ee1c6651b956, f_75bd5a909a2a, f_dc59a96cd63f, f_6f4d0a0e1ff3, f_ec25612321a0, f_91f2b886a6a8, f_e9693eff2c9e, f_d0aaeed695bf, f_71d65ec18f7d, f_fa2495fc8e2d].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_85037507d356, f_f152f9eb81fa, f_652b37fe309a, f_598db27b2461, f_97be7f6b6197, f_ccd719b97e6a, f_b5f74f4b89ed, f_c5e02c17d038, f_f236c78ffae1, f_4fee1af96d02].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_2746a9bdb870, f_dd0c0b8ca89b, f_8e3c9f00b96b, f_98137b8c24e1, f_e2b71f7697dd, f_52ad92b84bef, f_bcfb3fab3a91, f_278e5d9cbd61, f_c600c6e2b6df, f_a1916c2dbd18].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_9f269c27e6c5, f_d77e647762a0, f_ce0191df1240, f_495932c14bfb, f_1039bd28ad68, f_9df623fb060f, f_ad121c926c85, f_c66703df30a3, f_866496b7b473, f_15bf96d3aa39].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_895c8bcbb331, f_7be59fc09f8c, f_359733875ed9, f_3eeac4cc4751, f_cfddedfbaaec, f_590aa9fc1f26, f_2b85789f1add, f_f29568cf40e1, f_2c09d871ab83, f_bf22f1849e11].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_e1fc48e74b64, f_c0c1e232a60b, f_b5146c5cf98e, f_b75e54bf1cea, f_47c4341b1031, f_092fb93c0a7d, f_2e3e581a87cd, f_47d68f261828, f_ccf936562a83, f_f8b7fb12fe5d, f_d6b996ce03f9, f_051d043ac273, f_b4be8e6647cc, f_83ee5235ed82, f_894d7b7cf193, f_c235188d8b8a, f_340d9d724b8f, f_6f8697b8d8e6, f_4e459832d9c3, f_b282965f6450, f_86b8bc59bb51, f_f21e46e71aca, f_4de27185b338, f_f43cea59a583, f_2f42a95f1a1b, f_365e1b14ed1a, f_3602117ef0fb, f_d82067231ce4, f_fb709c37578b, f_248ba2dfef1d, f_9abaef9a1446, f_3976c3a32bea, f_057dd6ff48b0, f_30ee3b99d979, f_6bf64f95bb48, f_e3bc7b41b272, f_333bb9ace37e, f_0324f9932ef9, f_533a1ac353a1, f_fbb870f3f00b, f_426bba3d34ae, f_37949f4192b3, f_6ca59cff94b2, f_a99b65b6cf1a, f_2917fc73b229, f_fc198bb792a9, f_3362c8deaf51, f_364f2bb6fdef, f_54d3dc87edc5, f_260d46dcf089, f_ee1c6651b956, f_75bd5a909a2a, f_dc59a96cd63f, f_6f4d0a0e1ff3, f_ec25612321a0, f_91f2b886a6a8, f_e9693eff2c9e, f_d0aaeed695bf, f_71d65ec18f7d, f_fa2495fc8e2d, f_85037507d356, f_f152f9eb81fa, f_652b37fe309a, f_598db27b2461, f_97be7f6b6197, f_ccd719b97e6a, f_b5f74f4b89ed, f_c5e02c17d038, f_f236c78ffae1, f_4fee1af96d02, f_2746a9bdb870, f_dd0c0b8ca89b, f_8e3c9f00b96b, f_98137b8c24e1, f_e2b71f7697dd, f_52ad92b84bef, f_bcfb3fab3a91, f_278e5d9cbd61, f_c600c6e2b6df, f_a1916c2dbd18, f_9f269c27e6c5, f_d77e647762a0, f_ce0191df1240, f_495932c14bfb, f_1039bd28ad68, f_9df623fb060f, f_ad121c926c85, f_c66703df30a3, f_866496b7b473, f_15bf96d3aa39, f_895c8bcbb331, f_7be59fc09f8c, f_359733875ed9, f_3eeac4cc4751, f_cfddedfbaaec, f_590aa9fc1f26, f_2b85789f1add, f_f29568cf40e1, f_2c09d871ab83, f_bf22f1849e11]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_e1fc48e74b64, f_c0c1e232a60b, f_b5146c5cf98e, f_b75e54bf1cea, f_47c4341b1031, f_092fb93c0a7d, f_2e3e581a87cd, f_47d68f261828, f_ccf936562a83, f_f8b7fb12fe5d, f_d6b996ce03f9, f_051d043ac273, f_b4be8e6647cc, f_83ee5235ed82, f_894d7b7cf193, f_c235188d8b8a, f_340d9d724b8f, f_6f8697b8d8e6, f_4e459832d9c3, f_b282965f6450, f_86b8bc59bb51, f_f21e46e71aca, f_4de27185b338, f_f43cea59a583, f_2f42a95f1a1b, f_365e1b14ed1a, f_3602117ef0fb, f_d82067231ce4, f_fb709c37578b, f_248ba2dfef1d, f_9abaef9a1446, f_3976c3a32bea, f_057dd6ff48b0, f_30ee3b99d979, f_6bf64f95bb48, f_e3bc7b41b272, f_333bb9ace37e, f_0324f9932ef9, f_533a1ac353a1, f_fbb870f3f00b, f_426bba3d34ae, f_37949f4192b3, f_6ca59cff94b2, f_a99b65b6cf1a, f_2917fc73b229, f_fc198bb792a9, f_3362c8deaf51, f_364f2bb6fdef, f_54d3dc87edc5, f_260d46dcf089, f_ee1c6651b956, f_75bd5a909a2a, f_dc59a96cd63f, f_6f4d0a0e1ff3, f_ec25612321a0, f_91f2b886a6a8, f_e9693eff2c9e, f_d0aaeed695bf, f_71d65ec18f7d, f_fa2495fc8e2d, f_85037507d356, f_f152f9eb81fa, f_652b37fe309a, f_598db27b2461, f_97be7f6b6197, f_ccd719b97e6a, f_b5f74f4b89ed, f_c5e02c17d038, f_f236c78ffae1, f_4fee1af96d02, f_2746a9bdb870, f_dd0c0b8ca89b, f_8e3c9f00b96b, f_98137b8c24e1, f_e2b71f7697dd, f_52ad92b84bef, f_bcfb3fab3a91, f_278e5d9cbd61, f_c600c6e2b6df, f_a1916c2dbd18, f_9f269c27e6c5, f_d77e647762a0, f_ce0191df1240, f_495932c14bfb, f_1039bd28ad68, f_9df623fb060f, f_ad121c926c85, f_c66703df30a3, f_866496b7b473, f_15bf96d3aa39, f_895c8bcbb331, f_7be59fc09f8c, f_359733875ed9, f_3eeac4cc4751, f_cfddedfbaaec, f_590aa9fc1f26, f_2b85789f1add, f_f29568cf40e1, f_2c09d871ab83, f_bf22f1849e11].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DanglingRef.F8
