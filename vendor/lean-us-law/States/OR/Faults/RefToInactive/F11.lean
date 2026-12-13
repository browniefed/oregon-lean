import UsLaw.Kernel.Fault
import States.OR.Admin.T104.S0
import States.OR.Admin.T150.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T274.S0
import States.OR.Admin.T291.S1
import States.OR.Admin.T291.S2
import States.OR.Admin.T309.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T330.S0
import States.OR.Admin.T333.S0
import States.OR.Admin.T333.S2
import States.OR.Admin.T407.S0
import States.OR.Admin.T410.S1
import States.OR.Admin.T411.S0
import States.OR.Admin.T413.S0
import States.OR.Admin.T413.S1
import States.OR.Admin.T414.S0
import States.OR.Admin.T415.S0
import States.OR.Admin.T419.S0
import States.OR.Admin.T461.S0
import States.OR.Admin.T543.S0
import States.OR.Admin.T573.S0
import States.OR.Admin.T575.S0
import States.OR.Admin.T581.S0
import States.OR.Admin.T581.S2
import States.OR.Admin.T603.S4
import States.OR.Admin.T690.S1
import States.OR.Admin.T690.S3
import States.OR.Admin.T715.S0
import States.OR.Admin.T734.S0
import States.OR.Admin.T736.S0
import States.OR.Admin.T830.S0
import States.OR.Admin.T836.S1
import States.OR.Admin.T836.S2
import States.OR.Admin.T836.S3
import States.OR.Admin.T837.S0
import States.OR.Admin.T855.S0
import States.OR.Admin.T860.S0
import States.OR.Admin.T860.S1
import States.OR.Admin.T863.S0
import States.OR.Admin.T943.S0
import States.OR.Code.T352.S0
import States.OR.Code.T357.S0
import States.OR.Code.T358.S0
import States.OR.Code.T359.S0
import States.OR.Code.T36.S0
import States.OR.Code.T377.S0
import States.OR.Code.T390.S0
import States.OR.Code.T391.S0
import States.OR.Code.T401.S0
import States.OR.Code.T406.S0
import States.OR.Code.T407.S0
import States.OR.Code.T408.S0
import States.OR.Code.T411.S0
import States.OR.Code.T412.S0
import States.OR.Code.T413.S0
import States.OR.Code.T414.S0
import States.OR.Code.T414.S1
import States.OR.Code.T416.S0
import States.OR.Code.T417.S0
import States.OR.Code.T418.S0
import States.OR.Code.T418.S1
import States.OR.Code.T419.S0
import States.OR.Code.T419A.S0
import States.OR.Code.T419B.S0
import States.OR.Code.T419C.S0
import States.OR.Code.T421.S0

namespace States.OR.Faults.RefToInactive.F11
open UsLaw

/-- /us/or/admin/t573/s573-050-0005: the provision cited is repealed or renumbered -/
noncomputable def f_7d83c72bce24 : Fault := { id := "7d83c72bce24", kind := .refToInactive, site := ⟨States.OR.Admin.T573.«s573-050-0005», "", none⟩, words := "ORS 352.360", evidence := .inactive States.OR.Code.T352.«s352.360» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t863/s863-022-0005/7/c: the provision cited is repealed or renumbered -/
noncomputable def f_877937df8b29 : Fault := { id := "877937df8b29", kind := .refToInactive, site := ⟨States.OR.Admin.T863.«s863-022-0005», "7/c", some 9⟩, words := "ORS 352.720", evidence := .inactive States.OR.Code.T352.«s352.720» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t543/s543-010-0003: the provision cited is not in the official text -/
noncomputable def f_b5b2ad3b00eb : Fault := { id := "b5b2ad3b00eb", kind := .refToInactive, site := ⟨States.OR.Admin.T543.«s543-010-0003», "", none⟩, words := "357.010(1)(3)", evidence := .inactive States.OR.Code.T357.«s357.010» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t543/s543-010-0033: the provision cited is not in the official text -/
noncomputable def f_a6589dcbfde4 : Fault := { id := "a6589dcbfde4", kind := .refToInactive, site := ⟨States.OR.Admin.T543.«s543-010-0033», "", none⟩, words := "357.015(2)", evidence := .inactive States.OR.Code.T357.«s357.015» "", note := "the provision cited is not in the official text" }
/-- /us/or/code/t358/s358.499/3: Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20. -/
noncomputable def f_248972ae3731 : Fault := { id := "248972ae3731", kind := .refToInactive, site := ⟨States.OR.Code.T358.«s358.499», "3", some 2⟩, words := "358.540", evidence := .inactive States.OR.Code.T358.«s358.540» "", note := "Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20." }
/-- /us/or/code/t358/s358.505/1/c: Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20. -/
noncomputable def f_330c71228b39 : Fault := { id := "330c71228b39", kind := .refToInactive, site := ⟨States.OR.Code.T358.«s358.505», "1/c", some 3⟩, words := "ORS 358.540", evidence := .inactive States.OR.Code.T358.«s358.540» "", note := "Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20." }
/-- /us/or/code/t358/s358.543/1/a/A: Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20. -/
noncomputable def f_be8d1d2f52a6 : Fault := { id := "be8d1d2f52a6", kind := .refToInactive, site := ⟨States.OR.Code.T358.«s358.543», "1/a/A", some 2⟩, words := "ORS 358.540", evidence := .inactive States.OR.Code.T358.«s358.540» "", note := "Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20." }
/-- /us/or/code/t358/s358.543/4: Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20. -/
noncomputable def f_783543c45966 : Fault := { id := "783543c45966", kind := .refToInactive, site := ⟨States.OR.Code.T358.«s358.543», "4", some 18⟩, words := "ORS 358.540", evidence := .inactive States.OR.Code.T358.«s358.540» "", note := "Live references to ORS 358.540 without an edition date after its repeal by 2025 c.209 §20." }
/-- /us/or/admin/t581/s581-016-0770: the provision cited is repealed or renumbered -/
noncomputable def f_4f65399bfb25 : Fault := { id := "4f65399bfb25", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-016-0770», "", none⟩, words := "ORS 359.150", evidence := .inactive States.OR.Code.T359.«s359.150» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t734/s734-051-6040/1: the provision cited is repealed or renumbered -/
noncomputable def f_45c45e997173 : Fault := { id := "45c45e997173", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-051-6040», "1", some 0⟩, words := "ORS 36.180 to 36.210", evidence := .inactive States.OR.Code.T36.«s36.180» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t603/s603-075-0010/9: the provision cited is repealed or renumbered -/
noncomputable def f_9d7103b468af : Fault := { id := "9d7103b468af", kind := .refToInactive, site := ⟨States.OR.Admin.T603.«s603-075-0010», "9", some 8⟩, words := "ORS 36.250 to 36.280", evidence := .inactive States.OR.Code.T36.«s36.250» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t734/s734-040-0005/12: the provision cited is repealed or renumbered -/
noncomputable def f_6717fb5b04de : Fault := { id := "6717fb5b04de", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-040-0005», "12", some 11⟩, words := "ORS 377.530", evidence := .inactive States.OR.Code.T377.«s377.530» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t734/s734-059-0220/3/a: the provision cited is repealed or renumbered -/
noncomputable def f_9964b8d493d0 : Fault := { id := "9964b8d493d0", kind := .refToInactive, site := ⟨States.OR.Admin.T734.«s734-059-0220», "3/a", some 3⟩, words := "ORS 377.766", evidence := .inactive States.OR.Code.T377.«s377.766» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t736/s736-002-0170/1: the provision cited is repealed or renumbered -/
noncomputable def f_b1e08602ec6d : Fault := { id := "b1e08602ec6d", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-002-0170», "1", some 0⟩, words := "ORS 390.233", evidence := .inactive States.OR.Code.T390.«s390.233» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t736/s736-002-0170/7/d: the provision cited is repealed or renumbered -/
noncomputable def f_cd2a8cb5cfde : Fault := { id := "cd2a8cb5cfde", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-002-0170», "7/d", some 25⟩, words := "ORS 390.233", evidence := .inactive States.OR.Code.T390.«s390.233» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-093-0020/6: the provision cited is repealed or renumbered -/
noncomputable def f_430265cff4a7 : Fault := { id := "430265cff4a7", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-093-0020», "6", some 7⟩, words := "ORS 391.802", evidence := .inactive States.OR.Code.T391.«s391.802» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-600-0010/5: the provision cited is repealed or renumbered -/
noncomputable def f_7bbb273dd1c4 : Fault := { id := "7bbb273dd1c4", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-600-0010», "5", some 4⟩, words := "ORS 391.802", evidence := .inactive States.OR.Code.T391.«s391.802» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-007-0010/1/d: the provision cited is repealed or renumbered -/
noncomputable def f_18fde6cf0370 : Fault := { id := "18fde6cf0370", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-007-0010», "1/d", some 4⟩, words := "ORS 401.043", evidence := .inactive States.OR.Code.T401.«s401.043» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-007-0030/7: the provision cited is repealed or renumbered -/
noncomputable def f_30b03d3f8a20 : Fault := { id := "30b03d3f8a20", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-007-0030», "7", some 6⟩, words := "ORS 401.043", evidence := .inactive States.OR.Code.T401.«s401.043» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-007-0050/1: the provision cited is not in the official text -/
noncomputable def f_0ae85e38e4c8 : Fault := { id := "0ae85e38e4c8", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-007-0050», "1", some 0⟩, words := "ORS 401.043 (EMAC)", evidence := .inactive States.OR.Code.T401.«s401.043» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t333/s333-003-0080: the provision cited is repealed or renumbered -/
noncomputable def f_6e25062e90bb : Fault := { id := "6e25062e90bb", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-003-0080», "", none⟩, words := "ORS 401.055", evidence := .inactive States.OR.Code.T401.«s401.055» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-050-0300/1: the provision cited is repealed or renumbered -/
noncomputable def f_54214440706b : Fault := { id := "54214440706b", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-050-0300», "1", some 0⟩, words := "ORS 401.055", evidence := .inactive States.OR.Code.T401.«s401.055» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-007-0010/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_f1bdc758605d : Fault := { id := "f1bdc758605d", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-007-0010», "1/a", some 1⟩, words := "ORS 401.055", evidence := .inactive States.OR.Code.T401.«s401.055» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t855/s855-007-0010/1/b: the provision cited is not in the official text -/
noncomputable def f_5dd8cfbf1613 : Fault := { id := "5dd8cfbf1613", kind := .refToInactive, site := ⟨States.OR.Admin.T855.«s855-007-0010», "1/b", some 2⟩, words := "ORS 401.065(2)", evidence := .inactive States.OR.Code.T401.«s401.065» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t104/s104-040-0000: the provision cited is not in the official text -/
noncomputable def f_ceae81168805 : Fault := { id := "ceae81168805", kind := .refToInactive, site := ⟨States.OR.Admin.T104.«s104-040-0000», "", none⟩, words := "401.270(1)", evidence := .inactive States.OR.Code.T401.«s401.270» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t104/s104-040-0010: the provision cited is not in the official text -/
noncomputable def f_3bd0da3ff910 : Fault := { id := "3bd0da3ff910", kind := .refToInactive, site := ⟨States.OR.Admin.T104.«s104-040-0010», "", none⟩, words := "401.270(1)", evidence := .inactive States.OR.Code.T401.«s401.270» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t104/s104-040-0020: the provision cited is not in the official text -/
noncomputable def f_cd1d54ecabfe : Fault := { id := "cd1d54ecabfe", kind := .refToInactive, site := ⟨States.OR.Admin.T104.«s104-040-0020», "", none⟩, words := "401.270(1)", evidence := .inactive States.OR.Code.T401.«s401.270» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-040-0030/1: the provision cited is repealed or renumbered -/
noncomputable def f_349b3c331ac8 : Fault := { id := "349b3c331ac8", kind := .refToInactive, site := ⟨States.OR.Admin.T257.«s257-040-0030», "1", some 0⟩, words := "ORS 401.635", evidence := .inactive States.OR.Code.T401.«s401.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t837/s837-085-0190/2/e: the provision cited is repealed or renumbered -/
noncomputable def f_4de79cb6f087 : Fault := { id := "4de79cb6f087", kind := .refToInactive, site := ⟨States.OR.Admin.T837.«s837-085-0190», "2/e", some 9⟩, words := "ORS 401.710 to 401.790", evidence := .inactive States.OR.Code.T401.«s401.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-022-0042/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_e399f9d66087 : Fault := { id := "e399f9d66087", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-022-0042», "2/b", some 3⟩, words := "ORS 401.710", evidence := .inactive States.OR.Code.T401.«s401.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-034-0330/2/c: the provision cited is repealed or renumbered -/
noncomputable def f_c13833f6f97b : Fault := { id := "c13833f6f97b", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-034-0330», "2/c", some 4⟩, words := "ORS 401.710", evidence := .inactive States.OR.Code.T401.«s401.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-030-0500/11: the provision cited is repealed or renumbered -/
noncomputable def f_87db0d5c2163 : Fault := { id := "87db0d5c2163", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-030-0500», "11", some 10⟩, words := "ORS 406.410", evidence := .inactive States.OR.Code.T406.«s406.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-030-0500/8: the provision cited is repealed or renumbered -/
noncomputable def f_7aca46d8e49d : Fault := { id := "7aca46d8e49d", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-030-0500», "8", some 7⟩, words := "ORS 406.410", evidence := .inactive States.OR.Code.T406.«s406.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-032-0110/7: the provision cited is repealed or renumbered -/
noncomputable def f_c5f21065db75 : Fault := { id := "c5f21065db75", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-032-0110», "7", some 6⟩, words := "ORS 406.410", evidence := .inactive States.OR.Code.T406.«s406.410» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t330/s330-062-0040: the provision cited is repealed or renumbered -/
noncomputable def f_4b835bba7c36 : Fault := { id := "4b835bba7c36", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-062-0040», "", none⟩, words := "ORS 407.010", evidence := .inactive States.OR.Code.T407.«s407.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t330/s330-062-0045/2: the provision cited is repealed or renumbered -/
noncomputable def f_9c38ac50212b : Fault := { id := "9c38ac50212b", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-062-0045», "2", some 1⟩, words := "ORS 407.010", evidence := .inactive States.OR.Code.T407.«s407.010» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t330/s330-062-0040: the provision cited is repealed or renumbered -/
noncomputable def f_0b6340966510 : Fault := { id := "0b6340966510", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-062-0040», "", none⟩, words := "ORS 407.055", evidence := .inactive States.OR.Code.T407.«s407.055» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t274/s274-031-0001: the provision cited is repealed or renumbered -/
noncomputable def f_e3a283eb5e24 : Fault := { id := "e3a283eb5e24", kind := .refToInactive, site := ⟨States.OR.Admin.T274.«s274-031-0001», "", none⟩, words := "408.095", evidence := .inactive States.OR.Code.T408.«s408.095» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-005-0035/3: the provision cited is repealed or renumbered -/
noncomputable def f_a548b2892861 : Fault := { id := "a548b2892861", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-005-0035», "3", some 5⟩, words := "ORS 411.117", evidence := .inactive States.OR.Code.T411.«s411.117» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t414/s414-175-0097/1: the provision cited is repealed or renumbered -/
noncomputable def f_e5feea9c3409 : Fault := { id := "e5feea9c3409", kind := .refToInactive, site := ⟨States.OR.Admin.T414.«s414-175-0097», "1", some 0⟩, words := "ORS 411.117", evidence := .inactive States.OR.Code.T411.«s411.117» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-039-0010/33: the provision cited is repealed or renumbered -/
noncomputable def f_4d642c885a48 : Fault := { id := "4d642c885a48", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-039-0010», "33", some 43⟩, words := "ORS 411.375", evidence := .inactive States.OR.Code.T411.«s411.375» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-072-0020/3: the provision cited is repealed or renumbered -/
noncomputable def f_705514afe1ad : Fault := { id := "705514afe1ad", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-072-0020», "3", some 2⟩, words := "ORS 412.099", evidence := .inactive States.OR.Code.T412.«s412.099» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t461/s461-135-0839/1: the provision cited is repealed or renumbered -/
noncomputable def f_635f759a3b64 : Fault := { id := "635f759a3b64", kind := .refToInactive, site := ⟨States.OR.Admin.T461.«s461-135-0839», "1", some 0⟩, words := "412.600", evidence := .inactive States.OR.Code.T412.«s412.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t461/s461-135-0839/1: the provision cited is repealed or renumbered -/
noncomputable def f_63f29410d3d8 : Fault := { id := "63f29410d3d8", kind := .refToInactive, site := ⟨States.OR.Admin.T461.«s461-135-0839», "1", some 0⟩, words := "413.200", evidence := .inactive States.OR.Code.T413.«s413.200» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t830/s830-040-0090/4/a: the provision cited is repealed or renumbered -/
noncomputable def f_aa100f6d74d4 : Fault := { id := "aa100f6d74d4", kind := .refToInactive, site := ⟨States.OR.Admin.T830.«s830-040-0090», "4/a", some 6⟩, words := "ORS 413.825", evidence := .inactive States.OR.Code.T413.«s413.825» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t830/s830-040-0090/4/c: the provision cited is not in the official text -/
noncomputable def f_5a60e6f5c28b : Fault := { id := "5a60e6f5c28b", kind := .refToInactive, site := ⟨States.OR.Admin.T830.«s830-040-0090», "4/c", some 8⟩, words := "ORS 413.825(1)", evidence := .inactive States.OR.Code.T413.«s413.825» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t830/s830-040-0090/7: the provision cited is not in the official text -/
noncomputable def f_c278da8c7aa3 : Fault := { id := "c278da8c7aa3", kind := .refToInactive, site := ⟨States.OR.Admin.T830.«s830-040-0090», "7", some 14⟩, words := "ORS 413.825(2)", evidence := .inactive States.OR.Code.T413.«s413.825» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-015-0000/2: the provision cited is repealed or renumbered -/
noncomputable def f_12a6e2838169 : Fault := { id := "12a6e2838169", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-015-0000», "2", some 1⟩, words := "414.085", evidence := .inactive States.OR.Code.T414.«s414.085» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t461/s461-135-0839/1: the provision cited is repealed or renumbered -/
noncomputable def f_8f4ee08d8266 : Fault := { id := "8f4ee08d8266", kind := .refToInactive, site := ⟨States.OR.Admin.T461.«s461-135-0839», "1", some 0⟩, words := "414.105", evidence := .inactive States.OR.Code.T414.«s414.105» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-136-3120/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_b4ec92262b9a : Fault := { id := "b4ec92262b9a", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-136-3120», "3/c", some 7⟩, words := "ORS 414.420", evidence := .inactive States.OR.Code.T414.«s414.420» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-136-3120/3/c: the provision cited is repealed or renumbered -/
noncomputable def f_d93a7411da2c : Fault := { id := "d93a7411da2c", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-136-3120», "3/c", some 7⟩, words := "414.424", evidence := .inactive States.OR.Code.T414.«s414.424» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-019-0105/46: the provision cited is repealed or renumbered -/
noncomputable def f_a2f51fe1626d : Fault := { id := "a2f51fe1626d", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-019-0105», "46", some 60⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-021-0110/9: the provision cited is repealed or renumbered -/
noncomputable def f_d4379f8bcf3f : Fault := { id := "d4379f8bcf3f", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-021-0110», "9", some 8⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-022-0105/19: the provision cited is repealed or renumbered -/
noncomputable def f_83af0e596715 : Fault := { id := "83af0e596715", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-022-0105», "19", some 18⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-035-0105/19: the provision cited is repealed or renumbered -/
noncomputable def f_840b166d3184 : Fault := { id := "840b166d3184", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-035-0105», "19", some 26⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-060-0105/14: the provision cited is repealed or renumbered -/
noncomputable def f_e75ae9aafaac : Fault := { id := "e75ae9aafaac", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-060-0105», "14", some 19⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t309/s309-091-0005/7: the provision cited is repealed or renumbered -/
noncomputable def f_2d8deb2b1028 : Fault := { id := "2d8deb2b1028", kind := .refToInactive, site := ⟨States.OR.Admin.T309.«s309-091-0005», "7", some 6⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3520/4: the provision cited is repealed or renumbered -/
noncomputable def f_99b8ef445186 : Fault := { id := "99b8ef445186", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3520», "4", some 3⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3715/1: the provision cited is repealed or renumbered -/
noncomputable def f_105d4ab67e46 : Fault := { id := "105d4ab67e46", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3715», "1", some 0⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-050-0105/21: the provision cited is repealed or renumbered -/
noncomputable def f_1ad9216c326b : Fault := { id := "1ad9216c326b", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-050-0105», "21", some 20⟩, words := "ORS 414.625", evidence := .inactive States.OR.Code.T414.«s414.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3520/4: the provision cited is repealed or renumbered -/
noncomputable def f_50090cc1cc5e : Fault := { id := "50090cc1cc5e", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3520», "4", some 3⟩, words := "414.635", evidence := .inactive States.OR.Code.T414.«s414.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3555/1: the provision cited is repealed or renumbered -/
noncomputable def f_111a5f795d3c : Fault := { id := "111a5f795d3c", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3555», "1", some 0⟩, words := "ORS 414.635", evidence := .inactive States.OR.Code.T414.«s414.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3555/5: the provision cited is repealed or renumbered -/
noncomputable def f_c172ccaffa17 : Fault := { id := "c172ccaffa17", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3555», "5", some 14⟩, words := "ORS 414.635", evidence := .inactive States.OR.Code.T414.«s414.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3560/1: the provision cited is repealed or renumbered -/
noncomputable def f_f3f82f722094 : Fault := { id := "f3f82f722094", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3560», "1", some 0⟩, words := "ORS 414.635", evidence := .inactive States.OR.Code.T414.«s414.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3560/4: the provision cited is repealed or renumbered -/
noncomputable def f_57bd1ed9de12 : Fault := { id := "57bd1ed9de12", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3560», "4", some 16⟩, words := "ORS 414.635", evidence := .inactive States.OR.Code.T414.«s414.635» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3520/4: the provision cited is repealed or renumbered -/
noncomputable def f_3ea779e6b440 : Fault := { id := "3ea779e6b440", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3520», "4", some 3⟩, words := "414.638", evidence := .inactive States.OR.Code.T414.«s414.638» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3705/24: the provision cited is repealed or renumbered -/
noncomputable def f_de8d12d47f5e : Fault := { id := "de8d12d47f5e", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3705», "24", some 84⟩, words := "ORS 414.638", evidence := .inactive States.OR.Code.T414.«s414.638» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t410/s410-141-3520/4: the provision cited is repealed or renumbered -/
noncomputable def f_ddc13236220e : Fault := { id := "ddc13236220e", kind := .refToInactive, site := ⟨States.OR.Admin.T410.«s410-141-3520», "4", some 3⟩, words := "414.653", evidence := .inactive States.OR.Code.T414.«s414.653» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t943/s943-120-0100/7: the provision cited is repealed or renumbered -/
noncomputable def f_b26bdb487b09 : Fault := { id := "b26bdb487b09", kind := .refToInactive, site := ⟨States.OR.Admin.T943.«s943-120-0100», "7", some 6⟩, words := "ORS 414.679", evidence := .inactive States.OR.Code.T414.«s414.679» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-120-0300/12: the provision cited is repealed or renumbered -/
noncomputable def f_0501e86da1cc : Fault := { id := "0501e86da1cc", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-120-0300», "12", some 27⟩, words := "ORS 414.705 to 414.750", evidence := .inactive States.OR.Code.T414.«s414.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t943/s943-120-0300/2: the provision cited is repealed or renumbered -/
noncomputable def f_adbaf5c428c0 : Fault := { id := "adbaf5c428c0", kind := .refToInactive, site := ⟨States.OR.Admin.T943.«s943-120-0300», "2", some 17⟩, words := "ORS 414.705 to 414.750", evidence := .inactive States.OR.Code.T414.«s414.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-100-0105/2/a/C: the provision cited is repealed or renumbered -/
noncomputable def f_3bd4e45d13b3 : Fault := { id := "3bd4e45d13b3", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-100-0105», "2/a/C", some 7⟩, words := "ORS 414.736", evidence := .inactive States.OR.Code.T414.«s414.736» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t414/s414.654/2: Live reference to ORS 414.746, which was repealed in 2013. -/
noncomputable def f_abef762b24ef : Fault := { id := "abef762b24ef", kind := .refToInactive, site := ⟨States.OR.Code.T414.«s414.654», "2", some 5⟩, words := "414.746", evidence := .inactive States.OR.Code.T414.«s414.746» "", note := "Live reference to ORS 414.746, which was repealed in 2013." }
/-- /us/or/admin/t943/s943-014-0015/1/c: the provision cited is repealed or renumbered -/
noncomputable def f_b183f8a76749 : Fault := { id := "b183f8a76749", kind := .refToInactive, site := ⟨States.OR.Admin.T943.«s943-014-0015», "1/c", some 3⟩, words := "ORS 414.841 to 414.864", evidence := .inactive States.OR.Code.T414.«s414.841» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t419/s419-240-0110/25/d: the provision cited is repealed or renumbered -/
noncomputable def f_63d118166ba1 : Fault := { id := "63d118166ba1", kind := .refToInactive, site := ⟨States.OR.Admin.T419.«s419-240-0110», "25/d", some 32⟩, words := "ORS 416.400 to 416.465", evidence := .inactive States.OR.Code.T416.«s416.400» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t213/s213-050-0055/6: the provision cited is repealed or renumbered -/
noncomputable def f_d6cbe2ac5695 : Fault := { id := "d6cbe2ac5695", kind := .refToInactive, site := ⟨States.OR.Admin.T213.«s213-050-0055», "6", some 5⟩, words := "ORS 417.845", evidence := .inactive States.OR.Code.T417.«s417.845» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-120-0100/5: the provision cited is repealed or renumbered -/
noncomputable def f_31a6155757cb : Fault := { id := "31a6155757cb", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-120-0100», "5", some 4⟩, words := "418.130", evidence := .inactive States.OR.Code.T418.«s418.130» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-005-0035/3: the provision cited is repealed or renumbered -/
noncomputable def f_5730603993a8 : Fault := { id := "5730603993a8", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-005-0035», "3", some 5⟩, words := "418.130", evidence := .inactive States.OR.Code.T418.«s418.130» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/2/xxxx: the provision cited is repealed or renumbered -/
noncomputable def f_6684a132aecb : Fault := { id := "6684a132aecb", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "2/xxxx", some 161⟩, words := "ORS 418.130", evidence := .inactive States.OR.Code.T418.«s418.130» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t943/s943-120-0100/7: the provision cited is repealed or renumbered -/
noncomputable def f_58b6600ddfa8 : Fault := { id := "58b6600ddfa8", kind := .refToInactive, site := ⟨States.OR.Admin.T943.«s943-120-0100», "7", some 6⟩, words := "418.130", evidence := .inactive States.OR.Code.T418.«s418.130» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t575/s575-007-0280/2/iiiii: the provision cited is repealed or renumbered -/
noncomputable def f_1d1364adeecc : Fault := { id := "1d1364adeecc", kind := .refToInactive, site := ⟨States.OR.Admin.T575.«s575-007-0280», "2/iiiii", some 162⟩, words := "ORS 418.140", evidence := .inactive States.OR.Code.T418.«s418.140» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-120-0300/8/p: the provision cited is repealed or renumbered -/
noncomputable def f_cf808b31e5b9 : Fault := { id := "cf808b31e5b9", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-120-0300», "8/p", some 23⟩, words := "418.187 to 418.970", evidence := .inactive States.OR.Code.T418.«s418.187» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t715/s715-102-0025/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_c037a33828f0 : Fault := { id := "c037a33828f0", kind := .refToInactive, site := ⟨States.OR.Admin.T715.«s715-102-0025», "1/a", some 1⟩, words := "ORS 418.653", evidence := .inactive States.OR.Code.T418.«s418.653» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t581/s581-021-0380/4: the provision cited is repealed or renumbered -/
noncomputable def f_4523a372d70a : Fault := { id := "4523a372d70a", kind := .refToInactive, site := ⟨States.OR.Admin.T581.«s581-021-0380», "4", some 7⟩, words := "ORS 418.750 to 418.760", evidence := .inactive States.OR.Code.T418.«s418.750» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t836/s836-042-0425/2: the provision cited is repealed or renumbered -/
noncomputable def f_83bc3ee65d4b : Fault := { id := "83bc3ee65d4b", kind := .refToInactive, site := ⟨States.OR.Admin.T836.«s836-042-0425», "2", some 1⟩, words := "ORS 418.805 to 418.885", evidence := .inactive States.OR.Code.T418.«s418.805» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-115-0000/28: the provision cited is repealed or renumbered -/
noncomputable def f_14e6206cb4fc : Fault := { id := "14e6206cb4fc", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-115-0000», "28", some 34⟩, words := "ORS 419.004", evidence := .inactive States.OR.Code.T419.«s419.004» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-010-0000/20: the provision cited is repealed or renumbered -/
noncomputable def f_ca34219a512b : Fault := { id := "ca34219a512b", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-010-0000», "20", some 31⟩, words := "ORS 419A.170", evidence := .inactive States.OR.Code.T419A.«s419A.170» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-105-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_76e5474276e3 : Fault := { id := "76e5474276e3", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-105-0010», "2", some 1⟩, words := "ORS 419A.170", evidence := .inactive States.OR.Code.T419A.«s419A.170» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-017-0080/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_6aaa386aff37 : Fault := { id := "6aaa386aff37", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-017-0080», "2/b", some 9⟩, words := "ORS 419B.024", evidence := .inactive States.OR.Code.T419B.«s419B.024» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-017-0095: the provision cited is repealed or renumbered -/
noncomputable def f_b07dad57cd8b : Fault := { id := "b07dad57cd8b", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-017-0095», "", none⟩, words := "ORS 419B.024", evidence := .inactive States.OR.Code.T419B.«s419B.024» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t413/s413-070-1080/2/e: the provision cited is not in the official text -/
noncomputable def f_e3a335e9132b : Fault := { id := "e3a335e9132b", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-070-1080», "2/e", some 9⟩, words := "ORS 419B.354 (3)", evidence := .inactive States.OR.Code.T419B.«s419B.354» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t413/s413-095-0030/2/a: the provision cited is not in the official text -/
noncomputable def f_eb5fba5e3514 : Fault := { id := "eb5fba5e3514", kind := .refToInactive, site := ⟨States.OR.Admin.T413.«s413-095-0030», "2/a", some 18⟩, words := "ORS 419B.354(3)", evidence := .inactive States.OR.Code.T419B.«s419B.354» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t333/s333-025-0100/33/a: the provision cited is repealed or renumbered -/
noncomputable def f_3a5c52c1cc0e : Fault := { id := "3a5c52c1cc0e", kind := .refToInactive, site := ⟨States.OR.Admin.T333.«s333-025-0100», "33/a", some 85⟩, words := "419B.370", evidence := .inactive States.OR.Code.T419B.«s419B.370» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t407/s407-050-0005/14/a: the provision cited is repealed or renumbered -/
noncomputable def f_1d341c39a673 : Fault := { id := "1d341c39a673", kind := .refToInactive, site := ⟨States.OR.Admin.T407.«s407-050-0005», "14/a", some 22⟩, words := "419B.370", evidence := .inactive States.OR.Code.T419B.«s419B.370» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-018-0020/2: the provision cited is repealed or renumbered -/
noncomputable def f_59ca73a2d0f4 : Fault := { id := "59ca73a2d0f4", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-018-0020», "2", some 1⟩, words := "419C.600", evidence := .inactive States.OR.Code.T419C.«s419C.600» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-119-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_1277044c30f8 : Fault := { id := "1277044c30f8", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-119-0005», "1", some 0⟩, words := "421.095", evidence := .inactive States.OR.Code.T421.«s421.095» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-119-0005/3: the provision cited is repealed or renumbered -/
noncomputable def f_4fcf54799ce4 : Fault := { id := "4fcf54799ce4", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-119-0005», "3", some 2⟩, words := "ORS 421.095", evidence := .inactive States.OR.Code.T421.«s421.095» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t291/s291-163-0010: the provision cited is not in the official text -/
noncomputable def f_04cffadf8b16 : Fault := { id := "04cffadf8b16", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-163-0010», "", none⟩, words := "421.310(1)", evidence := .inactive States.OR.Code.T421.«s421.310» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t291/s291-163-0010/1: the provision cited is not in the official text -/
noncomputable def f_19fa3efffe4b : Fault := { id := "19fa3efffe4b", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-163-0010», "1", some 0⟩, words := "421.310(1)", evidence := .inactive States.OR.Code.T421.«s421.310» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t291/s291-163-0020: the provision cited is not in the official text -/
noncomputable def f_7717220a7f5f : Fault := { id := "7717220a7f5f", kind := .refToInactive, site := ⟨States.OR.Admin.T291.«s291-163-0020», "", none⟩, words := "421.310(1)", evidence := .inactive States.OR.Code.T421.«s421.310» "", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_7d83c72bce24, f_877937df8b29, f_b5b2ad3b00eb, f_a6589dcbfde4, f_248972ae3731, f_330c71228b39, f_be8d1d2f52a6, f_783543c45966, f_4f65399bfb25, f_45c45e997173].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_9d7103b468af, f_6717fb5b04de, f_9964b8d493d0, f_b1e08602ec6d, f_cd2a8cb5cfde, f_430265cff4a7, f_7bbb273dd1c4, f_18fde6cf0370, f_30b03d3f8a20, f_0ae85e38e4c8].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_6e25062e90bb, f_54214440706b, f_f1bdc758605d, f_5dd8cfbf1613, f_ceae81168805, f_3bd0da3ff910, f_cd1d54ecabfe, f_349b3c331ac8, f_4de79cb6f087, f_e399f9d66087].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_c13833f6f97b, f_87db0d5c2163, f_7aca46d8e49d, f_c5f21065db75, f_4b835bba7c36, f_9c38ac50212b, f_0b6340966510, f_e3a283eb5e24, f_a548b2892861, f_e5feea9c3409].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_4d642c885a48, f_705514afe1ad, f_635f759a3b64, f_63f29410d3d8, f_aa100f6d74d4, f_5a60e6f5c28b, f_c278da8c7aa3, f_12a6e2838169, f_8f4ee08d8266, f_b4ec92262b9a].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_d93a7411da2c, f_a2f51fe1626d, f_d4379f8bcf3f, f_83af0e596715, f_840b166d3184, f_e75ae9aafaac, f_2d8deb2b1028, f_99b8ef445186, f_105d4ab67e46, f_1ad9216c326b].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_50090cc1cc5e, f_111a5f795d3c, f_c172ccaffa17, f_f3f82f722094, f_57bd1ed9de12, f_3ea779e6b440, f_de8d12d47f5e, f_ddc13236220e, f_b26bdb487b09, f_0501e86da1cc].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_adbaf5c428c0, f_3bd4e45d13b3, f_abef762b24ef, f_b183f8a76749, f_63d118166ba1, f_d6cbe2ac5695, f_31a6155757cb, f_5730603993a8, f_6684a132aecb, f_58b6600ddfa8].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_1d1364adeecc, f_cf808b31e5b9, f_c037a33828f0, f_4523a372d70a, f_83bc3ee65d4b, f_14e6206cb4fc, f_ca34219a512b, f_76e5474276e3, f_6aaa386aff37, f_b07dad57cd8b].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_e3a335e9132b, f_eb5fba5e3514, f_3a5c52c1cc0e, f_1d341c39a673, f_59ca73a2d0f4, f_1277044c30f8, f_4fcf54799ce4, f_04cffadf8b16, f_19fa3efffe4b, f_7717220a7f5f].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_7d83c72bce24, f_877937df8b29, f_b5b2ad3b00eb, f_a6589dcbfde4, f_248972ae3731, f_330c71228b39, f_be8d1d2f52a6, f_783543c45966, f_4f65399bfb25, f_45c45e997173, f_9d7103b468af, f_6717fb5b04de, f_9964b8d493d0, f_b1e08602ec6d, f_cd2a8cb5cfde, f_430265cff4a7, f_7bbb273dd1c4, f_18fde6cf0370, f_30b03d3f8a20, f_0ae85e38e4c8, f_6e25062e90bb, f_54214440706b, f_f1bdc758605d, f_5dd8cfbf1613, f_ceae81168805, f_3bd0da3ff910, f_cd1d54ecabfe, f_349b3c331ac8, f_4de79cb6f087, f_e399f9d66087, f_c13833f6f97b, f_87db0d5c2163, f_7aca46d8e49d, f_c5f21065db75, f_4b835bba7c36, f_9c38ac50212b, f_0b6340966510, f_e3a283eb5e24, f_a548b2892861, f_e5feea9c3409, f_4d642c885a48, f_705514afe1ad, f_635f759a3b64, f_63f29410d3d8, f_aa100f6d74d4, f_5a60e6f5c28b, f_c278da8c7aa3, f_12a6e2838169, f_8f4ee08d8266, f_b4ec92262b9a, f_d93a7411da2c, f_a2f51fe1626d, f_d4379f8bcf3f, f_83af0e596715, f_840b166d3184, f_e75ae9aafaac, f_2d8deb2b1028, f_99b8ef445186, f_105d4ab67e46, f_1ad9216c326b, f_50090cc1cc5e, f_111a5f795d3c, f_c172ccaffa17, f_f3f82f722094, f_57bd1ed9de12, f_3ea779e6b440, f_de8d12d47f5e, f_ddc13236220e, f_b26bdb487b09, f_0501e86da1cc, f_adbaf5c428c0, f_3bd4e45d13b3, f_abef762b24ef, f_b183f8a76749, f_63d118166ba1, f_d6cbe2ac5695, f_31a6155757cb, f_5730603993a8, f_6684a132aecb, f_58b6600ddfa8, f_1d1364adeecc, f_cf808b31e5b9, f_c037a33828f0, f_4523a372d70a, f_83bc3ee65d4b, f_14e6206cb4fc, f_ca34219a512b, f_76e5474276e3, f_6aaa386aff37, f_b07dad57cd8b, f_e3a335e9132b, f_eb5fba5e3514, f_3a5c52c1cc0e, f_1d341c39a673, f_59ca73a2d0f4, f_1277044c30f8, f_4fcf54799ce4, f_04cffadf8b16, f_19fa3efffe4b, f_7717220a7f5f]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_7d83c72bce24, f_877937df8b29, f_b5b2ad3b00eb, f_a6589dcbfde4, f_248972ae3731, f_330c71228b39, f_be8d1d2f52a6, f_783543c45966, f_4f65399bfb25, f_45c45e997173, f_9d7103b468af, f_6717fb5b04de, f_9964b8d493d0, f_b1e08602ec6d, f_cd2a8cb5cfde, f_430265cff4a7, f_7bbb273dd1c4, f_18fde6cf0370, f_30b03d3f8a20, f_0ae85e38e4c8, f_6e25062e90bb, f_54214440706b, f_f1bdc758605d, f_5dd8cfbf1613, f_ceae81168805, f_3bd0da3ff910, f_cd1d54ecabfe, f_349b3c331ac8, f_4de79cb6f087, f_e399f9d66087, f_c13833f6f97b, f_87db0d5c2163, f_7aca46d8e49d, f_c5f21065db75, f_4b835bba7c36, f_9c38ac50212b, f_0b6340966510, f_e3a283eb5e24, f_a548b2892861, f_e5feea9c3409, f_4d642c885a48, f_705514afe1ad, f_635f759a3b64, f_63f29410d3d8, f_aa100f6d74d4, f_5a60e6f5c28b, f_c278da8c7aa3, f_12a6e2838169, f_8f4ee08d8266, f_b4ec92262b9a, f_d93a7411da2c, f_a2f51fe1626d, f_d4379f8bcf3f, f_83af0e596715, f_840b166d3184, f_e75ae9aafaac, f_2d8deb2b1028, f_99b8ef445186, f_105d4ab67e46, f_1ad9216c326b, f_50090cc1cc5e, f_111a5f795d3c, f_c172ccaffa17, f_f3f82f722094, f_57bd1ed9de12, f_3ea779e6b440, f_de8d12d47f5e, f_ddc13236220e, f_b26bdb487b09, f_0501e86da1cc, f_adbaf5c428c0, f_3bd4e45d13b3, f_abef762b24ef, f_b183f8a76749, f_63d118166ba1, f_d6cbe2ac5695, f_31a6155757cb, f_5730603993a8, f_6684a132aecb, f_58b6600ddfa8, f_1d1364adeecc, f_cf808b31e5b9, f_c037a33828f0, f_4523a372d70a, f_83bc3ee65d4b, f_14e6206cb4fc, f_ca34219a512b, f_76e5474276e3, f_6aaa386aff37, f_b07dad57cd8b, f_e3a335e9132b, f_eb5fba5e3514, f_3a5c52c1cc0e, f_1d341c39a673, f_59ca73a2d0f4, f_1277044c30f8, f_4fcf54799ce4, f_04cffadf8b16, f_19fa3efffe4b, f_7717220a7f5f].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F11
