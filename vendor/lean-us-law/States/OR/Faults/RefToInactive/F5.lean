import UsLaw.Kernel.Fault
import States.OR.Admin.T123.S0
import States.OR.Admin.T123.S1
import States.OR.Admin.T125.S0
import States.OR.Admin.T137.S0
import States.OR.Admin.T141.S1
import States.OR.Admin.T150.S0
import States.OR.Admin.T150.S1
import States.OR.Admin.T160.S0
import States.OR.Admin.T166.S0
import States.OR.Admin.T255.S0
import States.OR.Admin.T291.S0
import States.OR.Admin.T309.S0
import States.OR.Admin.T333.S0
import States.OR.Admin.T333.S1
import States.OR.Admin.T333.S2
import States.OR.Admin.T340.S1
import States.OR.Admin.T340.S2
import States.OR.Admin.T340.S3
import States.OR.Admin.T410.S0
import States.OR.Admin.T410.S1
import States.OR.Admin.T411.S1
import States.OR.Admin.T415.S0
import States.OR.Admin.T581.S2
import States.OR.Admin.T582.S0
import States.OR.Admin.T589.S0
import States.OR.Admin.T603.S2
import States.OR.Admin.T603.S5
import States.OR.Admin.T629.S0
import States.OR.Admin.T635.S0
import States.OR.Admin.T660.S0
import States.OR.Admin.T690.S0
import States.OR.Admin.T695.S0
import States.OR.Admin.T734.S0
import States.OR.Admin.T741.S0
import States.OR.Admin.T818.S0
import States.OR.Admin.T836.S1
import States.OR.Admin.T839.S0
import States.OR.Admin.T845.S0
import States.OR.Admin.T845.S1
import States.OR.Admin.T852.S0
import States.OR.Admin.T859.S0
import States.OR.Admin.T860.S0
import States.OR.Admin.T860.S1
import States.OR.Admin.T863.S0
import States.OR.Code.T192.S0
import States.OR.Code.T194.S0

namespace States.OR.Faults.RefToInactive.F5
open UsLaw

/-- /us/or/admin/t123/s123-200-2000/5: the provision cited is repealed or renumbered -/
noncomputable def f_1e96600b70ed : Fault := { id := "1e96600b70ed", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-200-2000», "5", some 10⟩, words := "192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-085-0770/2: the provision cited is repealed or renumbered -/
noncomputable def f_aba5b098ef70 : Fault := { id := "aba5b098ef70", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-085-0770», "2", some 7⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-192-0500/5: the provision cited is repealed or renumbered -/
noncomputable def f_855d345aaadf : Fault := { id := "855d345aaadf", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-192-0500», "5", some 18⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-308-0480/5: the provision cited is repealed or renumbered -/
noncomputable def f_3229ba19e5de : Fault := { id := "3229ba19e5de", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-308-0480», "5", some 21⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-047-0140/l/2: the provision cited is repealed or renumbered -/
noncomputable def f_89d30ef606cb : Fault := { id := "89d30ef606cb", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-047-0140», "l/2", some 1⟩, words := "192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-031-0010/6/c: the provision cited is repealed or renumbered -/
noncomputable def f_9c803b31d528 : Fault := { id := "9c803b31d528", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-031-0010», "6/c", some 36⟩, words := "192.501 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-008-1820/3: the provision cited is repealed or renumbered -/
noncomputable def f_d45506f9cbad : Fault := { id := "d45506f9cbad", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-008-1820», "3", some 9⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-016-3070/2: the provision cited is repealed or renumbered -/
noncomputable def f_db4bb2555a35 : Fault := { id := "db4bb2555a35", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-016-3070», "2", some 1⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-016-3070/3: the provision cited is repealed or renumbered -/
noncomputable def f_91cb40ef465d : Fault := { id := "91cb40ef465d", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-016-3070», "3", some 2⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0078/3: the provision cited is repealed or renumbered -/
noncomputable def f_e42acc4a0cb9 : Fault := { id := "e42acc4a0cb9", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0078», "3", some 7⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0100/6: the provision cited is repealed or renumbered -/
noncomputable def f_82ce8633377a : Fault := { id := "82ce8633377a", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0100», "6", some 11⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0110/2/d: the provision cited is repealed or renumbered -/
noncomputable def f_4c6e141bbb56 : Fault := { id := "4c6e141bbb56", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0110», "2/d", some 10⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-142-0120/4: the provision cited is repealed or renumbered -/
noncomputable def f_28c0ab2e6b66 : Fault := { id := "28c0ab2e6b66", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-142-0120», "4", some 5⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-042-0050/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_3421914e016f : Fault := { id := "3421914e016f", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-042-0050», "3/a", some 3⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-025-0031/1/h: the provision cited is repealed or renumbered -/
noncomputable def f_25e90bf2bd50 : Fault := { id := "25e90bf2bd50", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-025-0031», "1/h", some 8⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-001-0301: the provision cited is repealed or renumbered -/
noncomputable def f_c7e4b6a6a9cc : Fault := { id := "c7e4b6a6a9cc", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-001-0301», "", none⟩, words := "ORS 192.501 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-003-0140/1: the provision cited is repealed or renumbered -/
noncomputable def f_20ea438d6015 : Fault := { id := "20ea438d6015", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-003-0140», "1", some 0⟩, words := "ORS 192.501 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t695/s695-003-0020/1: the provision cited is repealed or renumbered -/
noncomputable def f_3ce5e2c19cae : Fault := { id := "3ce5e2c19cae", kind := .refToInactive, site := ⟨States.OR.Admin.T695.«s695-003-0020», "1", some 0⟩, words := "ORS 192.501 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t741/s741-510-0027/2: the provision cited is repealed or renumbered -/
noncomputable def f_8c8963286f62 : Fault := { id := "8c8963286f62", kind := .refToInactive, site := ⟨States.OR.Admin.T741.«s741-510-0027», "2", some 1⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-010-0040/2/b/B: the provision cited is repealed or renumbered -/
noncomputable def f_c0d5d7ddb294 : Fault := { id := "c0d5d7ddb294", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-010-0040», "2/b/B", some 5⟩, words := "ORS 192.501 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t839/s839-010-0050/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_4b9f97138ee8 : Fault := { id := "4b9f97138ee8", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-010-0050», "3/b", some 6⟩, words := "ORS 192.501 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t845/s845-025-1310/6: the provision cited is repealed or renumbered -/
noncomputable def f_91d5772966cb : Fault := { id := "91d5772966cb", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-025-1310», "6", some 30⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t845/s845-025-3290/3: the provision cited is repealed or renumbered -/
noncomputable def f_a86335537942 : Fault := { id := "a86335537942", kind := .refToInactive, site := ⟨States.OR.Admin.T845.«s845-025-3290», "3", some 6⟩, words := "ORS 192.501", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t859/s859-200-0045/5: the provision cited is repealed or renumbered -/
noncomputable def f_17940605a154 : Fault := { id := "17940605a154", kind := .refToInactive, site := ⟨States.OR.Admin.T859.«s859-200-0045», "5", some 4⟩, words := "ORS 192.501 through ORS 192.505", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t166/s166-450-0005/16: the provision cited is not in the official text -/
noncomputable def f_3d114644da88 : Fault := { id := "3d114644da88", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0005», "16", some 15⟩, words := "ORS 192.501(1)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0015/1: the provision cited is not in the official text -/
noncomputable def f_df121cef3ae1 : Fault := { id := "df121cef3ae1", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0015», "1", some 0⟩, words := "ORS 192.501(1)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0080/4: the provision cited is not in the official text -/
noncomputable def f_fa4c508f7723 : Fault := { id := "fa4c508f7723", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0080», "4", some 3⟩, words := "ORS 192.501(10)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-023-0110/5: the provision cited is not in the official text -/
noncomputable def f_fe47c3ccf579 : Fault := { id := "fe47c3ccf579", kind := .refToInactive, site := ⟨States.OR.Admin.T660.«s660-023-0110», "5", some 14⟩, words := "ORS 192.501(13)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-192-0500/2/g: the provision cited is not in the official text -/
noncomputable def f_22d5832eff44 : Fault := { id := "22d5832eff44", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-192-0500», "2/g", some 8⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0480/1/d: the provision cited is not in the official text -/
noncomputable def f_31b61f388046 : Fault := { id := "31b61f388046", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-308-0480», "1/d", some 4⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-0480/4/a: the provision cited is not in the official text -/
noncomputable def f_d6b18169aa1b : Fault := { id := "d6b18169aa1b", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-308-0480», "4/a", some 19⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-090-0420/1/a: the provision cited is not in the official text -/
noncomputable def f_bafe4bdb1e06 : Fault := { id := "bafe4bdb1e06", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-090-0420», "1/a", some 1⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-141-0180/8: the provision cited is not in the official text -/
noncomputable def f_d03fa81e1900 : Fault := { id := "d03fa81e1900", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-141-0180», "8", some 19⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-110-0300/4: the provision cited is not in the official text -/
noncomputable def f_bdbdccf6ed1a : Fault := { id := "bdbdccf6ed1a", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-110-0300», "4", some 16⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t734/s734-010-0400/8/b: the provision cited is not in the official text -/
noncomputable def f_980eb134dc30 : Fault := { id := "980eb134dc30", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-010-0400», "8/b", some 28⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-053-0014/6: the provision cited is not in the official text -/
noncomputable def f_3cd7a619ddbd : Fault := { id := "3cd7a619ddbd", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-053-0014», "6", some 11⟩, words := "ORS 192.501(2)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t581/s581-021-0270: the provision cited is not in the official text -/
noncomputable def f_9fa4ac8f7985 : Fault := { id := "9fa4ac8f7985", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0270», "", none⟩, words := "192.501(4)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t589/s589-004-0250: the provision cited is not in the official text -/
noncomputable def f_25091021c4df : Fault := { id := "25091021c4df", kind := .refToInactive, site := ⟨States.OR.Admin.T589.«s589-004-0250», "", none⟩, words := "192.501(4)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t589/s589-004-0250/4: the provision cited is not in the official text -/
noncomputable def f_34bffd8a0441 : Fault := { id := "34bffd8a0441", kind := .refToInactive, site := ⟨States.OR.Admin.T589.«s589-004-0250», "4", some 3⟩, words := "ORS 192.501(4)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t410/s410-050-0720/1: the provision cited is not in the official text -/
noncomputable def f_cd785f175e5b : Fault := { id := "cd785f175e5b", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-050-0720», "1", some 0⟩, words := "ORS 192.501(5)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t411/s411-069-0020/1: the provision cited is not in the official text -/
noncomputable def f_eac038cc62ad : Fault := { id := "eac038cc62ad", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-069-0020», "1", some 0⟩, words := "ORS 192.501(5)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-003-0080: the provision cited is not in the official text -/
noncomputable def f_b93a791c88f0 : Fault := { id := "b93a791c88f0", kind := .refToInactive, site := ⟨States.OR.Admin.T839.«s839-003-0080», "", none⟩, words := "192.501(8)", evidence := .inactive States.OR.Code.T192.«s192.501» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-200-2000/5: the provision cited is repealed or renumbered -/
noncomputable def f_ab6f7aa4a42c : Fault := { id := "ab6f7aa4a42c", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-200-2000», "5", some 10⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-085-0770/2: the provision cited is repealed or renumbered -/
noncomputable def f_1cbe10e9b120 : Fault := { id := "1cbe10e9b120", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-085-0770», "2", some 7⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-192-0500/5: the provision cited is repealed or renumbered -/
noncomputable def f_6cc7723530b2 : Fault := { id := "6cc7723530b2", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-192-0500», "5", some 18⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-047-0140/l/2: the provision cited is repealed or renumbered -/
noncomputable def f_2e39cce40ed9 : Fault := { id := "2e39cce40ed9", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-047-0140», "l/2", some 1⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-032-0870/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_864bb98dd379 : Fault := { id := "864bb98dd379", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-032-0870», "3/a", some 3⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-032-0870/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_08a3e682815c : Fault := { id := "08a3e682815c", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-032-0870», "3/a", some 3⟩, words := "ORS 192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0078/3: the provision cited is repealed or renumbered -/
noncomputable def f_d4d7e8b52feb : Fault := { id := "d4d7e8b52feb", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0078», "3", some 7⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0100/6: the provision cited is repealed or renumbered -/
noncomputable def f_f4f0426b36ed : Fault := { id := "f4f0426b36ed", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0100», "6", some 11⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0110/2/d: the provision cited is repealed or renumbered -/
noncomputable def f_6c91a9baa538 : Fault := { id := "6c91a9baa538", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0110», "2/d", some 10⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-042-0050/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_57b6b605c9fb : Fault := { id := "57b6b605c9fb", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-042-0050», "3/a", some 3⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t629/s629-025-0031/1/h: the provision cited is repealed or renumbered -/
noncomputable def f_62c05e6c7462 : Fault := { id := "62c05e6c7462", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-025-0031», "1/h", some 8⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t741/s741-065-0020: the provision cited is repealed or renumbered -/
noncomputable def f_42a84431240f : Fault := { id := "42a84431240f", kind := .refToInactive, site := ⟨States.OR.Admin.T741.«s741-065-0020», "", none⟩, words := "ORS 192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t741/s741-510-0027/2: the provision cited is repealed or renumbered -/
noncomputable def f_46ae84c7a1eb : Fault := { id := "46ae84c7a1eb", kind := .refToInactive, site := ⟨States.OR.Admin.T741.«s741-510-0027», "2", some 1⟩, words := "192.502", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-005-0010/2: the provision cited is not in the official text -/
noncomputable def f_78a68b890e38 : Fault := { id := "78a68b890e38", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-005-0010», "2", some 1⟩, words := "ORS 192.502(16)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-016-0060: the provision cited is not in the official text -/
noncomputable def f_ab56a611807b : Fault := { id := "ab56a611807b", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-016-0060», "", none⟩, words := "ORS 192.502(17)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-016-0060: the provision cited is not in the official text -/
noncomputable def f_2f71ea8ddbd2 : Fault := { id := "2f71ea8ddbd2", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-016-0060», "", none⟩, words := "192.502(17)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0005/16: the provision cited is not in the official text -/
noncomputable def f_4e0e6afe748e : Fault := { id := "4e0e6afe748e", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0005», "16", some 15⟩, words := "192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0015/1: the provision cited is not in the official text -/
noncomputable def f_389907c49a23 : Fault := { id := "389907c49a23", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0015», "1", some 0⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0015/7: the provision cited is not in the official text -/
noncomputable def f_6b46be5c9ebf : Fault := { id := "6b46be5c9ebf", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0015», "7", some 6⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0055/1: the provision cited is not in the official text -/
noncomputable def f_9fb7ddb972b4 : Fault := { id := "9fb7ddb972b4", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0055», "1", some 0⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0055/5: the provision cited is not in the official text -/
noncomputable def f_da7226a3c291 : Fault := { id := "da7226a3c291", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0055», "5", some 4⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0075/7: the provision cited is not in the official text -/
noncomputable def f_6cc43d6ba98c : Fault := { id := "6cc43d6ba98c", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0075», "7", some 6⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0090/11: the provision cited is not in the official text -/
noncomputable def f_2e5a63644cd9 : Fault := { id := "2e5a63644cd9", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0090», "11", some 10⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0090/12: the provision cited is not in the official text -/
noncomputable def f_4bbd901c6c0d : Fault := { id := "4bbd901c6c0d", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0090», "12", some 11⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0090/6: the provision cited is not in the official text -/
noncomputable def f_e83521366a3f : Fault := { id := "e83521366a3f", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0090», "6", some 5⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0090/7: the provision cited is not in the official text -/
noncomputable def f_575f827466af : Fault := { id := "575f827466af", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0090», "7", some 6⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0090/8: the provision cited is not in the official text -/
noncomputable def f_c9fe808f15d5 : Fault := { id := "c9fe808f15d5", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0090», "8", some 7⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0120/1: the provision cited is not in the official text -/
noncomputable def f_27ab5845dbec : Fault := { id := "27ab5845dbec", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0120», "1", some 0⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0120/2: the provision cited is not in the official text -/
noncomputable def f_5c9d239e1ca9 : Fault := { id := "5c9d239e1ca9", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0120», "2", some 1⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0120/4: the provision cited is not in the official text -/
noncomputable def f_03c38df50780 : Fault := { id := "03c38df50780", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0120», "4", some 3⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0125/10: the provision cited is not in the official text -/
noncomputable def f_82ab6ad2a88d : Fault := { id := "82ab6ad2a88d", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0125», "10", some 9⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0125/7: the provision cited is not in the official text -/
noncomputable def f_664de1a3f3dd : Fault := { id := "664de1a3f3dd", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-450-0125», "7", some 6⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t818/s818-012-0015/2: the provision cited is not in the official text -/
noncomputable def f_01c64630a08d : Fault := { id := "01c64630a08d", kind := .refToInactive, site := ⟨States.OR.Admin.T818.«s818-012-0015», "2", some 6⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-032-0070/3: the provision cited is not in the official text -/
noncomputable def f_b098071cc7b0 : Fault := { id := "b098071cc7b0", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-032-0070», "3", some 15⟩, words := "ORS 192.502(2)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-400-0035/3: the provision cited is not in the official text -/
noncomputable def f_5107f93d419a : Fault := { id := "5107f93d419a", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-400-0035», "3", some 7⟩, words := "ORS 192.502(21)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-030-0040: the provision cited is not in the official text -/
noncomputable def f_791b9fdce7fe : Fault := { id := "791b9fdce7fe", kind := .refToInactive, site := ⟨States.OR.Admin.T255.«s255-030-0040», "", none⟩, words := "192.502(4)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-001-0350/6: the provision cited is not in the official text -/
noncomputable def f_1a04b506e778 : Fault := { id := "1a04b506e778", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-001-0350», "6", some 5⟩, words := "ORS 192.502(4)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t582/s582-030-0005/13: the provision cited is not in the official text -/
noncomputable def f_e45770a51614 : Fault := { id := "e45770a51614", kind := .refToInactive, site := ⟨States.OR.Admin.T582.«s582-030-0005», "13", some 12⟩, words := "ORS 192.502(8)", evidence := .inactive States.OR.Code.T192.«s192.502» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-200-2000/5: the provision cited is repealed or renumbered -/
noncomputable def f_929e75e99017 : Fault := { id := "929e75e99017", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-200-2000», "5", some 10⟩, words := "192.505", evidence := .inactive States.OR.Code.T192.«s192.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-047-0140/l/2: the provision cited is repealed or renumbered -/
noncomputable def f_c40790449def : Fault := { id := "c40790449def", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-047-0140», "l/2", some 1⟩, words := "192.505", evidence := .inactive States.OR.Code.T192.«s192.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-018-0110/3/f: the provision cited is repealed or renumbered -/
noncomputable def f_a0610a683e62 : Fault := { id := "a0610a683e62", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-018-0110», "3/f", some 8⟩, words := "192.518 through 192.530", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-019-0110/1/g: the provision cited is repealed or renumbered -/
noncomputable def f_9d2cf0346f65 : Fault := { id := "9d2cf0346f65", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-019-0110», "1/g", some 7⟩, words := "192.518 through 192.530", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-025-0100/7: the provision cited is repealed or renumbered -/
noncomputable def f_ca2f2a173b0e : Fault := { id := "ca2f2a173b0e", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-025-0100», "7", some 8⟩, words := "ORS 192.518 to 192.524", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-138-0060/7/f: the provision cited is repealed or renumbered -/
noncomputable def f_5ba7adca98cb : Fault := { id := "5ba7adca98cb", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-138-0060», "7/f", some 18⟩, words := "ORS 192.518–192.524", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-050-0115/3/g: the provision cited is repealed or renumbered -/
noncomputable def f_8d5a5b45d09e : Fault := { id := "8d5a5b45d09e", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-050-0115», "3/g", some 9⟩, words := "192.518 through 192.530", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-054-0479/2/b/B: the provision cited is repealed or renumbered -/
noncomputable def f_c9c63210992b : Fault := { id := "c9c63210992b", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-054-0479», "2/b/B", some 8⟩, words := "192.518 through 192.530", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-065-0055/8/b: the provision cited is repealed or renumbered -/
noncomputable def f_ee5155026958 : Fault := { id := "ee5155026958", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-065-0055», "8/b", some 15⟩, words := "ORS 192.518–192.524", evidence := .inactive States.OR.Code.T192.«s192.518» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-055-0105/9: the provision cited is repealed or renumbered -/
noncomputable def f_cf5298964f2f : Fault := { id := "cf5298964f2f", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-055-0105», "9", some 12⟩, words := "ORS 192.519", evidence := .inactive States.OR.Code.T192.«s192.519» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-025-0100/20: the provision cited is not in the official text -/
noncomputable def f_d458d31cee51 : Fault := { id := "d458d31cee51", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-025-0100», "20", some 48⟩, words := "ORS 192.519(5)", evidence := .inactive States.OR.Code.T192.«s192.519» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t852/s852-010-0051/9: the provision cited is repealed or renumbered -/
noncomputable def f_34ef1935f6a0 : Fault := { id := "34ef1935f6a0", kind := .refToInactive, site := ⟨States.OR.Admin.T852.«s852-010-0051», "9", some 8⟩, words := "ORS 192.521", evidence := .inactive States.OR.Code.T192.«s192.521» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-026-0055/1: the provision cited is repealed or renumbered -/
noncomputable def f_f0f128ede8a3 : Fault := { id := "f0f128ede8a3", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-026-0055», "1", some 0⟩, words := "192.710", evidence := .inactive States.OR.Code.T192.«s192.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-026-1050/1: the provision cited is repealed or renumbered -/
noncomputable def f_2b1b5baa375d : Fault := { id := "2b1b5baa375d", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-026-1050», "1", some 0⟩, words := "192.710", evidence := .inactive States.OR.Code.T192.«s192.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t863/s863-050-0115/1: the provision cited is repealed or renumbered -/
noncomputable def f_b450f1a2db86 : Fault := { id := "b450f1a2db86", kind := .refToInactive, site := ⟨States.OR.Admin.T863.«s863-050-0115», "1", some 0⟩, words := "ORS 192.825 to 192.855", evidence := .inactive States.OR.Code.T192.«s192.825» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-026-0055/1: the provision cited is repealed or renumbered -/
noncomputable def f_de3df64fd4a8 : Fault := { id := "de3df64fd4a8", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-026-0055», "1", some 0⟩, words := "192.990", evidence := .inactive States.OR.Code.T192.«s192.990» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-026-1050/1: the provision cited is repealed or renumbered -/
noncomputable def f_cdf8b23ac5ca : Fault := { id := "cdf8b23ac5ca", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-026-1050», "1", some 0⟩, words := "192.990", evidence := .inactive States.OR.Code.T192.«s192.990» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-020-0600/1: the provision cited is repealed or renumbered -/
noncomputable def f_f9c26c933bab : Fault := { id := "f9c26c933bab", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-020-0600», "1", some 0⟩, words := "ORS 194.005 to 194.200", evidence := .inactive States.OR.Code.T194.«s194.005» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-100-0230/5: the provision cited is repealed or renumbered -/
noncomputable def f_59568d441310 : Fault := { id := "59568d441310", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-100-0230», "5", some 4⟩, words := "ORS 194.090", evidence := .inactive States.OR.Code.T194.«s194.090» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-020-0600/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_91562f2aaa7d : Fault := { id := "91562f2aaa7d", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-020-0600», "3/b", some 4⟩, words := "ORS 194.164", evidence := .inactive States.OR.Code.T194.«s194.164» "", note := "the provision cited is repealed or renumbered" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_1e96600b70ed, f_aba5b098ef70, f_855d345aaadf, f_3229ba19e5de, f_89d30ef606cb, f_9c803b31d528, f_d45506f9cbad, f_db4bb2555a35, f_91cb40ef465d, f_e42acc4a0cb9].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_82ce8633377a, f_4c6e141bbb56, f_28c0ab2e6b66, f_3421914e016f, f_25e90bf2bd50, f_c7e4b6a6a9cc, f_20ea438d6015, f_3ce5e2c19cae, f_8c8963286f62, f_c0d5d7ddb294].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_4b9f97138ee8, f_91d5772966cb, f_a86335537942, f_17940605a154, f_3d114644da88, f_df121cef3ae1, f_fa4c508f7723, f_fe47c3ccf579, f_22d5832eff44, f_31b61f388046].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_d6b18169aa1b, f_bafe4bdb1e06, f_d03fa81e1900, f_bdbdccf6ed1a, f_980eb134dc30, f_3cd7a619ddbd, f_9fa4ac8f7985, f_25091021c4df, f_34bffd8a0441, f_cd785f175e5b].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_eac038cc62ad, f_b93a791c88f0, f_ab6f7aa4a42c, f_1cbe10e9b120, f_6cc7723530b2, f_2e39cce40ed9, f_864bb98dd379, f_08a3e682815c, f_d4d7e8b52feb, f_f4f0426b36ed].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_6c91a9baa538, f_57b6b605c9fb, f_62c05e6c7462, f_42a84431240f, f_46ae84c7a1eb, f_78a68b890e38, f_ab56a611807b, f_2f71ea8ddbd2, f_4e0e6afe748e, f_389907c49a23].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_6b46be5c9ebf, f_9fb7ddb972b4, f_da7226a3c291, f_6cc43d6ba98c, f_2e5a63644cd9, f_4bbd901c6c0d, f_e83521366a3f, f_575f827466af, f_c9fe808f15d5, f_27ab5845dbec].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_5c9d239e1ca9, f_03c38df50780, f_82ab6ad2a88d, f_664de1a3f3dd, f_01c64630a08d, f_b098071cc7b0, f_5107f93d419a, f_791b9fdce7fe, f_1a04b506e778, f_e45770a51614].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_929e75e99017, f_c40790449def, f_a0610a683e62, f_9d2cf0346f65, f_ca2f2a173b0e, f_5ba7adca98cb, f_8d5a5b45d09e, f_c9c63210992b, f_ee5155026958, f_cf5298964f2f].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_d458d31cee51, f_34ef1935f6a0, f_f0f128ede8a3, f_2b1b5baa375d, f_b450f1a2db86, f_de3df64fd4a8, f_cdf8b23ac5ca, f_f9c26c933bab, f_59568d441310, f_91562f2aaa7d].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_1e96600b70ed, f_aba5b098ef70, f_855d345aaadf, f_3229ba19e5de, f_89d30ef606cb, f_9c803b31d528, f_d45506f9cbad, f_db4bb2555a35, f_91cb40ef465d, f_e42acc4a0cb9, f_82ce8633377a, f_4c6e141bbb56, f_28c0ab2e6b66, f_3421914e016f, f_25e90bf2bd50, f_c7e4b6a6a9cc, f_20ea438d6015, f_3ce5e2c19cae, f_8c8963286f62, f_c0d5d7ddb294, f_4b9f97138ee8, f_91d5772966cb, f_a86335537942, f_17940605a154, f_3d114644da88, f_df121cef3ae1, f_fa4c508f7723, f_fe47c3ccf579, f_22d5832eff44, f_31b61f388046, f_d6b18169aa1b, f_bafe4bdb1e06, f_d03fa81e1900, f_bdbdccf6ed1a, f_980eb134dc30, f_3cd7a619ddbd, f_9fa4ac8f7985, f_25091021c4df, f_34bffd8a0441, f_cd785f175e5b, f_eac038cc62ad, f_b93a791c88f0, f_ab6f7aa4a42c, f_1cbe10e9b120, f_6cc7723530b2, f_2e39cce40ed9, f_864bb98dd379, f_08a3e682815c, f_d4d7e8b52feb, f_f4f0426b36ed, f_6c91a9baa538, f_57b6b605c9fb, f_62c05e6c7462, f_42a84431240f, f_46ae84c7a1eb, f_78a68b890e38, f_ab56a611807b, f_2f71ea8ddbd2, f_4e0e6afe748e, f_389907c49a23, f_6b46be5c9ebf, f_9fb7ddb972b4, f_da7226a3c291, f_6cc43d6ba98c, f_2e5a63644cd9, f_4bbd901c6c0d, f_e83521366a3f, f_575f827466af, f_c9fe808f15d5, f_27ab5845dbec, f_5c9d239e1ca9, f_03c38df50780, f_82ab6ad2a88d, f_664de1a3f3dd, f_01c64630a08d, f_b098071cc7b0, f_5107f93d419a, f_791b9fdce7fe, f_1a04b506e778, f_e45770a51614, f_929e75e99017, f_c40790449def, f_a0610a683e62, f_9d2cf0346f65, f_ca2f2a173b0e, f_5ba7adca98cb, f_8d5a5b45d09e, f_c9c63210992b, f_ee5155026958, f_cf5298964f2f, f_d458d31cee51, f_34ef1935f6a0, f_f0f128ede8a3, f_2b1b5baa375d, f_b450f1a2db86, f_de3df64fd4a8, f_cdf8b23ac5ca, f_f9c26c933bab, f_59568d441310, f_91562f2aaa7d]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_1e96600b70ed, f_aba5b098ef70, f_855d345aaadf, f_3229ba19e5de, f_89d30ef606cb, f_9c803b31d528, f_d45506f9cbad, f_db4bb2555a35, f_91cb40ef465d, f_e42acc4a0cb9, f_82ce8633377a, f_4c6e141bbb56, f_28c0ab2e6b66, f_3421914e016f, f_25e90bf2bd50, f_c7e4b6a6a9cc, f_20ea438d6015, f_3ce5e2c19cae, f_8c8963286f62, f_c0d5d7ddb294, f_4b9f97138ee8, f_91d5772966cb, f_a86335537942, f_17940605a154, f_3d114644da88, f_df121cef3ae1, f_fa4c508f7723, f_fe47c3ccf579, f_22d5832eff44, f_31b61f388046, f_d6b18169aa1b, f_bafe4bdb1e06, f_d03fa81e1900, f_bdbdccf6ed1a, f_980eb134dc30, f_3cd7a619ddbd, f_9fa4ac8f7985, f_25091021c4df, f_34bffd8a0441, f_cd785f175e5b, f_eac038cc62ad, f_b93a791c88f0, f_ab6f7aa4a42c, f_1cbe10e9b120, f_6cc7723530b2, f_2e39cce40ed9, f_864bb98dd379, f_08a3e682815c, f_d4d7e8b52feb, f_f4f0426b36ed, f_6c91a9baa538, f_57b6b605c9fb, f_62c05e6c7462, f_42a84431240f, f_46ae84c7a1eb, f_78a68b890e38, f_ab56a611807b, f_2f71ea8ddbd2, f_4e0e6afe748e, f_389907c49a23, f_6b46be5c9ebf, f_9fb7ddb972b4, f_da7226a3c291, f_6cc43d6ba98c, f_2e5a63644cd9, f_4bbd901c6c0d, f_e83521366a3f, f_575f827466af, f_c9fe808f15d5, f_27ab5845dbec, f_5c9d239e1ca9, f_03c38df50780, f_82ab6ad2a88d, f_664de1a3f3dd, f_01c64630a08d, f_b098071cc7b0, f_5107f93d419a, f_791b9fdce7fe, f_1a04b506e778, f_e45770a51614, f_929e75e99017, f_c40790449def, f_a0610a683e62, f_9d2cf0346f65, f_ca2f2a173b0e, f_5ba7adca98cb, f_8d5a5b45d09e, f_c9c63210992b, f_ee5155026958, f_cf5298964f2f, f_d458d31cee51, f_34ef1935f6a0, f_f0f128ede8a3, f_2b1b5baa375d, f_b450f1a2db86, f_de3df64fd4a8, f_cdf8b23ac5ca, f_f9c26c933bab, f_59568d441310, f_91562f2aaa7d].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F5
