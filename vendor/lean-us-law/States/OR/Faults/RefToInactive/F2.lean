import UsLaw.Kernel.Fault
import States.OR.Admin.T101.S0
import States.OR.Admin.T111.S0
import States.OR.Admin.T115.S0
import States.OR.Admin.T123.S0
import States.OR.Admin.T123.S1
import States.OR.Admin.T123.S2
import States.OR.Admin.T125.S0
import States.OR.Admin.T137.S0
import States.OR.Admin.T160.S0
import States.OR.Admin.T161.S0
import States.OR.Admin.T166.S0
import States.OR.Admin.T170.S0
import States.OR.Admin.T173.S0
import States.OR.Admin.T177.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T274.S0
import States.OR.Admin.T291.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T331.S0
import States.OR.Admin.T333.S1
import States.OR.Admin.T333.S3
import States.OR.Admin.T333.S7
import States.OR.Admin.T333.S8
import States.OR.Admin.T334.S0
import States.OR.Admin.T335.S0
import States.OR.Admin.T337.S0
import States.OR.Admin.T339.S0
import States.OR.Admin.T340.S0
import States.OR.Admin.T340.S2
import States.OR.Admin.T340.S5
import States.OR.Admin.T345.S0
import States.OR.Admin.T407.S0
import States.OR.Admin.T410.S0
import States.OR.Admin.T410.S1
import States.OR.Admin.T411.S3
import States.OR.Admin.T414.S0
import States.OR.Admin.T414.S1
import States.OR.Admin.T415.S0
import States.OR.Admin.T660.S0
import States.OR.Admin.T731.S0
import States.OR.Admin.T734.S0
import States.OR.Code.T184.S0
import States.OR.Code.T189.S0
import States.OR.Code.T192.S0
import States.OR.Code.T381.S0

namespace States.OR.Faults.RefToInactive.F2
open UsLaw

/-- /us/or/admin/t731/s731-145-0040/1: the provision cited is repealed or renumbered -/
noncomputable def f_59d2030629d4 : Fault := { id := "59d2030629d4", kind := .refToInactive, site := ⟨States.OR.Admin.T731.«s731-145-0040», "1", some 0⟩, words := "ORS 184.285", evidence := .inactive States.OR.Code.T184.«s184.285» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-246-0100/1/c/G: the provision cited is repealed or renumbered -/
noncomputable def f_a339f6d03ae2 : Fault := { id := "a339f6d03ae2", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-246-0100», "1/c/G", some 10⟩, words := "ORS 184.477", evidence := .inactive States.OR.Code.T184.«s184.477» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-247-0185/1: the provision cited is repealed or renumbered -/
noncomputable def f_07fda069c6c5 : Fault := { id := "07fda069c6c5", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-247-0185», "1", some 0⟩, words := "ORS 184.477", evidence := .inactive States.OR.Code.T184.«s184.477» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-070-0410/1: the provision cited is repealed or renumbered -/
noncomputable def f_b39f91003954 : Fault := { id := "b39f91003954", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-070-0410», "1", some 0⟩, words := "ORS 184.477", evidence := .inactive States.OR.Code.T184.«s184.477» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t734/s734-020-0060/1: the provision cited is repealed or renumbered -/
noncomputable def f_4853194be3c4 : Fault := { id := "4853194be3c4", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-020-0060», "1", some 0⟩, words := "184.616", evidence := .inactive States.OR.Code.T184.«s184.616» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t734/s734-020-0410: the provision cited is repealed or renumbered -/
noncomputable def f_633d5ea140e6 : Fault := { id := "633d5ea140e6", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-020-0410», "", none⟩, words := "ORS 184.616", evidence := .inactive States.OR.Code.T184.«s184.616» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t660/s660-012-0015/1: the provision cited is repealed or renumbered -/
noncomputable def f_2195a6faf60b : Fault := { id := "2195a6faf60b", kind := .refToInactive, site := ⟨States.OR.Admin.T660.«s660-012-0015», "1", some 0⟩, words := "ORS 184.618", evidence := .inactive States.OR.Code.T184.«s184.618» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t731/s731-012-0020/8: the provision cited is repealed or renumbered -/
noncomputable def f_abfd31b39ad6 : Fault := { id := "abfd31b39ad6", kind := .refToInactive, site := ⟨States.OR.Admin.T731.«s731-012-0020», "8", some 7⟩, words := "ORS 184.618", evidence := .inactive States.OR.Code.T184.«s184.618» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t731/s731-017-0010/15: the provision cited is repealed or renumbered -/
noncomputable def f_082129ed81a2 : Fault := { id := "082129ed81a2", kind := .refToInactive, site := ⟨States.OR.Admin.T731.«s731-017-0010», "15", some 14⟩, words := "ORS 184.618", evidence := .inactive States.OR.Code.T184.«s184.618» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t731/s731-070-0200/1/h: the provision cited is repealed or renumbered -/
noncomputable def f_99b4c516ac64 : Fault := { id := "99b4c516ac64", kind := .refToInactive, site := ⟨States.OR.Admin.T731.«s731-070-0200», "1/h", some 8⟩, words := "ORS 184.618", evidence := .inactive States.OR.Code.T184.«s184.618» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t734/s734-051-1070/46: the provision cited is repealed or renumbered -/
noncomputable def f_c76ad4236657 : Fault := { id := "c76ad4236657", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-051-1070», "46", some 52⟩, words := "ORS 184.618", evidence := .inactive States.OR.Code.T184.«s184.618» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t381/s381.310/3/a/F: Live reference to ORS 184.618, which was repealed in 2017. -/
noncomputable def f_286a9e50def0 : Fault := { id := "286a9e50def0", kind := .refToInactive, site := ⟨States.OR.Code.T381.«s381.310», "3/a/F", some 23⟩, words := "ORS 184.618", evidence := .inactive States.OR.Code.T184.«s184.618» "", note := "Live reference to ORS 184.618, which was repealed in 2017." }
/-- /us/or/admin/t115/s115-010-0010/6: the provision cited is repealed or renumbered -/
noncomputable def f_fa8b9fd7b0da : Fault := { id := "fa8b9fd7b0da", kind := .refToInactive, site := ⟨States.OR.Admin.T115.«s115-010-0010», "6", some 5⟩, words := "ORS 189.020", evidence := .inactive States.OR.Code.T189.«s189.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-210-0100: the provision cited is repealed or renumbered -/
noncomputable def f_8f13613a13d1 : Fault := { id := "8f13613a13d1", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-210-0100», "", none⟩, words := "ORS 189.020", evidence := .inactive States.OR.Code.T189.«s189.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-305-0100/1: the provision cited is repealed or renumbered -/
noncomputable def f_9c9bfc92d6ec : Fault := { id := "9c9bfc92d6ec", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-305-0100», "1", some 0⟩, words := "ORS 189.020", evidence := .inactive States.OR.Code.T189.«s189.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-310-0100/6: the provision cited is repealed or renumbered -/
noncomputable def f_92096376fe43 : Fault := { id := "92096376fe43", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-310-0100», "6", some 1⟩, words := "ORS 189.020", evidence := .inactive States.OR.Code.T189.«s189.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-320-0100/1: the provision cited is repealed or renumbered -/
noncomputable def f_739ff4a18966 : Fault := { id := "739ff4a18966", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-320-0100», "1", some 0⟩, words := "ORS 189.020", evidence := .inactive States.OR.Code.T189.«s189.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-360-0100/1: the provision cited is repealed or renumbered -/
noncomputable def f_ad39c8f65e78 : Fault := { id := "ad39c8f65e78", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-360-0100», "1", some 0⟩, words := "ORS 189.020", evidence := .inactive States.OR.Code.T189.«s189.020» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-065-0055/7: the provision cited is repealed or renumbered -/
noncomputable def f_4ef1d31c4c04 : Fault := { id := "4ef1d31c4c04", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-065-0055», "7", some 10⟩, words := "ORS 192.140 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.140» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-040-0410/11: the provision cited is repealed or renumbered -/
noncomputable def f_fd5cf71a57bf : Fault := { id := "fd5cf71a57bf", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-040-0410», "11", some 60⟩, words := "ORS 192.310 through 192.431", evidence := .inactive States.OR.Code.T192.«s192.310» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t101/s101-005-0130/3: the provision cited is repealed or renumbered -/
noncomputable def f_f84ac0b0897e : Fault := { id := "f84ac0b0897e", kind := .refToInactive, site := ⟨States.OR.Admin.T101.«s101-005-0130», "3", some 8⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t111/s111-005-0055/3: the provision cited is repealed or renumbered -/
noncomputable def f_8075e6f3342e : Fault := { id := "8075e6f3342e", kind := .refToInactive, site := ⟨States.OR.Admin.T111.«s111-005-0055», "3", some 8⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t115/s115-010-0032/1: the provision cited is repealed or renumbered -/
noncomputable def f_864caebbd777 : Fault := { id := "864caebbd777", kind := .refToInactive, site := ⟨States.OR.Admin.T115.«s115-010-0032», "1", some 0⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t115/s115-040-0040/1: the provision cited is repealed or renumbered -/
noncomputable def f_c406afb4d301 : Fault := { id := "c406afb4d301", kind := .refToInactive, site := ⟨States.OR.Admin.T115.«s115-040-0040», "1", some 0⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t115/s115-040-0042/5: the provision cited is repealed or renumbered -/
noncomputable def f_3121f5030a5a : Fault := { id := "3121f5030a5a", kind := .refToInactive, site := ⟨States.OR.Admin.T115.«s115-040-0042», "5", some 4⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-005-0010: the provision cited is repealed or renumbered -/
noncomputable def f_e57bc30de4cf : Fault := { id := "e57bc30de4cf", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-005-0010», "", none⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-011-0050/3: the provision cited is repealed or renumbered -/
noncomputable def f_904a1d2acd71 : Fault := { id := "904a1d2acd71", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-011-0050», "3", some 2⟩, words := "ORS 192.410-192.595", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-052-2400/3: the provision cited is repealed or renumbered -/
noncomputable def f_3866222246b7 : Fault := { id := "3866222246b7", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-052-2400», "3", some 2⟩, words := "ORS 192.410-192.595", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-200-2000/5: the provision cited is repealed or renumbered -/
noncomputable def f_228f05404444 : Fault := { id := "228f05404444", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-200-2000», "5", some 10⟩, words := "ORS 192.410", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-200-2210/3: the provision cited is repealed or renumbered -/
noncomputable def f_6c479133f6f0 : Fault := { id := "6c479133f6f0", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-200-2210», "3", some 2⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t123/s123-630-0110/3: the provision cited is repealed or renumbered -/
noncomputable def f_b91e0ff061eb : Fault := { id := "b91e0ff061eb", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-630-0110», "3", some 2⟩, words := "ORS 192.410-192.595", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-020-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_9b58d6e7535e : Fault := { id := "9b58d6e7535e", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-020-0030», "1", some 0⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-020-0040/3: the provision cited is repealed or renumbered -/
noncomputable def f_27aa0a3617b5 : Fault := { id := "27aa0a3617b5", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-020-0040», "3", some 8⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-247-0287/4/d: the provision cited is repealed or renumbered -/
noncomputable def f_2f9d80cdc23b : Fault := { id := "2f9d80cdc23b", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-247-0287», "4/d", some 17⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-004-0900/4/b: the provision cited is repealed or renumbered -/
noncomputable def f_9509a856c457 : Fault := { id := "9509a856c457", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-004-0900», "4/b", some 23⟩, words := "ORS 192.410", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0010/2/g: the provision cited is repealed or renumbered -/
noncomputable def f_8f07ba62692e : Fault := { id := "8f07ba62692e", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0010», "2/g", some 11⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0100/2: the provision cited is repealed or renumbered -/
noncomputable def f_543a2dc15abc : Fault := { id := "543a2dc15abc", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0100», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0100/8/b: the provision cited is repealed or renumbered -/
noncomputable def f_19b869c7e67a : Fault := { id := "19b869c7e67a", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0100», "8/b", some 18⟩, words := "ORS 192.410", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0100/8/b: the provision cited is repealed or renumbered -/
noncomputable def f_d73d26bb5aba : Fault := { id := "d73d26bb5aba", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0100», "8/b", some 18⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0100/8/l: the provision cited is repealed or renumbered -/
noncomputable def f_95ba0a25d6f9 : Fault := { id := "95ba0a25d6f9", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0100», "8/l", some 32⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0100/8/o: the provision cited is repealed or renumbered -/
noncomputable def f_c3679c9ef678 : Fault := { id := "c3679c9ef678", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0100», "8/o", some 40⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-008-0120/7/i: the provision cited is repealed or renumbered -/
noncomputable def f_d1d94a960f9b : Fault := { id := "d1d94a960f9b", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-008-0120», "7/i", some 22⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-100-0430/3: the provision cited is repealed or renumbered -/
noncomputable def f_d1ca286658d0 : Fault := { id := "d1ca286658d0", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-100-0430», "3", some 2⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t160/s160-100-1105/3: the provision cited is repealed or renumbered -/
noncomputable def f_da98e9277989 : Fault := { id := "da98e9277989", kind := .refToInactive, site := ⟨States.OR.Admin.T160.«s160-100-1105», "3", some 2⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t161/s161-008-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_612cd38d7ff0 : Fault := { id := "612cd38d7ff0", kind := .refToInactive, site := ⟨States.OR.Admin.T161.«s161-008-0010», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t166/s166-005-0010/3: the provision cited is repealed or renumbered -/
noncomputable def f_b90d434df913 : Fault := { id := "b90d434df913", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-005-0010», "3", some 2⟩, words := "ORS 192.410", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t166/s166-017-0005: the provision cited is repealed or renumbered -/
noncomputable def f_405791f60fb3 : Fault := { id := "405791f60fb3", kind := .refToInactive, site := ⟨States.OR.Admin.T166.«s166-017-0005», "", none⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t170/s170-001-0020/2: the provision cited is repealed or renumbered -/
noncomputable def f_84c34ea348b4 : Fault := { id := "84c34ea348b4", kind := .refToInactive, site := ⟨States.OR.Admin.T170.«s170-001-0020», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t170/s170-001-0020/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_7c5b0dc0bd51 : Fault := { id := "7c5b0dc0bd51", kind := .refToInactive, site := ⟨States.OR.Admin.T170.«s170-001-0020», "9/l", some 31⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t170/s170-001-0020/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_00ab2de6f986 : Fault := { id := "00ab2de6f986", kind := .refToInactive, site := ⟨States.OR.Admin.T170.«s170-001-0020», "9/o", some 39⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t173/s173-001-0015/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_273f6872496a : Fault := { id := "273f6872496a", kind := .refToInactive, site := ⟨States.OR.Admin.T173.«s173-001-0015», "9/l", some 37⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t173/s173-001-0015/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_545c4520e43b : Fault := { id := "545c4520e43b", kind := .refToInactive, site := ⟨States.OR.Admin.T173.«s173-001-0015», "9/o", some 45⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t177/s177-010-0100/5/b/B: the provision cited is repealed or renumbered -/
noncomputable def f_2883064644b2 : Fault := { id := "2883064644b2", kind := .refToInactive, site := ⟨States.OR.Admin.T177.«s177-010-0100», "5/b/B", some 11⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-090-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_d5d4fa04ac81 : Fault := { id := "d5d4fa04ac81", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-090-0010», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-090-0010/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_08a10f68ac3f : Fault := { id := "08a10f68ac3f", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-090-0010», "9/l", some 33⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t257/s257-090-0010/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_a39fb396b218 : Fault := { id := "a39fb396b218", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-090-0010», "9/o", some 41⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-007-0001/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_9fe18f591dd6 : Fault := { id := "9fe18f591dd6", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-007-0001», "9/l", some 32⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-007-0001/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_50706a02f108 : Fault := { id := "50706a02f108", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-007-0001», "9/o", some 40⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-007-0002/7/i: the provision cited is repealed or renumbered -/
noncomputable def f_a449d6ff8c72 : Fault := { id := "a449d6ff8c72", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-007-0002», "7/i", some 22⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-001-0110/7/i: the provision cited is repealed or renumbered -/
noncomputable def f_2d46b27c767c : Fault := { id := "2d46b27c767c", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-001-0110», "7/i", some 22⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-001-0115/2: the provision cited is repealed or renumbered -/
noncomputable def f_92c59ffd6864 : Fault := { id := "92c59ffd6864", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-001-0115», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-001-0115/8/b: the provision cited is repealed or renumbered -/
noncomputable def f_f1d14770a3c8 : Fault := { id := "f1d14770a3c8", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-001-0115», "8/b", some 18⟩, words := "ORS 192.410", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-001-0115/8/b: the provision cited is repealed or renumbered -/
noncomputable def f_a3a439a08892 : Fault := { id := "a3a439a08892", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-001-0115», "8/b", some 18⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-001-0115/8/l: the provision cited is repealed or renumbered -/
noncomputable def f_bacdb9414e55 : Fault := { id := "bacdb9414e55", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-001-0115», "8/l", some 32⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-001-0115/8/o: the provision cited is repealed or renumbered -/
noncomputable def f_f4d1532ec838 : Fault := { id := "f4d1532ec838", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-001-0115», "8/o", some 40⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-073-0180/13: the provision cited is repealed or renumbered -/
noncomputable def f_ce2fd009ddb0 : Fault := { id := "ce2fd009ddb0", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-073-0180», "13", some 19⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t331/s331-010-0030/3: the provision cited is repealed or renumbered -/
noncomputable def f_88b871197025 : Fault := { id := "88b871197025", kind := .refToInactive, site := ⟨States.OR.Admin.T331.«s331-010-0030», "3", some 5⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-018-0100/60: the provision cited is repealed or renumbered -/
noncomputable def f_b2f46f5b41d5 : Fault := { id := "b2f46f5b41d5", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-018-0100», "60", some 59⟩, words := "ORS 192.410", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-071-0280/4: the provision cited is repealed or renumbered -/
noncomputable def f_1bf6bd3ed364 : Fault := { id := "1bf6bd3ed364", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-071-0280», "4", some 6⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-076-0116/4: the provision cited is repealed or renumbered -/
noncomputable def f_c0cd9dfba491 : Fault := { id := "c0cd9dfba491", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-076-0116», "4", some 6⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-076-0880/4: the provision cited is repealed or renumbered -/
noncomputable def f_2632c29b9b1d : Fault := { id := "2632c29b9b1d", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-076-0880», "4", some 6⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-077-0060/5: the provision cited is repealed or renumbered -/
noncomputable def f_c31d6a459155 : Fault := { id := "c31d6a459155", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-077-0060», "5", some 7⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-536-0043/5: the provision cited is repealed or renumbered -/
noncomputable def f_f188fba73487 : Fault := { id := "f188fba73487", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-536-0043», "5", some 7⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-540-0050/4: the provision cited is repealed or renumbered -/
noncomputable def f_27f0a087b20e : Fault := { id := "27f0a087b20e", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-540-0050», "4", some 3⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t333/s333-700-0057/4: the provision cited is repealed or renumbered -/
noncomputable def f_b20a6aebab9d : Fault := { id := "b20a6aebab9d", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-700-0057», "4", some 6⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t334/s334-010-0010/7: the provision cited is repealed or renumbered -/
noncomputable def f_27a805b58024 : Fault := { id := "27a805b58024", kind := .refToInactive, site := ⟨States.OR.Admin.T334.«s334-010-0010», "7", some 15⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t335/s335-090-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_5fee16f6f243 : Fault := { id := "5fee16f6f243", kind := .refToInactive, site := ⟨States.OR.Admin.T335.«s335-090-0010», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t335/s335-090-0010/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_dea072c8b9db : Fault := { id := "dea072c8b9db", kind := .refToInactive, site := ⟨States.OR.Admin.T335.«s335-090-0010», "9/l", some 31⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t335/s335-090-0010/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_eadac6e9fb4f : Fault := { id := "eadac6e9fb4f", kind := .refToInactive, site := ⟨States.OR.Admin.T335.«s335-090-0010», "9/o", some 39⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t337/s337-021-0075/3: the provision cited is repealed or renumbered -/
noncomputable def f_718dd486aa6e : Fault := { id := "718dd486aa6e", kind := .refToInactive, site := ⟨States.OR.Admin.T337.«s337-021-0075», "3", some 5⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t339/s339-001-0018/2: the provision cited is repealed or renumbered -/
noncomputable def f_0262168a8250 : Fault := { id := "0262168a8250", kind := .refToInactive, site := ⟨States.OR.Admin.T339.«s339-001-0018», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t339/s339-001-0018/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_8c16448b9059 : Fault := { id := "8c16448b9059", kind := .refToInactive, site := ⟨States.OR.Admin.T339.«s339-001-0018», "9/l", some 31⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t339/s339-001-0018/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_1eaf54f599e1 : Fault := { id := "1eaf54f599e1", kind := .refToInactive, site := ⟨States.OR.Admin.T339.«s339-001-0018», "9/o", some 39⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-011-0003/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_954242eb08f1 : Fault := { id := "954242eb08f1", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-011-0003», "9/l", some 31⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-011-0003/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_38ea6602e55d : Fault := { id := "38ea6602e55d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-011-0003», "9/o", some 39⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-011-0004/7/i: the provision cited is repealed or renumbered -/
noncomputable def f_78c249d3d42b : Fault := { id := "78c249d3d42b", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-011-0004», "7/i", some 22⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-100-0003/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_0ebd9ec7b1d8 : Fault := { id := "0ebd9ec7b1d8", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-100-0003», "3/a", some 3⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-100-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_291768d82a12 : Fault := { id := "291768d82a12", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-100-0005», "1", some 0⟩, words := "ORS 192.410 through 192.500", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0078/3: the provision cited is repealed or renumbered -/
noncomputable def f_b6675766a310 : Fault := { id := "b6675766a310", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0078», "3", some 7⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0100/6: the provision cited is repealed or renumbered -/
noncomputable def f_b6ecc5f26075 : Fault := { id := "b6ecc5f26075", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0100», "6", some 11⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-236-0320/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_54bced02ee83 : Fault := { id := "54bced02ee83", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-236-0320», "1/b", some 7⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-253-0600/5: the provision cited is repealed or renumbered -/
noncomputable def f_65610117e789 : Fault := { id := "65610117e789", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-253-0600», "5", some 25⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t345/s345-015-0500/2: the provision cited is repealed or renumbered -/
noncomputable def f_ca8a1b92724d : Fault := { id := "ca8a1b92724d", kind := .refToInactive, site := ⟨States.OR.Admin.T345.«s345-015-0500», "2", some 1⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t345/s345-015-0500/9/l: the provision cited is repealed or renumbered -/
noncomputable def f_859dbf776d9b : Fault := { id := "859dbf776d9b", kind := .refToInactive, site := ⟨States.OR.Admin.T345.«s345-015-0500», "9/l", some 31⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t345/s345-015-0500/9/o: the provision cited is repealed or renumbered -/
noncomputable def f_4a980822f9d0 : Fault := { id := "4a980822f9d0", kind := .refToInactive, site := ⟨States.OR.Admin.T345.«s345-015-0500», "9/o", some 39⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-003-0010/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_21589c726ab8 : Fault := { id := "21589c726ab8", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-003-0010», "1/b", some 12⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-120-1980/1: the provision cited is repealed or renumbered -/
noncomputable def f_8f9bedbb2641 : Fault := { id := "8f9bedbb2641", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-120-1980», "1", some 0⟩, words := "ORS 192.410 to 192.500", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-145-0070/2: the provision cited is repealed or renumbered -/
noncomputable def f_1f9ce08462c2 : Fault := { id := "1f9ce08462c2", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-145-0070», "2", some 1⟩, words := "ORS 192.410–192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-360-0220/8: the provision cited is repealed or renumbered -/
noncomputable def f_5cbfb20f0da9 : Fault := { id := "5cbfb20f0da9", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-360-0220», "8", some 15⟩, words := "ORS 192.410 through 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-002-0001/1: the provision cited is repealed or renumbered -/
noncomputable def f_5c9506a22886 : Fault := { id := "5c9506a22886", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-002-0001», "1", some 0⟩, words := "ORS 192.410 to 192.505", evidence := .inactive States.OR.Code.T192.«s192.410» "", note := "the provision cited is repealed or renumbered" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_59d2030629d4, f_a339f6d03ae2, f_07fda069c6c5, f_b39f91003954, f_4853194be3c4, f_633d5ea140e6, f_2195a6faf60b, f_abfd31b39ad6, f_082129ed81a2, f_99b4c516ac64].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_c76ad4236657, f_286a9e50def0, f_fa8b9fd7b0da, f_8f13613a13d1, f_9c9bfc92d6ec, f_92096376fe43, f_739ff4a18966, f_ad39c8f65e78, f_4ef1d31c4c04, f_fd5cf71a57bf].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_f84ac0b0897e, f_8075e6f3342e, f_864caebbd777, f_c406afb4d301, f_3121f5030a5a, f_e57bc30de4cf, f_904a1d2acd71, f_3866222246b7, f_228f05404444, f_6c479133f6f0].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_b91e0ff061eb, f_9b58d6e7535e, f_27aa0a3617b5, f_2f9d80cdc23b, f_9509a856c457, f_8f07ba62692e, f_543a2dc15abc, f_19b869c7e67a, f_d73d26bb5aba, f_95ba0a25d6f9].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_c3679c9ef678, f_d1d94a960f9b, f_d1ca286658d0, f_da98e9277989, f_612cd38d7ff0, f_b90d434df913, f_405791f60fb3, f_84c34ea348b4, f_7c5b0dc0bd51, f_00ab2de6f986].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_273f6872496a, f_545c4520e43b, f_2883064644b2, f_d5d4fa04ac81, f_08a10f68ac3f, f_a39fb396b218, f_9fe18f591dd6, f_50706a02f108, f_a449d6ff8c72, f_2d46b27c767c].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_92c59ffd6864, f_f1d14770a3c8, f_a3a439a08892, f_bacdb9414e55, f_f4d1532ec838, f_ce2fd009ddb0, f_88b871197025, f_b2f46f5b41d5, f_1bf6bd3ed364, f_c0cd9dfba491].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_2632c29b9b1d, f_c31d6a459155, f_f188fba73487, f_27f0a087b20e, f_b20a6aebab9d, f_27a805b58024, f_5fee16f6f243, f_dea072c8b9db, f_eadac6e9fb4f, f_718dd486aa6e].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_0262168a8250, f_8c16448b9059, f_1eaf54f599e1, f_954242eb08f1, f_38ea6602e55d, f_78c249d3d42b, f_0ebd9ec7b1d8, f_291768d82a12, f_b6675766a310, f_b6ecc5f26075].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_54bced02ee83, f_65610117e789, f_ca8a1b92724d, f_859dbf776d9b, f_4a980822f9d0, f_21589c726ab8, f_8f9bedbb2641, f_1f9ce08462c2, f_5cbfb20f0da9, f_5c9506a22886].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_59d2030629d4, f_a339f6d03ae2, f_07fda069c6c5, f_b39f91003954, f_4853194be3c4, f_633d5ea140e6, f_2195a6faf60b, f_abfd31b39ad6, f_082129ed81a2, f_99b4c516ac64, f_c76ad4236657, f_286a9e50def0, f_fa8b9fd7b0da, f_8f13613a13d1, f_9c9bfc92d6ec, f_92096376fe43, f_739ff4a18966, f_ad39c8f65e78, f_4ef1d31c4c04, f_fd5cf71a57bf, f_f84ac0b0897e, f_8075e6f3342e, f_864caebbd777, f_c406afb4d301, f_3121f5030a5a, f_e57bc30de4cf, f_904a1d2acd71, f_3866222246b7, f_228f05404444, f_6c479133f6f0, f_b91e0ff061eb, f_9b58d6e7535e, f_27aa0a3617b5, f_2f9d80cdc23b, f_9509a856c457, f_8f07ba62692e, f_543a2dc15abc, f_19b869c7e67a, f_d73d26bb5aba, f_95ba0a25d6f9, f_c3679c9ef678, f_d1d94a960f9b, f_d1ca286658d0, f_da98e9277989, f_612cd38d7ff0, f_b90d434df913, f_405791f60fb3, f_84c34ea348b4, f_7c5b0dc0bd51, f_00ab2de6f986, f_273f6872496a, f_545c4520e43b, f_2883064644b2, f_d5d4fa04ac81, f_08a10f68ac3f, f_a39fb396b218, f_9fe18f591dd6, f_50706a02f108, f_a449d6ff8c72, f_2d46b27c767c, f_92c59ffd6864, f_f1d14770a3c8, f_a3a439a08892, f_bacdb9414e55, f_f4d1532ec838, f_ce2fd009ddb0, f_88b871197025, f_b2f46f5b41d5, f_1bf6bd3ed364, f_c0cd9dfba491, f_2632c29b9b1d, f_c31d6a459155, f_f188fba73487, f_27f0a087b20e, f_b20a6aebab9d, f_27a805b58024, f_5fee16f6f243, f_dea072c8b9db, f_eadac6e9fb4f, f_718dd486aa6e, f_0262168a8250, f_8c16448b9059, f_1eaf54f599e1, f_954242eb08f1, f_38ea6602e55d, f_78c249d3d42b, f_0ebd9ec7b1d8, f_291768d82a12, f_b6675766a310, f_b6ecc5f26075, f_54bced02ee83, f_65610117e789, f_ca8a1b92724d, f_859dbf776d9b, f_4a980822f9d0, f_21589c726ab8, f_8f9bedbb2641, f_1f9ce08462c2, f_5cbfb20f0da9, f_5c9506a22886]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_59d2030629d4, f_a339f6d03ae2, f_07fda069c6c5, f_b39f91003954, f_4853194be3c4, f_633d5ea140e6, f_2195a6faf60b, f_abfd31b39ad6, f_082129ed81a2, f_99b4c516ac64, f_c76ad4236657, f_286a9e50def0, f_fa8b9fd7b0da, f_8f13613a13d1, f_9c9bfc92d6ec, f_92096376fe43, f_739ff4a18966, f_ad39c8f65e78, f_4ef1d31c4c04, f_fd5cf71a57bf, f_f84ac0b0897e, f_8075e6f3342e, f_864caebbd777, f_c406afb4d301, f_3121f5030a5a, f_e57bc30de4cf, f_904a1d2acd71, f_3866222246b7, f_228f05404444, f_6c479133f6f0, f_b91e0ff061eb, f_9b58d6e7535e, f_27aa0a3617b5, f_2f9d80cdc23b, f_9509a856c457, f_8f07ba62692e, f_543a2dc15abc, f_19b869c7e67a, f_d73d26bb5aba, f_95ba0a25d6f9, f_c3679c9ef678, f_d1d94a960f9b, f_d1ca286658d0, f_da98e9277989, f_612cd38d7ff0, f_b90d434df913, f_405791f60fb3, f_84c34ea348b4, f_7c5b0dc0bd51, f_00ab2de6f986, f_273f6872496a, f_545c4520e43b, f_2883064644b2, f_d5d4fa04ac81, f_08a10f68ac3f, f_a39fb396b218, f_9fe18f591dd6, f_50706a02f108, f_a449d6ff8c72, f_2d46b27c767c, f_92c59ffd6864, f_f1d14770a3c8, f_a3a439a08892, f_bacdb9414e55, f_f4d1532ec838, f_ce2fd009ddb0, f_88b871197025, f_b2f46f5b41d5, f_1bf6bd3ed364, f_c0cd9dfba491, f_2632c29b9b1d, f_c31d6a459155, f_f188fba73487, f_27f0a087b20e, f_b20a6aebab9d, f_27a805b58024, f_5fee16f6f243, f_dea072c8b9db, f_eadac6e9fb4f, f_718dd486aa6e, f_0262168a8250, f_8c16448b9059, f_1eaf54f599e1, f_954242eb08f1, f_38ea6602e55d, f_78c249d3d42b, f_0ebd9ec7b1d8, f_291768d82a12, f_b6675766a310, f_b6ecc5f26075, f_54bced02ee83, f_65610117e789, f_ca8a1b92724d, f_859dbf776d9b, f_4a980822f9d0, f_21589c726ab8, f_8f9bedbb2641, f_1f9ce08462c2, f_5cbfb20f0da9, f_5c9506a22886].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F2
