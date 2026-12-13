import UsLaw.Kernel.Fault
import States.OR.Admin.T161.S0
import States.OR.Admin.T331.S0
import States.OR.Admin.T332.S0
import States.OR.Admin.T340.S3
import States.OR.Admin.T436.S0
import States.OR.Admin.T437.S0
import States.OR.Admin.T437.S1
import States.OR.Admin.T438.S0
import States.OR.Admin.T441.S0
import States.OR.Admin.T471.S0
import States.OR.Admin.T603.S1
import States.OR.Admin.T603.S4
import States.OR.Admin.T715.S0
import States.OR.Admin.T800.S0
import States.OR.Admin.T806.S0
import States.OR.Admin.T808.S0
import States.OR.Admin.T811.S0
import States.OR.Admin.T820.S0
import States.OR.Admin.T836.S1
import States.OR.Admin.T839.S1
import States.OR.Admin.T847.S0
import States.OR.Admin.T848.S0
import States.OR.Admin.T850.S0
import States.OR.Admin.T851.S0
import States.OR.Admin.T853.S0
import States.OR.Admin.T855.S0
import States.OR.Admin.T855.S1
import States.OR.Admin.T863.S0
import States.OR.Admin.T875.S0
import States.OR.Admin.T877.S0
import States.OR.Admin.T918.S0
import States.OR.Code.T645.Index
import States.OR.Code.T646.Index
import States.OR.Code.T647.Index
import States.OR.Code.T648.Index
import States.OR.Code.T649.Index
import States.OR.Code.T65.Index
import States.OR.Code.T653.Index
import States.OR.Code.T654.Index
import States.OR.Code.T655.Index
import States.OR.Code.T656.Index
import States.OR.Code.T659.Index
import States.OR.Code.T662.Index
import States.OR.Code.T663.Index
import States.OR.Code.T670.Index
import States.OR.Code.T671.Index
import States.OR.Code.T672.Index
import States.OR.Code.T673.Index
import States.OR.Code.T674.Index
import States.OR.Code.T675.Index
import States.OR.Code.T676.Index
import States.OR.Code.T677.Index
import States.OR.Code.T678.Index
import States.OR.Code.T68.Index
import States.OR.Code.T680.Index
import States.OR.Code.T686.Index
import States.OR.Code.T687.Index
import States.OR.Code.T688.Index
import States.OR.Code.T689.Index
import States.OR.Code.T69.Index

namespace States.OR.Faults.AuthorityMissing.F5
open UsLaw

/-- /us/or/admin/t603/s603-076-0017: the statute cited as authority is not in the official text -/
noncomputable def f_eca28e304198 : Fault := { id := "eca28e304198", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0017», "", none⟩, words := "645.515", evidence := .notAmong "515" "/us/or/code/t645/s645." States.OR.Code.T645.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t437/s437-003-0080: the statute cited as authority is not in the official text -/
noncomputable def f_a2061c236489 : Fault := { id := "a2061c236489", kind := .authorityMissing, site := ⟨States.OR.Admin.T437.«s437-003-0080», "", none⟩, words := "646.716(2)", evidence := .notAmong "716" "/us/or/code/t646/s646." States.OR.Code.T646.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t161/s161-020-0160: the statute cited as authority is not in the official text -/
noncomputable def f_0ee6981a1b67 : Fault := { id := "0ee6981a1b67", kind := .authorityMissing, site := ⟨States.OR.Admin.T161.«s161-020-0160», "", none⟩, words := "647.310", evidence := .notAmong "310" "/us/or/code/t647/s647." States.OR.Code.T647.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t811/s811-010-0045: the statute cited as authority is not in the official text -/
noncomputable def f_8c757a0a503b : Fault := { id := "8c757a0a503b", kind := .authorityMissing, site := ⟨States.OR.Admin.T811.«s811-010-0045», "", none⟩, words := "648.150", evidence := .notAmong "150" "/us/or/code/t648/s648." States.OR.Code.T648.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t715/s715-011-0075: the statute cited as authority is not in the official text -/
noncomputable def f_b1890f6e0bf5 : Fault := { id := "b1890f6e0bf5", kind := .authorityMissing, site := ⟨States.OR.Admin.T715.«s715-011-0075», "", none⟩, words := "648.596", evidence := .notAmong "596" "/us/or/code/t648/s648." States.OR.Code.T648.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t715/s715-011-0085: the statute cited as authority is not in the official text -/
noncomputable def f_a710ca06ead7 : Fault := { id := "a710ca06ead7", kind := .authorityMissing, site := ⟨States.OR.Admin.T715.«s715-011-0085», "", none⟩, words := "648.596", evidence := .notAmong "596" "/us/or/code/t648/s648." States.OR.Code.T648.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-0570: the statute cited as authority is not in the official text -/
noncomputable def f_865ae2c21123 : Fault := { id := "865ae2c21123", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-0570», "", none⟩, words := "649.046", evidence := .notAmong "046" "/us/or/code/t649/s649." States.OR.Code.T649.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-135-0090: the statute cited as authority is not in the official text -/
noncomputable def f_9a271a8b269c : Fault := { id := "9a271a8b269c", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-135-0090», "", none⟩, words := "65.003", evidence := .notAmong "003" "/us/or/code/t65/s65." States.OR.Code.T65.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t839/s839-021-0285: the statute cited as authority is not in the official text -/
noncomputable def f_d33e4d38f706 : Fault := { id := "d33e4d38f706", kind := .authorityMissing, site := ⟨States.OR.Admin.T839.«s839-021-0285», "", none⟩, words := "653.252", evidence := .notAmong "252" "/us/or/code/t653/s653." States.OR.Code.T653.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t437/s437-001-0015: the statute cited as authority is not in the official text -/
noncomputable def f_7fc51175b5b7 : Fault := { id := "7fc51175b5b7", kind := .authorityMissing, site := ⟨States.OR.Admin.T437.«s437-001-0015», "", none⟩, words := "654.326", evidence := .notAmong "326" "/us/or/code/t654/s654." States.OR.Code.T654.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t437/s437-001-0055: the statute cited as authority is not in the official text -/
noncomputable def f_c9015e8d63e8 : Fault := { id := "c9015e8d63e8", kind := .authorityMissing, site := ⟨States.OR.Admin.T437.«s437-001-0055», "", none⟩, words := "654.326", evidence := .notAmong "326" "/us/or/code/t654/s654." States.OR.Code.T654.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t437/s437-001-0057: the statute cited as authority is not in the official text -/
noncomputable def f_8fb8a6a151ea : Fault := { id := "8fb8a6a151ea", kind := .authorityMissing, site := ⟨States.OR.Admin.T437.«s437-001-0057», "", none⟩, words := "654.326", evidence := .notAmong "326" "/us/or/code/t654/s654." States.OR.Code.T654.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t437/s437-001-0420: the statute cited as authority is not in the official text -/
noncomputable def f_87556355e378 : Fault := { id := "87556355e378", kind := .authorityMissing, site := ⟨States.OR.Admin.T437.«s437-001-0420», "", none⟩, words := "654.326", evidence := .notAmong "326" "/us/or/code/t654/s654." States.OR.Code.T654.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t438/s438-085-0750: the statute cited as authority is not in the official text -/
noncomputable def f_cf03b50b993a : Fault := { id := "cf03b50b993a", kind := .authorityMissing, site := ⟨States.OR.Admin.T438.«s438-085-0750», "", none⟩, words := "655.726(4)", evidence := .notAmong "726" "/us/or/code/t655/s655." States.OR.Code.T655.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t436/s436-009-0005: the statute cited as authority is not in the official text -/
noncomputable def f_d7bbaa28f647 : Fault := { id := "d7bbaa28f647", kind := .authorityMissing, site := ⟨States.OR.Admin.T436.«s436-009-0005», "", none⟩, words := "656.000", evidence := .notAmong "000" "/us/or/code/t656/s656." States.OR.Code.T656.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t436/s436-010-0005: the statute cited as authority is not in the official text -/
noncomputable def f_840054531bc2 : Fault := { id := "840054531bc2", kind := .authorityMissing, site := ⟨States.OR.Admin.T436.«s436-010-0005», "", none⟩, words := "656.000", evidence := .notAmong "000" "/us/or/code/t656/s656." States.OR.Code.T656.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t836/s836-043-0071: the statute cited as authority is not in the official text -/
noncomputable def f_6e2ce5585976 : Fault := { id := "6e2ce5585976", kind := .authorityMissing, site := ⟨States.OR.Admin.T836.«s836-043-0071», "", none⟩, words := "656.527", evidence := .notAmong "527" "/us/or/code/t656/s656." States.OR.Code.T656.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t438/s438-005-0065: the statute cited as authority is not in the official text -/
noncomputable def f_d6805d29c430 : Fault := { id := "d6805d29c430", kind := .authorityMissing, site := ⟨States.OR.Admin.T438.«s438-005-0065», "", none⟩, words := "656.543", evidence := .notAmong "543" "/us/or/code/t656/s656." States.OR.Code.T656.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t438/s438-011-0010: the statute cited as authority is not in the official text -/
noncomputable def f_3bb241dbade6 : Fault := { id := "3bb241dbade6", kind := .authorityMissing, site := ⟨States.OR.Admin.T438.«s438-011-0010», "", none⟩, words := "656.594", evidence := .notAmong "594" "/us/or/code/t656/s656." States.OR.Code.T656.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t715/s715-011-0005: the statute cited as authority is not in the official text -/
noncomputable def f_24f6493804a5 : Fault := { id := "24f6493804a5", kind := .authorityMissing, site := ⟨States.OR.Admin.T715.«s715-011-0005», "", none⟩, words := "659.853", evidence := .notAmong "853" "/us/or/code/t659/s659." States.OR.Code.T659.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-082-0010: the statute cited as authority is not in the official text -/
noncomputable def f_161b5106e687 : Fault := { id := "161b5106e687", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-082-0010», "", none⟩, words := "662.360", evidence := .notAmong "360" "/us/or/code/t662/s662." States.OR.Code.T662.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-082-0020: the statute cited as authority is not in the official text -/
noncomputable def f_4a49746b0363 : Fault := { id := "4a49746b0363", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-082-0020», "", none⟩, words := "662.360", evidence := .notAmong "360" "/us/or/code/t662/s662." States.OR.Code.T662.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0115: the statute cited as authority is not in the official text -/
noncomputable def f_a992e99dc9fe : Fault := { id := "a992e99dc9fe", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0115», "", none⟩, words := "663.055", evidence := .notAmong "055" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0115: the statute cited as authority is not in the official text -/
noncomputable def f_29fd0902dfeb : Fault := { id := "29fd0902dfeb", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0115», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0116: the statute cited as authority is not in the official text -/
noncomputable def f_b992ee97beeb : Fault := { id := "b992ee97beeb", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0116», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0117: the statute cited as authority is not in the official text -/
noncomputable def f_e5afb3576741 : Fault := { id := "e5afb3576741", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0117», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0120: the statute cited as authority is not in the official text -/
noncomputable def f_6ec7cd84fe35 : Fault := { id := "6ec7cd84fe35", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0120», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0125: the statute cited as authority is not in the official text -/
noncomputable def f_0d1ddf40a909 : Fault := { id := "0d1ddf40a909", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0125», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0130: the statute cited as authority is not in the official text -/
noncomputable def f_f6c823fa82b9 : Fault := { id := "f6c823fa82b9", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0130», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0140: the statute cited as authority is not in the official text -/
noncomputable def f_499718968d74 : Fault := { id := "499718968d74", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0140», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0160: the statute cited as authority is not in the official text -/
noncomputable def f_20b1b42c856d : Fault := { id := "20b1b42c856d", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0160», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0170: the statute cited as authority is not in the official text -/
noncomputable def f_af63d48f674d : Fault := { id := "af63d48f674d", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0170», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0180: the statute cited as authority is not in the official text -/
noncomputable def f_e4ef7563c28d : Fault := { id := "e4ef7563c28d", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0180», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0190: the statute cited as authority is not in the official text -/
noncomputable def f_bfa1e681d173 : Fault := { id := "bfa1e681d173", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0190», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0200: the statute cited as authority is not in the official text -/
noncomputable def f_8c4930e95754 : Fault := { id := "8c4930e95754", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0200», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0210: the statute cited as authority is not in the official text -/
noncomputable def f_06b606831ff6 : Fault := { id := "06b606831ff6", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0210», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-058-0220: the statute cited as authority is not in the official text -/
noncomputable def f_92d4e0fdd724 : Fault := { id := "92d4e0fdd724", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-058-0220», "", none⟩, words := "663.067", evidence := .notAmong "067" "/us/or/code/t663/s663." States.OR.Code.T663.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t848/s848-010-0022: the statute cited as authority is not in the official text -/
noncomputable def f_1baa9539fe1c : Fault := { id := "1baa9539fe1c", kind := .authorityMissing, site := ⟨States.OR.Admin.T848.«s848-010-0022», "", none⟩, words := "668.160(6)(c)", evidence := .reading "668.160(6)(c)" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t918/s918-001-0040: the statute cited as authority is not in the official text -/
noncomputable def f_3cb437032359 : Fault := { id := "3cb437032359", kind := .authorityMissing, site := ⟨States.OR.Admin.T918.«s918-001-0040», "", none⟩, words := "670.100", evidence := .notAmong "100" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t806/s806-001-0000: the statute cited as authority is not in the official text -/
noncomputable def f_db6ccb8d4434 : Fault := { id := "db6ccb8d4434", kind := .authorityMissing, site := ⟨States.OR.Admin.T806.«s806-001-0000», "", none⟩, words := "670.125", evidence := .notAmong "125" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0010: the statute cited as authority is not in the official text -/
noncomputable def f_896e8a4ada9d : Fault := { id := "896e8a4ada9d", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0010», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0020: the statute cited as authority is not in the official text -/
noncomputable def f_2ca5d1c4f7ea : Fault := { id := "2ca5d1c4f7ea", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0020», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0023: the statute cited as authority is not in the official text -/
noncomputable def f_7c7985085d7c : Fault := { id := "7c7985085d7c", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0023», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0025: the statute cited as authority is not in the official text -/
noncomputable def f_d7f887e6c5c3 : Fault := { id := "d7f887e6c5c3", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0025», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0027: the statute cited as authority is not in the official text -/
noncomputable def f_7b3e1135ef46 : Fault := { id := "7b3e1135ef46", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0027», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0029: the statute cited as authority is not in the official text -/
noncomputable def f_848fa47e7c41 : Fault := { id := "848fa47e7c41", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0029», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0030: the statute cited as authority is not in the official text -/
noncomputable def f_79ef59246d5d : Fault := { id := "79ef59246d5d", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0030», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0040: the statute cited as authority is not in the official text -/
noncomputable def f_fae5345fd123 : Fault := { id := "fae5345fd123", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0040», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0050: the statute cited as authority is not in the official text -/
noncomputable def f_547c48149a61 : Fault := { id := "547c48149a61", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0050», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0060: the statute cited as authority is not in the official text -/
noncomputable def f_4eb0e27bdf66 : Fault := { id := "4eb0e27bdf66", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0060», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-025-0070: the statute cited as authority is not in the official text -/
noncomputable def f_2912e39645cf : Fault := { id := "2912e39645cf", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-025-0070», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-030-0030: the statute cited as authority is not in the official text -/
noncomputable def f_3a4d2fca4b2f : Fault := { id := "3a4d2fca4b2f", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-030-0030», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-030-0045: the statute cited as authority is not in the official text -/
noncomputable def f_2620d9f24b7f : Fault := { id := "2620d9f24b7f", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-030-0045», "", none⟩, words := "670.730(10)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-030-0030: the statute cited as authority is not in the official text -/
noncomputable def f_04d6823ae337 : Fault := { id := "04d6823ae337", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-030-0030», "", none⟩, words := "670.730(3)", evidence := .notAmong "730" "/us/or/code/t670/s670." States.OR.Code.T670.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t808/s808-003-0760: the statute cited as authority is not in the official text -/
noncomputable def f_c85a2cfdc5b8 : Fault := { id := "c85a2cfdc5b8", kind := .authorityMissing, site := ⟨States.OR.Admin.T808.«s808-003-0760», "", none⟩, words := "671.3670", evidence := .notAmong "3670" "/us/or/code/t671/s671." States.OR.Code.T671.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t808/s808-002-0260: the statute cited as authority is not in the official text -/
noncomputable def f_9e9f56c3b098 : Fault := { id := "9e9f56c3b098", kind := .authorityMissing, site := ⟨States.OR.Admin.T808.«s808-002-0260», "", none⟩, words := "671.545", evidence := .notAmong "545" "/us/or/code/t671/s671." States.OR.Code.T671.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t808/s808-008-0430: the statute cited as authority is not in the official text -/
noncomputable def f_e619ab69dad3 : Fault := { id := "e619ab69dad3", kind := .authorityMissing, site := ⟨States.OR.Admin.T808.«s808-008-0430», "", none⟩, words := "671.673", evidence := .notAmong "673" "/us/or/code/t671/s671." States.OR.Code.T671.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t820/s820-010-0615: the statute cited as authority is not in the official text -/
noncomputable def f_9e615553822c : Fault := { id := "9e615553822c", kind := .authorityMissing, site := ⟨States.OR.Admin.T820.«s820-010-0615», "", none⟩, words := "672.225", evidence := .notAmong "225" "/us/or/code/t672/s672." States.OR.Code.T672.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t820/s820-010-0635: the statute cited as authority is not in the official text -/
noncomputable def f_757c2b5dec5a : Fault := { id := "757c2b5dec5a", kind := .authorityMissing, site := ⟨States.OR.Admin.T820.«s820-010-0635», "", none⟩, words := "672.375", evidence := .notAmong "375" "/us/or/code/t672/s672." States.OR.Code.T672.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t820/s820-050-0001: the statute cited as authority is not in the official text -/
noncomputable def f_b2987fa626df : Fault := { id := "b2987fa626df", kind := .authorityMissing, site := ⟨States.OR.Admin.T820.«s820-050-0001», "", none⟩, words := "672.375", evidence := .notAmong "375" "/us/or/code/t672/s672." States.OR.Code.T672.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t800/s800-001-0010: the statute cited as authority is not in the official text -/
noncomputable def f_ac202544de47 : Fault := { id := "ac202544de47", kind := .authorityMissing, site := ⟨States.OR.Admin.T800.«s800-001-0010», "", none⟩, words := "673.452", evidence := .notAmong "452" "/us/or/code/t673/s673." States.OR.Code.T673.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t161/s161-015-0015: the statute cited as authority is not in the official text -/
noncomputable def f_82971e56d41d : Fault := { id := "82971e56d41d", kind := .authorityMissing, site := ⟨States.OR.Admin.T161.«s161-015-0015», "", none⟩, words := "674.035(7)", evidence := .notAmong "035" "/us/or/code/t674/s674." States.OR.Code.T674.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t331/s331-910-0024: the statute cited as authority is not in the official text -/
noncomputable def f_c538097c8dda : Fault := { id := "c538097c8dda", kind := .authorityMissing, site := ⟨States.OR.Admin.T331.«s331-910-0024», "", none⟩, words := "675.568", evidence := .notAmong "568" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t331/s331-001-0015: the statute cited as authority is not in the official text -/
noncomputable def f_12c97b32c0cf : Fault := { id := "12c97b32c0cf", kind := .authorityMissing, site := ⟨States.OR.Admin.T331.«s331-001-0015», "", none⟩, words := "675.615", evidence := .notAmong "615" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-020-0016: the statute cited as authority is not in the official text -/
noncomputable def f_b90ba54bfb9c : Fault := { id := "b90ba54bfb9c", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-020-0016», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-020-0031: the statute cited as authority is not in the official text -/
noncomputable def f_50cd4db75312 : Fault := { id := "50cd4db75312", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-020-0031», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-020-0036: the statute cited as authority is not in the official text -/
noncomputable def f_77a0f6ed2331 : Fault := { id := "77a0f6ed2331", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-020-0036», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-020-0046: the statute cited as authority is not in the official text -/
noncomputable def f_b2bf9799d1c2 : Fault := { id := "b2bf9799d1c2", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-020-0046», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-020-0055: the statute cited as authority is not in the official text -/
noncomputable def f_c5179795bf62 : Fault := { id := "c5179795bf62", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-020-0055», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0025: the statute cited as authority is not in the official text -/
noncomputable def f_74d9fc1e9c77 : Fault := { id := "74d9fc1e9c77", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0025», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0030: the statute cited as authority is not in the official text -/
noncomputable def f_e75dfdeff8dc : Fault := { id := "e75dfdeff8dc", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0030», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0040: the statute cited as authority is not in the official text -/
noncomputable def f_9a8cda0d7416 : Fault := { id := "9a8cda0d7416", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0040», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0070: the statute cited as authority is not in the official text -/
noncomputable def f_245f9bace708 : Fault := { id := "245f9bace708", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0070», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0080: the statute cited as authority is not in the official text -/
noncomputable def f_3b83f94ef84b : Fault := { id := "3b83f94ef84b", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0080», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0090: the statute cited as authority is not in the official text -/
noncomputable def f_87a08966eb85 : Fault := { id := "87a08966eb85", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0090», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-030-0100: the statute cited as authority is not in the official text -/
noncomputable def f_126e17ef517f : Fault := { id := "126e17ef517f", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-030-0100», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-040-0000: the statute cited as authority is not in the official text -/
noncomputable def f_9a8272720428 : Fault := { id := "9a8272720428", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-040-0000», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-040-0003: the statute cited as authority is not in the official text -/
noncomputable def f_c44434cb2b0f : Fault := { id := "c44434cb2b0f", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-040-0003», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-040-0010: the statute cited as authority is not in the official text -/
noncomputable def f_db7e53288cb8 : Fault := { id := "db7e53288cb8", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-040-0010», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-040-0015: the statute cited as authority is not in the official text -/
noncomputable def f_8f4fa3d57f14 : Fault := { id := "8f4fa3d57f14", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-040-0015», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-040-0045: the statute cited as authority is not in the official text -/
noncomputable def f_c77699ca083b : Fault := { id := "c77699ca083b", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-040-0045», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t877/s877-040-0050: the statute cited as authority is not in the official text -/
noncomputable def f_196b0f1b8f65 : Fault := { id := "196b0f1b8f65", kind := .authorityMissing, site := ⟨States.OR.Admin.T877.«s877-040-0050», "", none⟩, words := "675.900", evidence := .notAmong "900" "/us/or/code/t675/s675." States.OR.Code.T675.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t471/s471-070-1300: the statute cited as authority is not in the official text -/
noncomputable def f_8c5e131f1ce3 : Fault := { id := "8c5e131f1ce3", kind := .authorityMissing, site := ⟨States.OR.Admin.T471.«s471-070-1300», "", none⟩, words := "675B.440", evidence := .reading "675B.440" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t331/s331-030-0025: the statute cited as authority is not in the official text -/
noncomputable def f_7fe0f2ae778a : Fault := { id := "7fe0f2ae778a", kind := .authorityMissing, site := ⟨States.OR.Admin.T331.«s331-030-0025», "", none⟩, words := "676.656", evidence := .notAmong "656" "/us/or/code/t676/s676." States.OR.Code.T676.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t847/s847-080-0022: the statute cited as authority is not in the official text -/
noncomputable def f_902c95000e0c : Fault := { id := "902c95000e0c", kind := .authorityMissing, site := ⟨States.OR.Admin.T847.«s847-080-0022», "", none⟩, words := "677.245", evidence := .notAmong "245" "/us/or/code/t677/s677." States.OR.Code.T677.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t847/s847-070-0007: the statute cited as authority is not in the official text -/
noncomputable def f_01a5f5a7a332 : Fault := { id := "01a5f5a7a332", kind := .authorityMissing, site := ⟨States.OR.Admin.T847.«s847-070-0007», "", none⟩, words := "677.756", evidence := .notAmong "756" "/us/or/code/t677/s677." States.OR.Code.T677.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t853/s853-050-0005: the statute cited as authority is not in the official text -/
noncomputable def f_dd57cfaf0fbb : Fault := { id := "dd57cfaf0fbb", kind := .authorityMissing, site := ⟨States.OR.Admin.T853.«s853-050-0005», "", none⟩, words := "678.000", evidence := .notAmong "000" "/us/or/code/t678/s678." States.OR.Code.T678.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t851/s851-031-0035: the statute cited as authority is not in the official text -/
noncomputable def f_6ee96df0e058 : Fault := { id := "6ee96df0e058", kind := .authorityMissing, site := ⟨States.OR.Admin.T851.«s851-031-0035», "", none⟩, words := "678.308", evidence := .notAmong "308" "/us/or/code/t678/s678." States.OR.Code.T678.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t850/s850-030-0070: the statute cited as authority is not in the official text -/
noncomputable def f_cb11991cc42a : Fault := { id := "cb11991cc42a", kind := .authorityMissing, site := ⟨States.OR.Admin.T850.«s850-030-0070», "", none⟩, words := "68.125", evidence := .notAmong "125" "/us/or/code/t68/s68." States.OR.Code.T68.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t331/s331-430-0000: the statute cited as authority is not in the official text -/
noncomputable def f_11db371d4afc : Fault := { id := "11db371d4afc", kind := .authorityMissing, site := ⟨States.OR.Admin.T331.«s331-430-0000», "", none⟩, words := "680.586", evidence := .notAmong "586" "/us/or/code/t680/s680." States.OR.Code.T680.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t863/s863-022-0052: the statute cited as authority is not in the official text -/
noncomputable def f_7561eb1b30de : Fault := { id := "7561eb1b30de", kind := .authorityMissing, site := ⟨States.OR.Admin.T863.«s863-022-0052», "", none⟩, words := "686.182", evidence := .notAmong "182" "/us/or/code/t686/s686." States.OR.Code.T686.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t863/s863-022-0052: the statute cited as authority is not in the official text -/
noncomputable def f_8a4b2d7e80f2 : Fault := { id := "8a4b2d7e80f2", kind := .authorityMissing, site := ⟨States.OR.Admin.T863.«s863-022-0052», "", none⟩, words := "686.184", evidence := .notAmong "184" "/us/or/code/t686/s686." States.OR.Code.T686.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t875/s875-030-0025: the statute cited as authority is not in the official text -/
noncomputable def f_7d635201bad4 : Fault := { id := "7d635201bad4", kind := .authorityMissing, site := ⟨States.OR.Admin.T875.«s875-030-0025», "", none⟩, words := "686.225", evidence := .notAmong "225" "/us/or/code/t686/s686." States.OR.Code.T686.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t332/s332-025-0125: the statute cited as authority is not in the official text -/
noncomputable def f_d9d2062ded5f : Fault := { id := "d9d2062ded5f", kind := .authorityMissing, site := ⟨States.OR.Admin.T332.«s332-025-0125», "", none⟩, words := "687.145", evidence := .notAmong "145" "/us/or/code/t687/s687." States.OR.Code.T687.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t332/s332-026-0000: the statute cited as authority is not in the official text -/
noncomputable def f_dfd3d20d400c : Fault := { id := "dfd3d20d400c", kind := .authorityMissing, site := ⟨States.OR.Admin.T332.«s332-026-0000», "", none⟩, words := "687.793", evidence := .notAmong "793" "/us/or/code/t687/s687." States.OR.Code.T687.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t331/s331-710-0023: the statute cited as authority is not in the official text -/
noncomputable def f_318303bc3909 : Fault := { id := "318303bc3909", kind := .authorityMissing, site := ⟨States.OR.Admin.T331.«s331-710-0023», "", none⟩, words := "688.860(1)(b)", evidence := .notAmong "860" "/us/or/code/t688/s688." States.OR.Code.T688.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t855/s855-115-0035: the statute cited as authority is not in the official text -/
noncomputable def f_083ae4522e3a : Fault := { id := "083ae4522e3a", kind := .authorityMissing, site := ⟨States.OR.Admin.T855.«s855-115-0035», "", none⟩, words := "689.448", evidence := .notAmong "448" "/us/or/code/t689/s689." States.OR.Code.T689.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t855/s855-141-0155: the statute cited as authority is not in the official text -/
noncomputable def f_980a86e5ba13 : Fault := { id := "980a86e5ba13", kind := .authorityMissing, site := ⟨States.OR.Admin.T855.«s855-141-0155», "", none⟩, words := "689.654", evidence := .notAmong "654" "/us/or/code/t689/s689." States.OR.Code.T689.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t855/s855-143-0155: the statute cited as authority is not in the official text -/
noncomputable def f_198dbe6f247d : Fault := { id := "198dbe6f247d", kind := .authorityMissing, site := ⟨States.OR.Admin.T855.«s855-143-0155», "", none⟩, words := "689.654", evidence := .notAmong "654" "/us/or/code/t689/s689." States.OR.Code.T689.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t441/s441-011-0010: the statute cited as authority is not in the official text -/
noncomputable def f_0a74b1fd6131 : Fault := { id := "0a74b1fd6131", kind := .authorityMissing, site := ⟨States.OR.Admin.T441.«s441-011-0010», "", none⟩, words := "69.285", evidence := .notAmong "285" "/us/or/code/t69/s69." States.OR.Code.T69.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_eca28e304198, f_a2061c236489, f_0ee6981a1b67, f_8c757a0a503b, f_b1890f6e0bf5, f_a710ca06ead7, f_865ae2c21123, f_9a271a8b269c, f_d33e4d38f706, f_7fc51175b5b7].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_c9015e8d63e8, f_8fb8a6a151ea, f_87556355e378, f_cf03b50b993a, f_d7bbaa28f647, f_840054531bc2, f_6e2ce5585976, f_d6805d29c430, f_3bb241dbade6, f_24f6493804a5].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_161b5106e687, f_4a49746b0363, f_a992e99dc9fe, f_29fd0902dfeb, f_b992ee97beeb, f_e5afb3576741, f_6ec7cd84fe35, f_0d1ddf40a909, f_f6c823fa82b9, f_499718968d74].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_20b1b42c856d, f_af63d48f674d, f_e4ef7563c28d, f_bfa1e681d173, f_8c4930e95754, f_06b606831ff6, f_92d4e0fdd724, f_1baa9539fe1c, f_3cb437032359, f_db6ccb8d4434].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_896e8a4ada9d, f_2ca5d1c4f7ea, f_7c7985085d7c, f_d7f887e6c5c3, f_7b3e1135ef46, f_848fa47e7c41, f_79ef59246d5d, f_fae5345fd123, f_547c48149a61, f_4eb0e27bdf66].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_2912e39645cf, f_3a4d2fca4b2f, f_2620d9f24b7f, f_04d6823ae337, f_c85a2cfdc5b8, f_9e9f56c3b098, f_e619ab69dad3, f_9e615553822c, f_757c2b5dec5a, f_b2987fa626df].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_ac202544de47, f_82971e56d41d, f_c538097c8dda, f_12c97b32c0cf, f_b90ba54bfb9c, f_50cd4db75312, f_77a0f6ed2331, f_b2bf9799d1c2, f_c5179795bf62, f_74d9fc1e9c77].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_e75dfdeff8dc, f_9a8cda0d7416, f_245f9bace708, f_3b83f94ef84b, f_87a08966eb85, f_126e17ef517f, f_9a8272720428, f_c44434cb2b0f, f_db7e53288cb8, f_8f4fa3d57f14].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_c77699ca083b, f_196b0f1b8f65, f_8c5e131f1ce3, f_7fe0f2ae778a, f_902c95000e0c, f_01a5f5a7a332, f_dd57cfaf0fbb, f_6ee96df0e058, f_cb11991cc42a, f_11db371d4afc].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_7561eb1b30de, f_8a4b2d7e80f2, f_7d635201bad4, f_d9d2062ded5f, f_dfd3d20d400c, f_318303bc3909, f_083ae4522e3a, f_980a86e5ba13, f_198dbe6f247d, f_0a74b1fd6131].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_eca28e304198, f_a2061c236489, f_0ee6981a1b67, f_8c757a0a503b, f_b1890f6e0bf5, f_a710ca06ead7, f_865ae2c21123, f_9a271a8b269c, f_d33e4d38f706, f_7fc51175b5b7, f_c9015e8d63e8, f_8fb8a6a151ea, f_87556355e378, f_cf03b50b993a, f_d7bbaa28f647, f_840054531bc2, f_6e2ce5585976, f_d6805d29c430, f_3bb241dbade6, f_24f6493804a5, f_161b5106e687, f_4a49746b0363, f_a992e99dc9fe, f_29fd0902dfeb, f_b992ee97beeb, f_e5afb3576741, f_6ec7cd84fe35, f_0d1ddf40a909, f_f6c823fa82b9, f_499718968d74, f_20b1b42c856d, f_af63d48f674d, f_e4ef7563c28d, f_bfa1e681d173, f_8c4930e95754, f_06b606831ff6, f_92d4e0fdd724, f_1baa9539fe1c, f_3cb437032359, f_db6ccb8d4434, f_896e8a4ada9d, f_2ca5d1c4f7ea, f_7c7985085d7c, f_d7f887e6c5c3, f_7b3e1135ef46, f_848fa47e7c41, f_79ef59246d5d, f_fae5345fd123, f_547c48149a61, f_4eb0e27bdf66, f_2912e39645cf, f_3a4d2fca4b2f, f_2620d9f24b7f, f_04d6823ae337, f_c85a2cfdc5b8, f_9e9f56c3b098, f_e619ab69dad3, f_9e615553822c, f_757c2b5dec5a, f_b2987fa626df, f_ac202544de47, f_82971e56d41d, f_c538097c8dda, f_12c97b32c0cf, f_b90ba54bfb9c, f_50cd4db75312, f_77a0f6ed2331, f_b2bf9799d1c2, f_c5179795bf62, f_74d9fc1e9c77, f_e75dfdeff8dc, f_9a8cda0d7416, f_245f9bace708, f_3b83f94ef84b, f_87a08966eb85, f_126e17ef517f, f_9a8272720428, f_c44434cb2b0f, f_db7e53288cb8, f_8f4fa3d57f14, f_c77699ca083b, f_196b0f1b8f65, f_8c5e131f1ce3, f_7fe0f2ae778a, f_902c95000e0c, f_01a5f5a7a332, f_dd57cfaf0fbb, f_6ee96df0e058, f_cb11991cc42a, f_11db371d4afc, f_7561eb1b30de, f_8a4b2d7e80f2, f_7d635201bad4, f_d9d2062ded5f, f_dfd3d20d400c, f_318303bc3909, f_083ae4522e3a, f_980a86e5ba13, f_198dbe6f247d, f_0a74b1fd6131]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_eca28e304198, f_a2061c236489, f_0ee6981a1b67, f_8c757a0a503b, f_b1890f6e0bf5, f_a710ca06ead7, f_865ae2c21123, f_9a271a8b269c, f_d33e4d38f706, f_7fc51175b5b7, f_c9015e8d63e8, f_8fb8a6a151ea, f_87556355e378, f_cf03b50b993a, f_d7bbaa28f647, f_840054531bc2, f_6e2ce5585976, f_d6805d29c430, f_3bb241dbade6, f_24f6493804a5, f_161b5106e687, f_4a49746b0363, f_a992e99dc9fe, f_29fd0902dfeb, f_b992ee97beeb, f_e5afb3576741, f_6ec7cd84fe35, f_0d1ddf40a909, f_f6c823fa82b9, f_499718968d74, f_20b1b42c856d, f_af63d48f674d, f_e4ef7563c28d, f_bfa1e681d173, f_8c4930e95754, f_06b606831ff6, f_92d4e0fdd724, f_3cb437032359, f_db6ccb8d4434, f_896e8a4ada9d, f_2ca5d1c4f7ea, f_7c7985085d7c, f_d7f887e6c5c3, f_7b3e1135ef46, f_848fa47e7c41, f_79ef59246d5d, f_fae5345fd123, f_547c48149a61, f_4eb0e27bdf66, f_2912e39645cf, f_3a4d2fca4b2f, f_2620d9f24b7f, f_04d6823ae337, f_c85a2cfdc5b8, f_9e9f56c3b098, f_e619ab69dad3, f_9e615553822c, f_757c2b5dec5a, f_b2987fa626df, f_ac202544de47, f_82971e56d41d, f_c538097c8dda, f_12c97b32c0cf, f_b90ba54bfb9c, f_50cd4db75312, f_77a0f6ed2331, f_b2bf9799d1c2, f_c5179795bf62, f_74d9fc1e9c77, f_e75dfdeff8dc, f_9a8cda0d7416, f_245f9bace708, f_3b83f94ef84b, f_87a08966eb85, f_126e17ef517f, f_9a8272720428, f_c44434cb2b0f, f_db7e53288cb8, f_8f4fa3d57f14, f_c77699ca083b, f_196b0f1b8f65, f_7fe0f2ae778a, f_902c95000e0c, f_01a5f5a7a332, f_dd57cfaf0fbb, f_6ee96df0e058, f_cb11991cc42a, f_11db371d4afc, f_7561eb1b30de, f_8a4b2d7e80f2, f_7d635201bad4, f_d9d2062ded5f, f_dfd3d20d400c, f_318303bc3909, f_083ae4522e3a, f_980a86e5ba13, f_198dbe6f247d, f_0a74b1fd6131].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.AuthorityMissing.F5
