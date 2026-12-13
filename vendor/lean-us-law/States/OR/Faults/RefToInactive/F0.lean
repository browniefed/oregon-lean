import UsLaw.Kernel.Fault
import States.OR.Admin.T137.S0
import States.OR.Admin.T137.S2
import States.OR.Admin.T150.S2
import States.OR.Admin.T170.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T255.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T291.S0
import States.OR.Admin.T291.S1
import States.OR.Admin.T309.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T340.S2
import States.OR.Admin.T407.S0
import States.OR.Admin.T410.S0
import States.OR.Admin.T411.S2
import States.OR.Admin.T413.S0
import States.OR.Admin.T413.S1
import States.OR.Admin.T413.S2
import States.OR.Admin.T415.S0
import States.OR.Admin.T459.S0
import States.OR.Admin.T575.S0
import States.OR.Admin.T581.S0
import States.OR.Admin.T581.S2
import States.OR.Admin.T584.S0
import States.OR.Admin.T635.S2
import States.OR.Admin.T635.S4
import States.OR.Admin.T808.S0
import States.OR.Admin.T836.S2
import States.OR.Admin.T839.S0
import States.OR.Admin.T851.S0
import States.OR.Admin.T855.S0
import States.OR.Admin.T863.S0
import States.OR.Code.T1.S0
import States.OR.Code.T108.S0
import States.OR.Code.T109.S0
import States.OR.Code.T110.S0
import States.OR.Code.T118.S0
import States.OR.Code.T126.S0
import States.OR.Code.T127.S0
import States.OR.Code.T128.S0
import States.OR.Code.T135.S0
import States.OR.Code.T137.S0
import States.OR.Code.T138.S0
import States.OR.Code.T144.S0
import States.OR.Code.T151.S0
import States.OR.Code.T163.S0
import States.OR.Code.T164.S0
import States.OR.Code.T166.S0
import States.OR.Code.T167.S0
import States.OR.Code.T171.S0
import States.OR.Code.T174.S0
import States.OR.Code.T179.S0
import States.OR.Code.T18.S0
import States.OR.Code.T181.S0
import States.OR.Code.T545.S0
import States.OR.Code.T716.S0

namespace States.OR.Faults.RefToInactive.F0
open UsLaw

/-- /us/or/code/t716/s716.600/1/d: The provision conditions Oregon approval on notice to or approval of the "Director of the Office of Thrift Supervision", an office abolished in 2011. -/
noncomputable def f_R7881ce5ae89c : Fault := { id := "R7881ce5ae89c", kind := .refToInactive, site := ⟨States.OR.Code.T716.«s716.600», "1/d", some 4⟩, words := "Director of the Office of Thrift Supervision", evidence := .reading "Director of the Office of Thrift Supervision" "The provision conditions Oregon approval on notice to or approval of the \"Director of the Office of Thrift Supervision\", an office abolished in 2011.", note := "The provision conditions Oregon approval on notice to or approval of the \"Director of the Office of Thrift Supervision\", an office abolished in 2011." }
/-- /us/or/admin/t459/s459-035-0001/14: the provision cited is repealed or renumbered -/
noncomputable def f_95025132d252 : Fault := { id := "95025132d252", kind := .refToInactive, site := ⟨States.OR.Admin.T459.«s459-035-0001», "14", some 23⟩, words := "ORS 1.314 to 1.380", evidence := .inactive States.OR.Code.T1.«s1.314» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t459/s459-035-0020/5/c: the provision cited is repealed or renumbered -/
noncomputable def f_ab7be4b267a4 : Fault := { id := "ab7be4b267a4", kind := .refToInactive, site := ⟨States.OR.Admin.T459.«s459-035-0020», "5/c", some 11⟩, words := "ORS 1.314 to 1.380", evidence := .inactive States.OR.Code.T1.«s1.314» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-050-0510/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_abda9beaa85e : Fault := { id := "abda9beaa85e", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-050-0510», "3/a", some 3⟩, words := "ORS 108.610", evidence := .inactive States.OR.Code.T108.«s108.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-050-0510/1: the provision cited is not in the official text -/
noncomputable def f_055cd76b108f : Fault := { id := "055cd76b108f", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-050-0510», "1", some 0⟩, words := "ORS 108.610(2)", evidence := .inactive States.OR.Code.T108.«s108.610» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t413/s413-050-0510/4: the provision cited is repealed or renumbered -/
noncomputable def f_266c832e6a79 : Fault := { id := "266c832e6a79", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-050-0510», "4", some 5⟩, words := "ORS 108.660", evidence := .inactive States.OR.Code.T108.«s108.660» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-115-0040/5: the provision cited is repealed or renumbered -/
noncomputable def f_a6d896eaaf64 : Fault := { id := "a6d896eaaf64", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-115-0040», "5", some 17⟩, words := "ORS 109.304 to 109.410", evidence := .inactive States.OR.Code.T109.«s109.304» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0115/5/c/A: the provision cited is repealed or renumbered -/
noncomputable def f_f0fe99a6a865 : Fault := { id := "f0fe99a6a865", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0115», "5/c/A", some 20⟩, words := "ORS 109.304 to 109.410", evidence := .inactive States.OR.Code.T109.«s109.304» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0000/13: the provision cited is repealed or renumbered -/
noncomputable def f_3b8b343de050 : Fault := { id := "3b8b343de050", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0000», "13", some 21⟩, words := "ORS 109.305", evidence := .inactive States.OR.Code.T109.«s109.305» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0000/57: the provision cited is repealed or renumbered -/
noncomputable def f_e5f8ee489ec6 : Fault := { id := "e5f8ee489ec6", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0000», "57", some 76⟩, words := "ORS 109.305", evidence := .inactive States.OR.Code.T109.«s109.305» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0635/9/e: the provision cited is repealed or renumbered -/
noncomputable def f_757bd2a4fe9e : Fault := { id := "757bd2a4fe9e", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0635», "9/e", some 22⟩, words := "ORS 109.305", evidence := .inactive States.OR.Code.T109.«s109.305» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-115-0045: the provision cited is repealed or renumbered -/
noncomputable def f_03d9af9dfced : Fault := { id := "03d9af9dfced", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-115-0045», "", none⟩, words := "ORS 109.309", evidence := .inactive States.OR.Code.T109.«s109.309» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0155: the provision cited is repealed or renumbered -/
noncomputable def f_1c7f1413b6ce : Fault := { id := "1c7f1413b6ce", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0155», "", none⟩, words := "ORS 109.309", evidence := .inactive States.OR.Code.T109.«s109.309» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-010-0000/2: the provision cited is repealed or renumbered -/
noncomputable def f_adb73ce24352 : Fault := { id := "adb73ce24352", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-010-0000», "2", some 1⟩, words := "ORS 109.315", evidence := .inactive States.OR.Code.T109.«s109.315» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0115/5/a: the provision cited is repealed or renumbered -/
noncomputable def f_ae072d04d51c : Fault := { id := "ae072d04d51c", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0115», "5/a", some 11⟩, words := "ORS 109.315", evidence := .inactive States.OR.Code.T109.«s109.315» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0115/5/b/B: the provision cited is repealed or renumbered -/
noncomputable def f_8fc92ffb1064 : Fault := { id := "8fc92ffb1064", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0115», "5/b/B", some 14⟩, words := "ORS 109.315", evidence := .inactive States.OR.Code.T109.«s109.315» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-120-0175/3: the provision cited is not in the official text -/
noncomputable def f_84601857d8ad : Fault := { id := "84601857d8ad", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-120-0175», "3", some 2⟩, words := "ORS 109.315(1)(h)", evidence := .inactive States.OR.Code.T109.«s109.315» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t413/s413-010-0000/2: the provision cited is repealed or renumbered -/
noncomputable def f_88f010ea6a94 : Fault := { id := "88f010ea6a94", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-010-0000», "2", some 1⟩, words := "ORS 109.317", evidence := .inactive States.OR.Code.T109.«s109.317» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-010-0000/2: the provision cited is repealed or renumbered -/
noncomputable def f_4a87f30faa29 : Fault := { id := "4a87f30faa29", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-010-0000», "2", some 1⟩, words := "ORS 109.319", evidence := .inactive States.OR.Code.T109.«s109.319» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-200-0272/1/d: the provision cited is repealed or renumbered -/
noncomputable def f_e2ddef350895 : Fault := { id := "e2ddef350895", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-200-0272», "1/d", some 4⟩, words := "ORS 109.319", evidence := .inactive States.OR.Code.T109.«s109.319» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-106-0005/2: the provision cited is repealed or renumbered -/
noncomputable def f_ae771b548a0b : Fault := { id := "ae771b548a0b", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-106-0005», "2", some 1⟩, words := "ORS 109.510", evidence := .inactive States.OR.Code.T109.«s109.510» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-015-2325/1: the provision cited is repealed or renumbered -/
noncomputable def f_79d853027781 : Fault := { id := "79d853027781", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-015-2325», "1", some 0⟩, words := "ORS 109.510", evidence := .inactive States.OR.Code.T109.«s109.510» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t808/s808-003-0015/6: the provision cited is repealed or renumbered -/
noncomputable def f_888670ce6f29 : Fault := { id := "888670ce6f29", kind := .refToInactive, site := ⟨States.OR.Admin.T808.«s808-003-0015», "6", some 12⟩, words := "ORS 109.510", evidence := .inactive States.OR.Code.T109.«s109.510» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-015-2325/1: the provision cited is repealed or renumbered -/
noncomputable def f_9a985d46e72a : Fault := { id := "9a985d46e72a", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-015-2325», "1", some 0⟩, words := "109.520", evidence := .inactive States.OR.Code.T109.«s109.520» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-021-0076/1/e: the provision cited is repealed or renumbered -/
noncomputable def f_4f84edb0a7e2 : Fault := { id := "4f84edb0a7e2", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0076», "1/e", some 5⟩, words := "ORS 109.550 to 109.565", evidence := .inactive States.OR.Code.T109.«s109.550» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-018-0115/1/s: the provision cited is repealed or renumbered -/
noncomputable def f_198117f66c2d : Fault := { id := "198117f66c2d", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-018-0115», "1/s", some 22⟩, words := "ORS 109.610 through 109.697", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-019-0115/1/s: the provision cited is repealed or renumbered -/
noncomputable def f_f349c76d81ad : Fault := { id := "f349c76d81ad", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-019-0115», "1/s", some 22⟩, words := "ORS 109.610 through 109.697", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-022-0115/1/t: the provision cited is repealed or renumbered -/
noncomputable def f_404a47336104 : Fault := { id := "404a47336104", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-022-0115», "1/t", some 23⟩, words := "ORS 109.610 through 109.697", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-120-1990/7/e: the provision cited is repealed or renumbered -/
noncomputable def f_468baf3a8fdb : Fault := { id := "468baf3a8fdb", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-120-1990», "7/e", some 26⟩, words := "ORS 109.610", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-318-0010/1/d: the provision cited is repealed or renumbered -/
noncomputable def f_4b0099db7c69 : Fault := { id := "4b0099db7c69", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-318-0010», "1/d", some 4⟩, words := "ORS 109.610", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-050-0120/1/r: the provision cited is repealed or renumbered -/
noncomputable def f_c6d175beb795 : Fault := { id := "c6d175beb795", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-050-0120», "1/r", some 18⟩, words := "ORS 109.610 through 109.697", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-054-0481/1/p: the provision cited is repealed or renumbered -/
noncomputable def f_fe755be8dc49 : Fault := { id := "fe755be8dc49", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-054-0481», "1/p", some 16⟩, words := "ORS 109.610 through 109.697", evidence := .inactive States.OR.Code.T109.«s109.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-005-0138/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_87c4b7224db9 : Fault := { id := "87c4b7224db9", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-005-0138», "1/a", some 1⟩, words := "ORS 110.303", evidence := .inactive States.OR.Code.T110.«s110.303» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-316-0625/2: the provision cited is not in the official text -/
noncomputable def f_ca7cf35e8577 : Fault := { id := "ca7cf35e8577", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-316-0625», "2", some 1⟩, words := "ORS 118.155(3)", evidence := .inactive States.OR.Code.T118.«s118.155» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-032-0860/12: the provision cited is repealed or renumbered -/
noncomputable def f_5d73a19fd8b0 : Fault := { id := "5d73a19fd8b0", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-032-0860», "12", some 11⟩, words := "ORS 126.103", evidence := .inactive States.OR.Code.T126.«s126.103» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-033-0210/33: the provision cited is repealed or renumbered -/
noncomputable def f_f5fb2560fe0d : Fault := { id := "f5fb2560fe0d", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-033-0210», "33", some 32⟩, words := "ORS 126.127", evidence := .inactive States.OR.Code.T126.«s126.127» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-086-0040/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_9f43e51813b7 : Fault := { id := "9f43e51813b7", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-086-0040», "3/c", some 23⟩, words := "ORS 127.531", evidence := .inactive States.OR.Code.T127.«s127.531» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-086-0040/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_f3a2fe5da8db : Fault := { id := "f3a2fe5da8db", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-086-0040», "3/c", some 23⟩, words := "ORS 127.610", evidence := .inactive States.OR.Code.T127.«s127.610» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-115-0130/1/g/B: the provision cited is repealed or renumbered -/
noncomputable def f_008ec76cd1fe : Fault := { id := "008ec76cd1fe", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-115-0130», "1/g/B", some 14⟩, words := "ORS 127.860", evidence := .inactive States.OR.Code.T127.«s127.860» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0140/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_9e3e69359607 : Fault := { id := "9e3e69359607", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0140», "2/b", some 5⟩, words := "ORS 128.057", evidence := .inactive States.OR.Code.T128.«s128.057» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-010-0041/1: the provision cited is repealed or renumbered -/
noncomputable def f_64fd89c6bbbc : Fault := { id := "64fd89c6bbbc", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-010-0041», "1", some 0⟩, words := "128.896", evidence := .inactive States.OR.Code.T128.«s128.896» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-012-0067/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_f44423fd9c2c : Fault := { id := "f44423fd9c2c", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-012-0067», "1/b", some 5⟩, words := "135.907 through 135.921", evidence := .inactive States.OR.Code.T135.«s135.907» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is not in the official text -/
noncomputable def f_5814fce69f11 : Fault := { id := "5814fce69f11", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "ORS 137.180(4)", evidence := .inactive States.OR.Code.T137.«s137.180» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t291/s291-100-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_74b415bfc314 : Fault := { id := "74b415bfc314", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-100-0005», "1", some 0⟩, words := "137.550", evidence := .inactive States.OR.Code.T137.«s137.550» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t255/s255-062-0011/3: the provision cited is repealed or renumbered -/
noncomputable def f_8621535a3093 : Fault := { id := "8621535a3093", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-062-0011», "3", some 2⟩, words := "ORS 144.180", evidence := .inactive States.OR.Code.T144.«s144.180» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-100-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_aed1982fecd5 : Fault := { id := "aed1982fecd5", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-100-0005», "1", some 0⟩, words := "144.390", evidence := .inactive States.OR.Code.T144.«s144.390» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is repealed or renumbered -/
noncomputable def f_b804d2593491 : Fault := { id := "b804d2593491", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "ORS 144.640", evidence := .inactive States.OR.Code.T144.«s144.640» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t138/s138.694/4/a: Live references in ORS 138.694 cite ORS 151.460, which was repealed in 2001. -/
noncomputable def f_0cbf4335edbe : Fault := { id := "0cbf4335edbe", kind := .refToInactive, site := ⟨States.OR.Code.T138.«s138.694», "4/a", some 11⟩, words := "ORS 151.460", evidence := .inactive States.OR.Code.T151.«s151.460» "", note := "Live references in ORS 138.694 cite ORS 151.460, which was repealed in 2001." }
/-- /us/or/code/t138/s138.694/4/b: Live references in ORS 138.694 cite ORS 151.460, which was repealed in 2001. -/
noncomputable def f_03ad3191fdfb : Fault := { id := "03ad3191fdfb", kind := .refToInactive, site := ⟨States.OR.Code.T138.«s138.694», "4/b", some 12⟩, words := "ORS 151.460", evidence := .inactive States.OR.Code.T151.«s151.460» "", note := "Live references in ORS 138.694 cite ORS 151.460, which was repealed in 2001." }
/-- /us/or/admin/t635/s635-048-0015/5/h: the provision cited is repealed or renumbered -/
noncomputable def f_414217a5a2c7 : Fault := { id := "414217a5a2c7", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-048-0015», "5/h", some 12⟩, words := "ORS 163.483", evidence := .inactive States.OR.Code.T163.«s163.483» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-048-0020/6/h: the provision cited is repealed or renumbered -/
noncomputable def f_4d9f7b5b8e36 : Fault := { id := "4d9f7b5b8e36", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-048-0020», "6/h", some 13⟩, words := "ORS 163.483", evidence := .inactive States.OR.Code.T163.«s163.483» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-048-0015/5/i: the provision cited is repealed or renumbered -/
noncomputable def f_798564a2f828 : Fault := { id := "798564a2f828", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-048-0015», "5/i", some 13⟩, words := "ORS 163.485", evidence := .inactive States.OR.Code.T163.«s163.485» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-048-0020/6/i: the provision cited is repealed or renumbered -/
noncomputable def f_a5b3f29d73b9 : Fault := { id := "a5b3f29d73b9", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-048-0020», "6/i", some 14⟩, words := "ORS 163.485", evidence := .inactive States.OR.Code.T163.«s163.485» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t213/s213-005-0008/2/d: the provision cited is repealed or renumbered -/
noncomputable def f_2f526736d1a0 : Fault := { id := "2f526736d1a0", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-005-0008», "2/d", some 9⟩, words := "163.673", evidence := .inactive States.OR.Code.T163.«s163.673» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/vv: the provision cited is repealed or renumbered -/
noncomputable def f_48799982341d : Fault := { id := "48799982341d", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/vv", some 47⟩, words := "ORS 163.673", evidence := .inactive States.OR.Code.T163.«s163.673» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/ww: the provision cited is repealed or renumbered -/
noncomputable def f_879864cd9839 : Fault := { id := "879864cd9839", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/ww", some 48⟩, words := "ORS 163.675", evidence := .inactive States.OR.Code.T163.«s163.675» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t584/s584-050-0100/5/z: the provision cited is repealed or renumbered -/
noncomputable def f_775b802dbec7 : Fault := { id := "775b802dbec7", kind := .refToInactive, site := ⟨States.OR.Admin.T584.«s584-050-0100», "5/z", some 54⟩, words := "ORS 163.675", evidence := .inactive States.OR.Code.T163.«s163.675» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t213/s213-005-0008/2/d: the provision cited is repealed or renumbered -/
noncomputable def f_13defc7e9b67 : Fault := { id := "13defc7e9b67", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-005-0008», "2/d", some 9⟩, words := "163.677", evidence := .inactive States.OR.Code.T163.«s163.677» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t213/s213-005-0008/2/d: the provision cited is repealed or renumbered -/
noncomputable def f_d879848748ea : Fault := { id := "d879848748ea", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-005-0008», "2/d", some 9⟩, words := "163.680", evidence := .inactive States.OR.Code.T163.«s163.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-007-0041/2/qq: the provision cited is repealed or renumbered -/
noncomputable def f_5bd7d326e40f : Fault := { id := "5bd7d326e40f", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-007-0041», "2/qq", some 44⟩, words := "ORS 163.680", evidence := .inactive States.OR.Code.T163.«s163.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-007-0281/3/a/QQ: the provision cited is repealed or renumbered -/
noncomputable def f_0bcb06eb2769 : Fault := { id := "0bcb06eb2769", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-007-0281», "3/a/QQ", some 59⟩, words := "ORS 163.680", evidence := .inactive States.OR.Code.T163.«s163.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/ww/xx: the provision cited is repealed or renumbered -/
noncomputable def f_4b746a83db05 : Fault := { id := "4b746a83db05", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/ww/xx", some 49⟩, words := "ORS 163.680", evidence := .inactive States.OR.Code.T163.«s163.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t584/s584-050-0100/5/aa: the provision cited is repealed or renumbered -/
noncomputable def f_c439ca7c165d : Fault := { id := "c439ca7c165d", kind := .refToInactive, site := ⟨States.OR.Admin.T584.«s584-050-0100», "5/aa", some 55⟩, words := "ORS 163.680", evidence := .inactive States.OR.Code.T163.«s163.680» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/2/ccc: the provision cited is repealed or renumbered -/
noncomputable def f_fe659c08e469 : Fault := { id := "fe659c08e469", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "2/ccc", some 135⟩, words := "ORS 164.369", evidence := .inactive States.OR.Code.T164.«s164.369» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t213/s213-017-0006/50: the provision cited is not in the official text -/
noncomputable def f_83eb461ac955 : Fault := { id := "83eb461ac955", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-017-0006», "50", some 49⟩, words := "ORS 164.877(1)", evidence := .inactive States.OR.Code.T164.«s164.877» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-017-0004/21: the provision cited is not in the official text -/
noncomputable def f_556b454ac907 : Fault := { id := "556b454ac907", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-017-0004», "21", some 20⟩, words := "ORS 164.877(3)", evidence := .inactive States.OR.Code.T164.«s164.877» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t575/s575-007-0280/2/zzz: the provision cited is repealed or renumbered -/
noncomputable def f_969049f6904c : Fault := { id := "969049f6904c", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "2/zzz", some 158⟩, words := "ORS 166.115", evidence := .inactive States.OR.Code.T166.«s166.115» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t213/s213-003-0001/15: the provision cited is repealed or renumbered -/
noncomputable def f_8b0d29cc1367 : Fault := { id := "8b0d29cc1367", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-003-0001», "15", some 14⟩, words := "ORS 167.054", evidence := .inactive States.OR.Code.T167.«s167.054» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t584/s584-050-0100/5/nn: the provision cited is repealed or renumbered -/
noncomputable def f_8aacb9031d3c : Fault := { id := "8aacb9031d3c", kind := .refToInactive, site := ⟨States.OR.Admin.T584.«s584-050-0100», "5/nn", some 68⟩, words := "ORS 167.054", evidence := .inactive States.OR.Code.T167.«s167.054» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/zzz: the provision cited is repealed or renumbered -/
noncomputable def f_e09f75920410 : Fault := { id := "e09f75920410", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/zzz", some 77⟩, words := "ORS 167.065", evidence := .inactive States.OR.Code.T167.«s167.065» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-048-0015/5/k: the provision cited is repealed or renumbered -/
noncomputable def f_65b0ef1fa273 : Fault := { id := "65b0ef1fa273", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-048-0015», "5/k", some 15⟩, words := "ORS 167.065", evidence := .inactive States.OR.Code.T167.«s167.065» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-048-0020/6/k: the provision cited is repealed or renumbered -/
noncomputable def f_1dd9a3178d4a : Fault := { id := "1dd9a3178d4a", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-048-0020», "6/k", some 16⟩, words := "ORS 167.065", evidence := .inactive States.OR.Code.T167.«s167.065» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-072-0020/2: the provision cited is repealed or renumbered -/
noncomputable def f_bc912799ebe0 : Fault := { id := "bc912799ebe0", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0020», "2", some 1⟩, words := "ORS 167.065", evidence := .inactive States.OR.Code.T167.«s167.065» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t863/s863-005-0030/1/iiiii: the provision cited is repealed or renumbered -/
noncomputable def f_99ba31ed0ae1 : Fault := { id := "99ba31ed0ae1", kind := .refToInactive, site := ⟨States.OR.Admin.T863.«s863-005-0030», "1/iiiii", some 82⟩, words := "ORS 167.065", evidence := .inactive States.OR.Code.T167.«s167.065» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/zzz: the provision cited is repealed or renumbered -/
noncomputable def f_05e17892e174 : Fault := { id := "05e17892e174", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/zzz", some 77⟩, words := "ORS 167.070", evidence := .inactive States.OR.Code.T167.«s167.070» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-072-0020/2: the provision cited is repealed or renumbered -/
noncomputable def f_ab2f37738385 : Fault := { id := "ab2f37738385", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0020», "2", some 1⟩, words := "ORS 167.070", evidence := .inactive States.OR.Code.T167.«s167.070» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t863/s863-005-0030/1/vvvvv: the provision cited is repealed or renumbered -/
noncomputable def f_37f684d445c3 : Fault := { id := "37f684d445c3", kind := .refToInactive, site := ⟨States.OR.Admin.T863.«s863-005-0030», "1/vvvvv", some 83⟩, words := "ORS 167.070", evidence := .inactive States.OR.Code.T167.«s167.070» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/1/zzz: the provision cited is repealed or renumbered -/
noncomputable def f_b3e3af1cb8e0 : Fault := { id := "b3e3af1cb8e0", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "1/zzz", some 77⟩, words := "ORS 167.087", evidence := .inactive States.OR.Code.T167.«s167.087» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-412-0010/4/f: the provision cited is repealed or renumbered -/
noncomputable def f_35e11bcc6c5a : Fault := { id := "35e11bcc6c5a", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-412-0010», "4/f", some 9⟩, words := "ORS 171.551", evidence := .inactive States.OR.Code.T171.«s171.551» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-200-0090/3: the provision cited is repealed or renumbered -/
noncomputable def f_ea7fe0806708 : Fault := { id := "ea7fe0806708", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-200-0090», "3", some 4⟩, words := "ORS 174.106", evidence := .inactive States.OR.Code.T174.«s174.106» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t170/s170-130-0000: the provision cited is repealed or renumbered -/
noncomputable def f_49bf7ff1a95e : Fault := { id := "49bf7ff1a95e", kind := .refToInactive, site := ⟨States.OR.Admin.T170.«s170-130-0000», "", none⟩, words := "ORS 179.540–179.550", evidence := .inactive States.OR.Code.T179.«s179.540» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-012-0025/16: the provision cited is repealed or renumbered -/
noncomputable def f_897c4803361c : Fault := { id := "897c4803361c", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-012-0025», "16", some 86⟩, words := "ORS 179.650", evidence := .inactive States.OR.Code.T179.«s179.650» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is repealed or renumbered -/
noncomputable def f_d1d9dd5bafa3 : Fault := { id := "d1d9dd5bafa3", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "ORS 18.320", evidence := .inactive States.OR.Code.T18.«s18.320» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is repealed or renumbered -/
noncomputable def f_cdc3436060c5 : Fault := { id := "cdc3436060c5", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "ORS 18.350", evidence := .inactive States.OR.Code.T18.«s18.350» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is repealed or renumbered -/
noncomputable def f_1c9d139581d9 : Fault := { id := "1c9d139581d9", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "ORS 18.360", evidence := .inactive States.OR.Code.T18.«s18.360» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/10: the provision cited is repealed or renumbered -/
noncomputable def f_fe4edcfec987 : Fault := { id := "fe4edcfec987", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "10", some 22⟩, words := "ORS 18.410", evidence := .inactive States.OR.Code.T18.«s18.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is repealed or renumbered -/
noncomputable def f_3b8ed458785b : Fault := { id := "3b8ed458785b", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "ORS 18.410", evidence := .inactive States.OR.Code.T18.«s18.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t545/s545.502/3: ORS 18.582 was repealed; live reference to a repealed section. -/
noncomputable def f_32c8c0350e69 : Fault := { id := "32c8c0350e69", kind := .refToInactive, site := ⟨States.OR.Code.T545.«s545.502», "3", some 4⟩, words := "ORS 18.582 (2)", evidence := .inactive States.OR.Code.T18.«s18.582» "", note := "ORS 18.582 was repealed; live reference to a repealed section." }
/-- /us/or/admin/t851/s851-001-0122: the provision cited is not in the official text -/
noncomputable def f_3b146dfd8a7c : Fault := { id := "3b146dfd8a7c", kind := .refToInactive, site := ⟨States.OR.Admin.T851.«s851-001-0122», "", none⟩, words := "181.010(6)", evidence := .inactive States.OR.Code.T181.«s181.010» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t291/s291-039-0010/3: the provision cited is not in the official text -/
noncomputable def f_374d3e24bdef : Fault := { id := "374d3e24bdef", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-039-0010», "3", some 2⟩, words := "ORS 181.010(8)", evidence := .inactive States.OR.Code.T181.«s181.010» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-035-0005: the provision cited is repealed or renumbered -/
noncomputable def f_722199127f4c : Fault := { id := "722199127f4c", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-035-0005», "", none⟩, words := "ORS 181.080", evidence := .inactive States.OR.Code.T181.«s181.080» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-060-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_c5cbf0681b67 : Fault := { id := "c5cbf0681b67", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-060-0005», "1", some 0⟩, words := "181.085", evidence := .inactive States.OR.Code.T181.«s181.085» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-060-0005: the provision cited is not in the official text -/
noncomputable def f_d6fd939b3ff6 : Fault := { id := "d6fd939b3ff6", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-060-0005», "", none⟩, words := "181.085(1)(e)", evidence := .inactive States.OR.Code.T181.«s181.085» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-060-0010: the provision cited is not in the official text -/
noncomputable def f_17096276940f : Fault := { id := "17096276940f", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-060-0010», "", none⟩, words := "181.085(1)(e)", evidence := .inactive States.OR.Code.T181.«s181.085» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-060-0015: the provision cited is not in the official text -/
noncomputable def f_0e701dfe1f96 : Fault := { id := "0e701dfe1f96", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-060-0015», "", none⟩, words := "181.085(1)(e)", evidence := .inactive States.OR.Code.T181.«s181.085» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-080-0005: the provision cited is repealed or renumbered -/
noncomputable def f_cdf9ba54280a : Fault := { id := "cdf9ba54280a", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-080-0005», "", none⟩, words := "ORS 181.280", evidence := .inactive States.OR.Code.T181.«s181.280» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-080-0025/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_d85deec92bf0 : Fault := { id := "d85deec92bf0", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-080-0025», "3/c", some 14⟩, words := "ORS 181.280", evidence := .inactive States.OR.Code.T181.«s181.280» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-050-0040/1: the provision cited is repealed or renumbered -/
noncomputable def f_4039fc645022 : Fault := { id := "4039fc645022", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-050-0040», "1", some 0⟩, words := "ORS 181.440", evidence := .inactive States.OR.Code.T181.«s181.440» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-018-0110/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_ece9e9ee2f6e : Fault := { id := "ece9e9ee2f6e", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-018-0110», "3/b", some 4⟩, words := "ORS 181.533 through 181.575", evidence := .inactive States.OR.Code.T181.«s181.533» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-019-0110/1/c: the provision cited is repealed or renumbered -/
noncomputable def f_60973f178ca9 : Fault := { id := "60973f178ca9", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-019-0110», "1/c", some 3⟩, words := "ORS 181.533 through 181.575", evidence := .inactive States.OR.Code.T181.«s181.533» "", note := "the provision cited is repealed or renumbered" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_R7881ce5ae89c, f_95025132d252, f_ab7be4b267a4, f_abda9beaa85e, f_055cd76b108f, f_266c832e6a79, f_a6d896eaaf64, f_f0fe99a6a865, f_3b8b343de050, f_e5f8ee489ec6].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_757bd2a4fe9e, f_03d9af9dfced, f_1c7f1413b6ce, f_adb73ce24352, f_ae072d04d51c, f_8fc92ffb1064, f_84601857d8ad, f_88f010ea6a94, f_4a87f30faa29, f_e2ddef350895].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_ae771b548a0b, f_79d853027781, f_888670ce6f29, f_9a985d46e72a, f_4f84edb0a7e2, f_198117f66c2d, f_f349c76d81ad, f_404a47336104, f_468baf3a8fdb, f_4b0099db7c69].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_c6d175beb795, f_fe755be8dc49, f_87c4b7224db9, f_ca7cf35e8577, f_5d73a19fd8b0, f_f5fb2560fe0d, f_9f43e51813b7, f_f3a2fe5da8db, f_008ec76cd1fe, f_9e3e69359607].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_64fd89c6bbbc, f_f44423fd9c2c, f_5814fce69f11, f_74b415bfc314, f_8621535a3093, f_aed1982fecd5, f_b804d2593491, f_0cbf4335edbe, f_03ad3191fdfb, f_414217a5a2c7].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_4d9f7b5b8e36, f_798564a2f828, f_a5b3f29d73b9, f_2f526736d1a0, f_48799982341d, f_879864cd9839, f_775b802dbec7, f_13defc7e9b67, f_d879848748ea, f_5bd7d326e40f].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_0bcb06eb2769, f_4b746a83db05, f_c439ca7c165d, f_fe659c08e469, f_83eb461ac955, f_556b454ac907, f_969049f6904c, f_8b0d29cc1367, f_8aacb9031d3c, f_e09f75920410].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_65b0ef1fa273, f_1dd9a3178d4a, f_bc912799ebe0, f_99ba31ed0ae1, f_05e17892e174, f_ab2f37738385, f_37f684d445c3, f_b3e3af1cb8e0, f_35e11bcc6c5a, f_ea7fe0806708].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_49bf7ff1a95e, f_897c4803361c, f_d1d9dd5bafa3, f_cdc3436060c5, f_1c9d139581d9, f_fe4edcfec987, f_3b8ed458785b, f_32c8c0350e69, f_3b146dfd8a7c, f_374d3e24bdef].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_722199127f4c, f_c5cbf0681b67, f_d6fd939b3ff6, f_17096276940f, f_0e701dfe1f96, f_cdf9ba54280a, f_d85deec92bf0, f_4039fc645022, f_ece9e9ee2f6e, f_60973f178ca9].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_R7881ce5ae89c, f_95025132d252, f_ab7be4b267a4, f_abda9beaa85e, f_055cd76b108f, f_266c832e6a79, f_a6d896eaaf64, f_f0fe99a6a865, f_3b8b343de050, f_e5f8ee489ec6, f_757bd2a4fe9e, f_03d9af9dfced, f_1c7f1413b6ce, f_adb73ce24352, f_ae072d04d51c, f_8fc92ffb1064, f_84601857d8ad, f_88f010ea6a94, f_4a87f30faa29, f_e2ddef350895, f_ae771b548a0b, f_79d853027781, f_888670ce6f29, f_9a985d46e72a, f_4f84edb0a7e2, f_198117f66c2d, f_f349c76d81ad, f_404a47336104, f_468baf3a8fdb, f_4b0099db7c69, f_c6d175beb795, f_fe755be8dc49, f_87c4b7224db9, f_ca7cf35e8577, f_5d73a19fd8b0, f_f5fb2560fe0d, f_9f43e51813b7, f_f3a2fe5da8db, f_008ec76cd1fe, f_9e3e69359607, f_64fd89c6bbbc, f_f44423fd9c2c, f_5814fce69f11, f_74b415bfc314, f_8621535a3093, f_aed1982fecd5, f_b804d2593491, f_0cbf4335edbe, f_03ad3191fdfb, f_414217a5a2c7, f_4d9f7b5b8e36, f_798564a2f828, f_a5b3f29d73b9, f_2f526736d1a0, f_48799982341d, f_879864cd9839, f_775b802dbec7, f_13defc7e9b67, f_d879848748ea, f_5bd7d326e40f, f_0bcb06eb2769, f_4b746a83db05, f_c439ca7c165d, f_fe659c08e469, f_83eb461ac955, f_556b454ac907, f_969049f6904c, f_8b0d29cc1367, f_8aacb9031d3c, f_e09f75920410, f_65b0ef1fa273, f_1dd9a3178d4a, f_bc912799ebe0, f_99ba31ed0ae1, f_05e17892e174, f_ab2f37738385, f_37f684d445c3, f_b3e3af1cb8e0, f_35e11bcc6c5a, f_ea7fe0806708, f_49bf7ff1a95e, f_897c4803361c, f_d1d9dd5bafa3, f_cdc3436060c5, f_1c9d139581d9, f_fe4edcfec987, f_3b8ed458785b, f_32c8c0350e69, f_3b146dfd8a7c, f_374d3e24bdef, f_722199127f4c, f_c5cbf0681b67, f_d6fd939b3ff6, f_17096276940f, f_0e701dfe1f96, f_cdf9ba54280a, f_d85deec92bf0, f_4039fc645022, f_ece9e9ee2f6e, f_60973f178ca9]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_95025132d252, f_ab7be4b267a4, f_abda9beaa85e, f_055cd76b108f, f_266c832e6a79, f_a6d896eaaf64, f_f0fe99a6a865, f_3b8b343de050, f_e5f8ee489ec6, f_757bd2a4fe9e, f_03d9af9dfced, f_1c7f1413b6ce, f_adb73ce24352, f_ae072d04d51c, f_8fc92ffb1064, f_84601857d8ad, f_88f010ea6a94, f_4a87f30faa29, f_e2ddef350895, f_ae771b548a0b, f_79d853027781, f_888670ce6f29, f_9a985d46e72a, f_4f84edb0a7e2, f_198117f66c2d, f_f349c76d81ad, f_404a47336104, f_468baf3a8fdb, f_4b0099db7c69, f_c6d175beb795, f_fe755be8dc49, f_87c4b7224db9, f_ca7cf35e8577, f_5d73a19fd8b0, f_f5fb2560fe0d, f_9f43e51813b7, f_f3a2fe5da8db, f_008ec76cd1fe, f_9e3e69359607, f_64fd89c6bbbc, f_f44423fd9c2c, f_5814fce69f11, f_74b415bfc314, f_8621535a3093, f_aed1982fecd5, f_b804d2593491, f_0cbf4335edbe, f_03ad3191fdfb, f_414217a5a2c7, f_4d9f7b5b8e36, f_798564a2f828, f_a5b3f29d73b9, f_2f526736d1a0, f_48799982341d, f_879864cd9839, f_775b802dbec7, f_13defc7e9b67, f_d879848748ea, f_5bd7d326e40f, f_0bcb06eb2769, f_4b746a83db05, f_c439ca7c165d, f_fe659c08e469, f_83eb461ac955, f_556b454ac907, f_969049f6904c, f_8b0d29cc1367, f_8aacb9031d3c, f_e09f75920410, f_65b0ef1fa273, f_1dd9a3178d4a, f_bc912799ebe0, f_99ba31ed0ae1, f_05e17892e174, f_ab2f37738385, f_37f684d445c3, f_b3e3af1cb8e0, f_35e11bcc6c5a, f_ea7fe0806708, f_49bf7ff1a95e, f_897c4803361c, f_d1d9dd5bafa3, f_cdc3436060c5, f_1c9d139581d9, f_fe4edcfec987, f_3b8ed458785b, f_32c8c0350e69, f_3b146dfd8a7c, f_374d3e24bdef, f_722199127f4c, f_c5cbf0681b67, f_d6fd939b3ff6, f_17096276940f, f_0e701dfe1f96, f_cdf9ba54280a, f_d85deec92bf0, f_4039fc645022, f_ece9e9ee2f6e, f_60973f178ca9].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F0
