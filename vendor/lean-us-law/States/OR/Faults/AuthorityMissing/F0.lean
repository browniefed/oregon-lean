import UsLaw.Kernel.Fault
import States.OR.Admin.T123.S1
import States.OR.Admin.T125.S0
import States.OR.Admin.T125.S1
import States.OR.Admin.T137.S0
import States.OR.Admin.T137.S1
import States.OR.Admin.T137.S2
import States.OR.Admin.T150.S0
import States.OR.Admin.T165.S0
import States.OR.Admin.T170.S0
import States.OR.Admin.T199.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T255.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T291.S1
import States.OR.Admin.T309.S0
import States.OR.Admin.T350.S0
import States.OR.Admin.T440.S0
import States.OR.Admin.T459.S0
import States.OR.Admin.T471.S0
import States.OR.Admin.T575.S0
import States.OR.Admin.T581.S2
import States.OR.Admin.T603.S3
import States.OR.Admin.T635.S0
import States.OR.Admin.T660.S0
import States.OR.Admin.T660.S1
import States.OR.Admin.T735.S1
import States.OR.Admin.T740.S0
import States.OR.Admin.T808.S0
import States.OR.Admin.T811.S0
import States.OR.Admin.T813.S1
import States.OR.Admin.T813.S2
import States.OR.Admin.T851.S0
import States.OR.Admin.T859.S0
import States.OR.Admin.T863.S0
import States.OR.Admin.T918.S0
import States.OR.Admin.T951.S0
import States.OR.Admin.T952.S0
import States.OR.Code.T100.Index
import States.OR.Code.T111.Index
import States.OR.Code.T113.Index
import States.OR.Code.T116.Index
import States.OR.Code.T118.Index
import States.OR.Code.T136.Index
import States.OR.Code.T14.Index
import States.OR.Code.T144.Index
import States.OR.Code.T147.Index
import States.OR.Code.T161.Index
import States.OR.Code.T173.Index
import States.OR.Code.T176.Index
import States.OR.Code.T180.Index
import States.OR.Code.T183.Index
import States.OR.Code.T184.Index
import States.OR.Code.T185.Index
import States.OR.Code.T192.Index
import States.OR.Code.T195.Index
import States.OR.Code.T197.Index
import States.OR.Code.T197A.Index
import States.OR.Code.T200.Index
import States.OR.Code.T227.Index
import States.OR.Code.T238A.Index
import States.OR.Code.T244.Index
import States.OR.Code.T246.Index
import States.OR.Code.T25.Index
import States.OR.Code.T260.Index
import States.OR.Code.T278.Index
import States.OR.Code.T279B.Index
import States.OR.Code.T28.Index
import States.OR.Code.T283.Index
import States.OR.Code.T284.Index
import States.OR.Code.T285.Index

namespace States.OR.Faults.AuthorityMissing.F0
open UsLaw

/-- /us/or/admin/t581/s581-022-2230: the statute cited as authority is not in the official text -/
noncomputable def f_d28245a8fb91 : Fault := { id := "d28245a8fb91", kind := .authorityMissing, site := ⟨States.OR.Admin.T581.«s581-022-2230», "", none⟩, words := "100.368", evidence := .notAmong "368" "/us/or/code/t100/s100." States.OR.Code.T100.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t170/s170-135-0010: the statute cited as authority is not in the official text -/
noncomputable def f_e115e701be01 : Fault := { id := "e115e701be01", kind := .authorityMissing, site := ⟨States.OR.Admin.T170.«s170-135-0010», "", none⟩, words := "111.045", evidence := .notAmong "045" "/us/or/code/t111/s111." States.OR.Code.T111.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t170/s170-135-0015: the statute cited as authority is not in the official text -/
noncomputable def f_aa35a3d96802 : Fault := { id := "aa35a3d96802", kind := .authorityMissing, site := ⟨States.OR.Admin.T170.«s170-135-0015», "", none⟩, words := "113.328", evidence := .notAmong "328" "/us/or/code/t113/s113." States.OR.Code.T113.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t170/s170-130-0010: the statute cited as authority is not in the official text -/
noncomputable def f_9cc9c9e112a1 : Fault := { id := "9cc9c9e112a1", kind := .authorityMissing, site := ⟨States.OR.Admin.T170.«s170-130-0010», "", none⟩, words := "116.235", evidence := .notAmong "235" "/us/or/code/t116/s116." States.OR.Code.T116.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t170/s170-130-0015: the statute cited as authority is not in the official text -/
noncomputable def f_f075ba390e09 : Fault := { id := "f075ba390e09", kind := .authorityMissing, site := ⟨States.OR.Admin.T170.«s170-130-0015», "", none⟩, words := "116.235", evidence := .notAmong "235" "/us/or/code/t116/s116." States.OR.Code.T116.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t170/s170-130-0020: the statute cited as authority is not in the official text -/
noncomputable def f_e8bd097589ee : Fault := { id := "e8bd097589ee", kind := .authorityMissing, site := ⟨States.OR.Admin.T170.«s170-130-0020», "", none⟩, words := "116.235", evidence := .notAmong "235" "/us/or/code/t116/s116." States.OR.Code.T116.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t150/s150-118-0120: the statute cited as authority is not in the official text -/
noncomputable def f_77b2ea361a31 : Fault := { id := "77b2ea361a31", kind := .authorityMissing, site := ⟨States.OR.Admin.T150.«s150-118-0120», "", none⟩, words := "118.101", evidence := .notAmong "101" "/us/or/code/t118/s118." States.OR.Code.T118.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t213/s213-001-0010: the statute cited as authority is not in the official text -/
noncomputable def f_40d2fb60a086 : Fault := { id := "40d2fb60a086", kind := .authorityMissing, site := ⟨States.OR.Admin.T213.«s213-001-0010», "", none⟩, words := "136.656", evidence := .notAmong "656" "/us/or/code/t136/s136." States.OR.Code.T136.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-018-0105: the statute cited as authority is not in the official text -/
noncomputable def f_4c3566471a69 : Fault := { id := "4c3566471a69", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-018-0105», "", none⟩, words := "14.665", evidence := .notAmong "665" "/us/or/code/t14/s14." States.OR.Code.T14.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t255/s255-035-0013: the statute cited as authority is not in the official text -/
noncomputable def f_a0a3d5b885c1 : Fault := { id := "a0a3d5b885c1", kind := .authorityMissing, site := ⟨States.OR.Admin.T255.«s255-035-0013», "", none⟩, words := "144.129(2)", evidence := .notAmong "129" "/us/or/code/t144/s144." States.OR.Code.T144.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t255/s255-080-0010: the statute cited as authority is not in the official text -/
noncomputable def f_cc6dd0013ffa : Fault := { id := "cc6dd0013ffa", kind := .authorityMissing, site := ⟨States.OR.Admin.T255.«s255-080-0010», "", none⟩, words := "144.225", evidence := .notAmong "225" "/us/or/code/t144/s144." States.OR.Code.T144.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-068-0010: the statute cited as authority is not in the official text -/
noncomputable def f_4a98277ea02c : Fault := { id := "4a98277ea02c", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-068-0010», "", none⟩, words := "147.463", evidence := .notAmong "463" "/us/or/code/t147/s147." States.OR.Code.T147.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-068-0020: the statute cited as authority is not in the official text -/
noncomputable def f_1c95411b6b04 : Fault := { id := "1c95411b6b04", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-068-0020», "", none⟩, words := "147.463", evidence := .notAmong "463" "/us/or/code/t147/s147." States.OR.Code.T147.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-068-0030: the statute cited as authority is not in the official text -/
noncomputable def f_a7a856929ff1 : Fault := { id := "a7a856929ff1", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-068-0030», "", none⟩, words := "147.463", evidence := .notAmong "463" "/us/or/code/t147/s147." States.OR.Code.T147.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-068-0040: the statute cited as authority is not in the official text -/
noncomputable def f_7fe55e51b7a1 : Fault := { id := "7fe55e51b7a1", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-068-0040», "", none⟩, words := "147.463", evidence := .notAmong "463" "/us/or/code/t147/s147." States.OR.Code.T147.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-068-0050: the statute cited as authority is not in the official text -/
noncomputable def f_c3035c2afd0b : Fault := { id := "c3035c2afd0b", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-068-0050», "", none⟩, words := "147.463", evidence := .notAmong "463" "/us/or/code/t147/s147." States.OR.Code.T147.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t859/s859-070-0010: the statute cited as authority is not in the official text -/
noncomputable def f_fcea001dbd3b : Fault := { id := "fcea001dbd3b", kind := .authorityMissing, site := ⟨States.OR.Admin.T859.«s859-070-0010», "", none⟩, words := "161.646", evidence := .notAmong "646" "/us/or/code/t161/s161." States.OR.Code.T161.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t859/s859-070-0015: the statute cited as authority is not in the official text -/
noncomputable def f_cca70c6959f5 : Fault := { id := "cca70c6959f5", kind := .authorityMissing, site := ⟨States.OR.Admin.T859.«s859-070-0015», "", none⟩, words := "161.646", evidence := .notAmong "646" "/us/or/code/t161/s161." States.OR.Code.T161.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t291/s291-117-0008: the statute cited as authority is not in the official text -/
noncomputable def f_4dbdd429e7ef : Fault := { id := "4dbdd429e7ef", kind := .authorityMissing, site := ⟨States.OR.Admin.T291.«s291-117-0008», "", none⟩, words := "170.040", evidence := .reading "170.040" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t170/s170-150-0005: the statute cited as authority is not in the official text -/
noncomputable def f_3c13c7740a36 : Fault := { id := "3c13c7740a36", kind := .authorityMissing, site := ⟨States.OR.Admin.T170.«s170-150-0005», "", none⟩, words := "170.050", evidence := .reading "170.050" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-003-0055: the statute cited as authority is not in the official text -/
noncomputable def f_4e0f351966ed : Fault := { id := "4e0f351966ed", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-003-0055», "", none⟩, words := "173.341(1)", evidence := .notAmong "341" "/us/or/code/t173/s173." States.OR.Code.T173.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t213/s213-017-0005: the statute cited as authority is not in the official text -/
noncomputable def f_29b187618bb0 : Fault := { id := "29b187618bb0", kind := .authorityMissing, site := ⟨States.OR.Admin.T213.«s213-017-0005», "", none⟩, words := "176.322", evidence := .notAmong "322" "/us/or/code/t176/s176." States.OR.Code.T176.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-081-0010: the statute cited as authority is not in the official text -/
noncomputable def f_5679add6ac3e : Fault := { id := "5679add6ac3e", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-081-0010», "", none⟩, words := "180.270", evidence := .notAmong "270" "/us/or/code/t180/s180." States.OR.Code.T180.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-081-0020: the statute cited as authority is not in the official text -/
noncomputable def f_fc849d4c3c21 : Fault := { id := "fc849d4c3c21", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-081-0020», "", none⟩, words := "180.270", evidence := .notAmong "270" "/us/or/code/t180/s180." States.OR.Code.T180.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-081-0030: the statute cited as authority is not in the official text -/
noncomputable def f_de59582bc1e4 : Fault := { id := "de59582bc1e4", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-081-0030», "", none⟩, words := "180.270", evidence := .notAmong "270" "/us/or/code/t180/s180." States.OR.Code.T180.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-081-0040: the statute cited as authority is not in the official text -/
noncomputable def f_12b77416f38e : Fault := { id := "12b77416f38e", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-081-0040», "", none⟩, words := "180.270", evidence := .notAmong "270" "/us/or/code/t180/s180." States.OR.Code.T180.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t471/s471-040-0023: the statute cited as authority is not in the official text -/
noncomputable def f_d5bcba028b87 : Fault := { id := "d5bcba028b87", kind := .authorityMissing, site := ⟨States.OR.Admin.T471.«s471-040-0023», "", none⟩, words := "183.105(7)", evidence := .notAmong "105" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-410-0010: the statute cited as authority is not in the official text -/
noncomputable def f_d58739a4ee63 : Fault := { id := "d58739a4ee63", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-410-0010», "", none⟩, words := "183.331", evidence := .notAmong "331" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-055-4440: the statute cited as authority is not in the official text -/
noncomputable def f_6b4e742b3904 : Fault := { id := "6b4e742b3904", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-055-4440», "", none⟩, words := "183.345", evidence := .notAmong "345" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t575/s575-065-0065: the statute cited as authority is not in the official text -/
noncomputable def f_ad65803c7c38 : Fault := { id := "ad65803c7c38", kind := .authorityMissing, site := ⟨States.OR.Admin.T575.«s575-065-0065», "", none⟩, words := "183.348", evidence := .notAmong "348" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t863/s863-001-0000: the statute cited as authority is not in the official text -/
noncomputable def f_3a150a301e1c : Fault := { id := "3a150a301e1c", kind := .authorityMissing, site := ⟨States.OR.Admin.T863.«s863-001-0000», "", none⟩, words := "183.385(3)", evidence := .notAmong "385" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t808/s808-003-0015: the statute cited as authority is not in the official text -/
noncomputable def f_0ec867e787c4 : Fault := { id := "0ec867e787c4", kind := .authorityMissing, site := ⟨States.OR.Admin.T808.«s808-003-0015», "", none⟩, words := "183.671", evidence := .notAmong "671" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t811/s811-015-0080: the statute cited as authority is not in the official text -/
noncomputable def f_b05bc80087cd : Fault := { id := "b05bc80087cd", kind := .authorityMissing, site := ⟨States.OR.Admin.T811.«s811-015-0080», "", none⟩, words := "183.684", evidence := .notAmong "684" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t137/s137-003-0600: the statute cited as authority is not in the official text -/
noncomputable def f_ad36220707bb : Fault := { id := "ad36220707bb", kind := .authorityMissing, site := ⟨States.OR.Admin.T137.«s137-003-0600», "", none⟩, words := "183.695", evidence := .notAmong "695" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t952/s952-001-0010: the statute cited as authority is not in the official text -/
noncomputable def f_4d8160b86c35 : Fault := { id := "4d8160b86c35", kind := .authorityMissing, site := ⟨States.OR.Admin.T952.«s952-001-0010», "", none⟩, words := "183.757", evidence := .notAmong "757" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t255/s255-030-0046: the statute cited as authority is not in the official text -/
noncomputable def f_27678ef3f647 : Fault := { id := "27678ef3f647", kind := .authorityMissing, site := ⟨States.OR.Admin.T255.«s255-030-0046», "", none⟩, words := "183A.341(2)", evidence := .reading "183A.341(2)" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-230-0000: the statute cited as authority is not in the official text -/
noncomputable def f_e4f8493b21a1 : Fault := { id := "e4f8493b21a1", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-230-0000», "", none⟩, words := "184.082", evidence := .notAmong "082" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-230-0005: the statute cited as authority is not in the official text -/
noncomputable def f_1055c920ccb8 : Fault := { id := "1055c920ccb8", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-230-0005», "", none⟩, words := "184.082", evidence := .notAmong "082" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-230-0010: the statute cited as authority is not in the official text -/
noncomputable def f_b356d0ddc2ce : Fault := { id := "b356d0ddc2ce", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-230-0010», "", none⟩, words := "184.082", evidence := .notAmong "082" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-230-0020: the statute cited as authority is not in the official text -/
noncomputable def f_0aae9d20dc13 : Fault := { id := "0aae9d20dc13", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-230-0020», "", none⟩, words := "184.082", evidence := .notAmong "082" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t735/s735-100-0000: the statute cited as authority is not in the official text -/
noncomputable def f_4c8b6d00209a : Fault := { id := "4c8b6d00209a", kind := .authorityMissing, site := ⟨States.OR.Admin.T735.«s735-100-0000», "", none⟩, words := "184.811", evidence := .notAmong "811" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t735/s735-100-0000: the statute cited as authority is not in the official text -/
noncomputable def f_62957787f1a2 : Fault := { id := "62957787f1a2", kind := .authorityMissing, site := ⟨States.OR.Admin.T735.«s735-100-0000», "", none⟩, words := "184.816", evidence := .notAmong "816" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t735/s735-100-0000: the statute cited as authority is not in the official text -/
noncomputable def f_7223474015f6 : Fault := { id := "7223474015f6", kind := .authorityMissing, site := ⟨States.OR.Admin.T735.«s735-100-0000», "", none⟩, words := "184.818", evidence := .notAmong "818" "/us/or/code/t184/s184." States.OR.Code.T184.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-052-1391: the statute cited as authority is not in the official text -/
noncomputable def f_80566e946efd : Fault := { id := "80566e946efd", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-052-1391», "", none⟩, words := "185.335", evidence := .notAmong "335" "/us/or/code/t185/s185." States.OR.Code.T185.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t257/s257-010-0010: the statute cited as authority is not in the official text -/
noncomputable def f_f85ece9ec028 : Fault := { id := "f85ece9ec028", kind := .authorityMissing, site := ⟨States.OR.Admin.T257.«s257-010-0010», "", none⟩, words := "192.234", evidence := .notAmong "234" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t257/s257-010-0020: the statute cited as authority is not in the official text -/
noncomputable def f_a9ee9b098692 : Fault := { id := "a9ee9b098692", kind := .authorityMissing, site := ⟨States.OR.Admin.T257.«s257-010-0020», "", none⟩, words := "192.234", evidence := .notAmong "234" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t257/s257-010-0045: the statute cited as authority is not in the official text -/
noncomputable def f_3b35ff73cc56 : Fault := { id := "3b35ff73cc56", kind := .authorityMissing, site := ⟨States.OR.Admin.T257.«s257-010-0045», "", none⟩, words := "192.234", evidence := .notAmong "234" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t257/s257-010-0050: the statute cited as authority is not in the official text -/
noncomputable def f_ab3d2b5e4932 : Fault := { id := "ab3d2b5e4932", kind := .authorityMissing, site := ⟨States.OR.Admin.T257.«s257-010-0050», "", none⟩, words := "192.234", evidence := .notAmong "234" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t257/s257-010-0060: the statute cited as authority is not in the official text -/
noncomputable def f_8f3cd5fa7728 : Fault := { id := "8f3cd5fa7728", kind := .authorityMissing, site := ⟨States.OR.Admin.T257.«s257-010-0060», "", none⟩, words := "192.234", evidence := .notAmong "234" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-001-0311: the statute cited as authority is not in the official text -/
noncomputable def f_6a89e6cfbedd : Fault := { id := "6a89e6cfbedd", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-001-0311», "", none⟩, words := "192.319", evidence := .notAmong "319" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-001-0321: the statute cited as authority is not in the official text -/
noncomputable def f_1c518090015a : Fault := { id := "1c518090015a", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-001-0321», "", none⟩, words := "192.319", evidence := .notAmong "319" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-001-0331: the statute cited as authority is not in the official text -/
noncomputable def f_6ae492ce57b5 : Fault := { id := "6ae492ce57b5", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-001-0331», "", none⟩, words := "192.319", evidence := .notAmong "319" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-001-0335: the statute cited as authority is not in the official text -/
noncomputable def f_d4e58c8142e8 : Fault := { id := "d4e58c8142e8", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-001-0335», "", none⟩, words := "192.319", evidence := .notAmong "319" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-004-0022: the statute cited as authority is not in the official text -/
noncomputable def f_a040f155c9af : Fault := { id := "a040f155c9af", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-004-0022», "", none⟩, words := "195.012", evidence := .notAmong "012" "/us/or/code/t195/s195." States.OR.Code.T195.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-012-0000: the statute cited as authority is not in the official text -/
noncomputable def f_082e0fff109e : Fault := { id := "082e0fff109e", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-012-0000», "", none⟩, words := "195.012", evidence := .notAmong "012" "/us/or/code/t195/s195." States.OR.Code.T195.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-012-0020: the statute cited as authority is not in the official text -/
noncomputable def f_55f93af67df0 : Fault := { id := "55f93af67df0", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-012-0020», "", none⟩, words := "195.012", evidence := .notAmong "012" "/us/or/code/t195/s195." States.OR.Code.T195.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t350/s350-011-0020: the statute cited as authority is not in the official text -/
noncomputable def f_a08c1ce162e6 : Fault := { id := "a08c1ce162e6", kind := .authorityMissing, site := ⟨States.OR.Admin.T350.«s350-011-0020», "", none⟩, words := "197.150", evidence := .notAmong "150" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t350/s350-011-0030: the statute cited as authority is not in the official text -/
noncomputable def f_e9eb62ec754a : Fault := { id := "e9eb62ec754a", kind := .authorityMissing, site := ⟨States.OR.Admin.T350.«s350-011-0030», "", none⟩, words := "197.150", evidence := .notAmong "150" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-033-0145: the statute cited as authority is not in the official text -/
noncomputable def f_02efc35d4434 : Fault := { id := "02efc35d4434", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-033-0145», "", none⟩, words := "197.213", evidence := .notAmong "213" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-033-0145: the statute cited as authority is not in the official text -/
noncomputable def f_8843997b9ea2 : Fault := { id := "8843997b9ea2", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-033-0145», "", none⟩, words := "197.215", evidence := .notAmong "215" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-012-0065: the statute cited as authority is not in the official text -/
noncomputable def f_2f3b8652e13c : Fault := { id := "2f3b8652e13c", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-012-0065», "", none⟩, words := "197.232", evidence := .notAmong "232" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-033-0145: the statute cited as authority is not in the official text -/
noncomputable def f_1038893a645d : Fault := { id := "1038893a645d", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-033-0145», "", none⟩, words := "197.700", evidence := .notAmong "700" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-033-0145: the statute cited as authority is not in the official text -/
noncomputable def f_1c926671b680 : Fault := { id := "1c926671b680", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-033-0145», "", none⟩, words := "197.720", evidence := .notAmong "720" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-012-0170: the statute cited as authority is not in the official text -/
noncomputable def f_43baeb45d62f : Fault := { id := "43baeb45d62f", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-012-0170», "", none⟩, words := "197.899", evidence := .notAmong "899" "/us/or/code/t197/s197." States.OR.Code.T197.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-038-0110: the statute cited as authority is not in the official text -/
noncomputable def f_11fcfff990d5 : Fault := { id := "11fcfff990d5", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-038-0110», "", none⟩, words := "197A.284", evidence := .notAmong "284" "/us/or/code/t197A/s197A." States.OR.Code.T197A.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t123/s123-200-1400: the statute cited as authority is not in the official text -/
noncomputable def f_95e9ad96476f : Fault := { id := "95e9ad96476f", kind := .authorityMissing, site := ⟨States.OR.Admin.T123.«s123-200-1400», "", none⟩, words := "200.006", evidence := .notAmong "006" "/us/or/code/t200/s200." States.OR.Code.T200.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-125-0400: the statute cited as authority is not in the official text -/
noncomputable def f_6e10562635e0 : Fault := { id := "6e10562635e0", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-125-0400», "", none⟩, words := "227.055", evidence := .notAmong "055" "/us/or/code/t227/s227." States.OR.Code.T227.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-125-0500: the statute cited as authority is not in the official text -/
noncomputable def f_97a8e8162033 : Fault := { id := "97a8e8162033", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-125-0500», "", none⟩, words := "227.055", evidence := .notAmong "055" "/us/or/code/t227/s227." States.OR.Code.T227.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t459/s459-005-0599: the statute cited as authority is not in the official text -/
noncomputable def f_9a1984e8b808 : Fault := { id := "9a1984e8b808", kind := .authorityMissing, site := ⟨States.OR.Admin.T459.«s459-005-0599», "", none⟩, words := "238A.4500", evidence := .notAmong "4500" "/us/or/code/t238A/s238A." States.OR.Code.T238A.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t199/s199-005-0025: the statute cited as authority is not in the official text -/
noncomputable def f_60e261cc6895 : Fault := { id := "60e261cc6895", kind := .authorityMissing, site := ⟨States.OR.Admin.T199.«s199-005-0025», "", none⟩, words := "244.0020", evidence := .notAmong "0020" "/us/or/code/t244/s244." States.OR.Code.T244.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t199/s199-050-0010: the statute cited as authority is not in the official text -/
noncomputable def f_bc8b3855e321 : Fault := { id := "bc8b3855e321", kind := .authorityMissing, site := ⟨States.OR.Admin.T199.«s199-050-0010», "", none⟩, words := "244.610", evidence := .notAmong "610" "/us/or/code/t244/s244." States.OR.Code.T244.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t199/s199-050-0040: the statute cited as authority is not in the official text -/
noncomputable def f_c6f51b74d708 : Fault := { id := "c6f51b74d708", kind := .authorityMissing, site := ⟨States.OR.Admin.T199.«s199-050-0040», "", none⟩, words := "244.940", evidence := .notAmong "940" "/us/or/code/t244/s244." States.OR.Code.T244.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t165/s165-010-0090: the statute cited as authority is not in the official text -/
noncomputable def f_cb0091ec8639 : Fault := { id := "cb0091ec8639", kind := .authorityMissing, site := ⟨States.OR.Admin.T165.«s165-010-0090», "", none⟩, words := "245.155", evidence := .reading "245.155" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t165/s165-001-0095: the statute cited as authority is not in the official text -/
noncomputable def f_c7b5a2baa24f : Fault := { id := "c7b5a2baa24f", kind := .authorityMissing, site := ⟨States.OR.Admin.T165.«s165-001-0095», "", none⟩, words := "246.232", evidence := .notAmong "232" "/us/or/code/t246/s246." States.OR.Code.T246.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t440/s440-020-0015: the statute cited as authority is not in the official text -/
noncomputable def f_78d851cd26d4 : Fault := { id := "78d851cd26d4", kind := .authorityMissing, site := ⟨States.OR.Admin.T440.«s440-020-0015», "", none⟩, words := "25.278", evidence := .notAmong "278" "/us/or/code/t25/s25." States.OR.Code.T25.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t808/s808-003-0112: the statute cited as authority is not in the official text -/
noncomputable def f_6b45e20e10cc : Fault := { id := "6b45e20e10cc", kind := .authorityMissing, site := ⟨States.OR.Admin.T808.«s808-003-0112», "", none⟩, words := "25.278", evidence := .notAmong "278" "/us/or/code/t25/s25." States.OR.Code.T25.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t918/s918-030-0325: the statute cited as authority is not in the official text -/
noncomputable def f_2bbf35a48d6f : Fault := { id := "2bbf35a48d6f", kind := .authorityMissing, site := ⟨States.OR.Admin.T918.«s918-030-0325», "", none⟩, words := "25.278", evidence := .notAmong "278" "/us/or/code/t25/s25." States.OR.Code.T25.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t165/s165-012-0005: the statute cited as authority is not in the official text -/
noncomputable def f_c5813b608457 : Fault := { id := "c5813b608457", kind := .authorityMissing, site := ⟨States.OR.Admin.T165.«s165-012-0005», "", none⟩, words := "260.145", evidence := .notAmong "145" "/us/or/code/t260/s260." States.OR.Code.T260.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-246-0323: the statute cited as authority is not in the official text -/
noncomputable def f_6faf4a01a6b7 : Fault := { id := "6faf4a01a6b7", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-246-0323», "", none⟩, words := "270A.155", evidence := .reading "270A.155" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-246-0324: the statute cited as authority is not in the official text -/
noncomputable def f_a8f560a60e05 : Fault := { id := "a8f560a60e05", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-246-0324», "", none⟩, words := "270A.155", evidence := .reading "270A.155" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0740: the statute cited as authority is not in the official text -/
noncomputable def f_8fc9b080afcf : Fault := { id := "8fc9b080afcf", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0740», "", none⟩, words := "270B.415", evidence := .reading "270B.415" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t851/s851-055-0072: the statute cited as authority is not in the official text -/
noncomputable def f_bd0bfd2bd810 : Fault := { id := "bd0bfd2bd810", kind := .authorityMissing, site := ⟨States.OR.Admin.T851.«s851-055-0072», "", none⟩, words := "278.278", evidence := .notAmong "278" "/us/or/code/t278/s278." States.OR.Code.T278.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0300: the statute cited as authority is not in the official text -/
noncomputable def f_348240536f0b : Fault := { id := "348240536f0b", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0300», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0330: the statute cited as authority is not in the official text -/
noncomputable def f_d98d3e0c37a2 : Fault := { id := "d98d3e0c37a2", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0330», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0420: the statute cited as authority is not in the official text -/
noncomputable def f_e7e48cc54c80 : Fault := { id := "e7e48cc54c80", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0420», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0440: the statute cited as authority is not in the official text -/
noncomputable def f_1378fb9e44d8 : Fault := { id := "1378fb9e44d8", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0440», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0450: the statute cited as authority is not in the official text -/
noncomputable def f_2547c83d55e2 : Fault := { id := "2547c83d55e2", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0450», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0460: the statute cited as authority is not in the official text -/
noncomputable def f_767a088a61b9 : Fault := { id := "767a088a61b9", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0460», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0470: the statute cited as authority is not in the official text -/
noncomputable def f_487e50fc4612 : Fault := { id := "487e50fc4612", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0470», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0490: the statute cited as authority is not in the official text -/
noncomputable def f_fd88374c81b9 : Fault := { id := "fd88374c81b9", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0490», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0620: the statute cited as authority is not in the official text -/
noncomputable def f_907be63fbddd : Fault := { id := "907be63fbddd", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0620», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0630: the statute cited as authority is not in the official text -/
noncomputable def f_176cced1de69 : Fault := { id := "176cced1de69", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0630», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-247-0640: the statute cited as authority is not in the official text -/
noncomputable def f_7d717299973c : Fault := { id := "7d717299973c", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-247-0640», "", none⟩, words := "279B.090", evidence := .notAmong "090" "/us/or/code/t279B/s279B." States.OR.Code.T279B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-022-0175: the statute cited as authority is not in the official text -/
noncomputable def f_f198a7603caa : Fault := { id := "f198a7603caa", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-022-0175», "", none⟩, words := "28.270", evidence := .notAmong "270" "/us/or/code/t28/s28." States.OR.Code.T28.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t125/s125-156-0000: the statute cited as authority is not in the official text -/
noncomputable def f_9beefbb0197b : Fault := { id := "9beefbb0197b", kind := .authorityMissing, site := ⟨States.OR.Admin.T125.«s125-156-0000», "", none⟩, words := "283.327", evidence := .notAmong "327" "/us/or/code/t283/s283." States.OR.Code.T283.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t951/s951-008-0000: the statute cited as authority is not in the official text -/
noncomputable def f_efe49c68dbf6 : Fault := { id := "efe49c68dbf6", kind := .authorityMissing, site := ⟨States.OR.Admin.T951.«s951-008-0000», "", none⟩, words := "284.385", evidence := .notAmong "385" "/us/or/code/t284/s284." States.OR.Code.T284.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t951/s951-008-0001: the statute cited as authority is not in the official text -/
noncomputable def f_8131e399810b : Fault := { id := "8131e399810b", kind := .authorityMissing, site := ⟨States.OR.Admin.T951.«s951-008-0001», "", none⟩, words := "284.385", evidence := .notAmong "385" "/us/or/code/t284/s284." States.OR.Code.T284.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t951/s951-008-0005: the statute cited as authority is not in the official text -/
noncomputable def f_5c92cab348fc : Fault := { id := "5c92cab348fc", kind := .authorityMissing, site := ⟨States.OR.Admin.T951.«s951-008-0005», "", none⟩, words := "284.385", evidence := .notAmong "385" "/us/or/code/t284/s284." States.OR.Code.T284.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t951/s951-008-0010: the statute cited as authority is not in the official text -/
noncomputable def f_3bf72159f944 : Fault := { id := "3bf72159f944", kind := .authorityMissing, site := ⟨States.OR.Admin.T951.«s951-008-0010», "", none⟩, words := "284.385", evidence := .notAmong "385" "/us/or/code/t284/s284." States.OR.Code.T284.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t740/s740-035-0165: the statute cited as authority is not in the official text -/
noncomputable def f_c382e968fb44 : Fault := { id := "c382e968fb44", kind := .authorityMissing, site := ⟨States.OR.Admin.T740.«s740-035-0165», "", none⟩, words := "285.224", evidence := .notAmong "224" "/us/or/code/t285/s285." States.OR.Code.T285.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_d28245a8fb91, f_e115e701be01, f_aa35a3d96802, f_9cc9c9e112a1, f_f075ba390e09, f_e8bd097589ee, f_77b2ea361a31, f_40d2fb60a086, f_4c3566471a69, f_a0a3d5b885c1].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_cc6dd0013ffa, f_4a98277ea02c, f_1c95411b6b04, f_a7a856929ff1, f_7fe55e51b7a1, f_c3035c2afd0b, f_fcea001dbd3b, f_cca70c6959f5, f_4dbdd429e7ef, f_3c13c7740a36].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_4e0f351966ed, f_29b187618bb0, f_5679add6ac3e, f_fc849d4c3c21, f_de59582bc1e4, f_12b77416f38e, f_d5bcba028b87, f_d58739a4ee63, f_6b4e742b3904, f_ad65803c7c38].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_3a150a301e1c, f_0ec867e787c4, f_b05bc80087cd, f_ad36220707bb, f_4d8160b86c35, f_27678ef3f647, f_e4f8493b21a1, f_1055c920ccb8, f_b356d0ddc2ce, f_0aae9d20dc13].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_4c8b6d00209a, f_62957787f1a2, f_7223474015f6, f_80566e946efd, f_f85ece9ec028, f_a9ee9b098692, f_3b35ff73cc56, f_ab3d2b5e4932, f_8f3cd5fa7728, f_6a89e6cfbedd].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_1c518090015a, f_6ae492ce57b5, f_d4e58c8142e8, f_a040f155c9af, f_082e0fff109e, f_55f93af67df0, f_a08c1ce162e6, f_e9eb62ec754a, f_02efc35d4434, f_8843997b9ea2].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_2f3b8652e13c, f_1038893a645d, f_1c926671b680, f_43baeb45d62f, f_11fcfff990d5, f_95e9ad96476f, f_6e10562635e0, f_97a8e8162033, f_9a1984e8b808, f_60e261cc6895].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_bc8b3855e321, f_c6f51b74d708, f_cb0091ec8639, f_c7b5a2baa24f, f_78d851cd26d4, f_6b45e20e10cc, f_2bbf35a48d6f, f_c5813b608457, f_6faf4a01a6b7, f_a8f560a60e05].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_8fc9b080afcf, f_bd0bfd2bd810, f_348240536f0b, f_d98d3e0c37a2, f_e7e48cc54c80, f_1378fb9e44d8, f_2547c83d55e2, f_767a088a61b9, f_487e50fc4612, f_fd88374c81b9].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_907be63fbddd, f_176cced1de69, f_7d717299973c, f_f198a7603caa, f_9beefbb0197b, f_efe49c68dbf6, f_8131e399810b, f_5c92cab348fc, f_3bf72159f944, f_c382e968fb44].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_d28245a8fb91, f_e115e701be01, f_aa35a3d96802, f_9cc9c9e112a1, f_f075ba390e09, f_e8bd097589ee, f_77b2ea361a31, f_40d2fb60a086, f_4c3566471a69, f_a0a3d5b885c1, f_cc6dd0013ffa, f_4a98277ea02c, f_1c95411b6b04, f_a7a856929ff1, f_7fe55e51b7a1, f_c3035c2afd0b, f_fcea001dbd3b, f_cca70c6959f5, f_4dbdd429e7ef, f_3c13c7740a36, f_4e0f351966ed, f_29b187618bb0, f_5679add6ac3e, f_fc849d4c3c21, f_de59582bc1e4, f_12b77416f38e, f_d5bcba028b87, f_d58739a4ee63, f_6b4e742b3904, f_ad65803c7c38, f_3a150a301e1c, f_0ec867e787c4, f_b05bc80087cd, f_ad36220707bb, f_4d8160b86c35, f_27678ef3f647, f_e4f8493b21a1, f_1055c920ccb8, f_b356d0ddc2ce, f_0aae9d20dc13, f_4c8b6d00209a, f_62957787f1a2, f_7223474015f6, f_80566e946efd, f_f85ece9ec028, f_a9ee9b098692, f_3b35ff73cc56, f_ab3d2b5e4932, f_8f3cd5fa7728, f_6a89e6cfbedd, f_1c518090015a, f_6ae492ce57b5, f_d4e58c8142e8, f_a040f155c9af, f_082e0fff109e, f_55f93af67df0, f_a08c1ce162e6, f_e9eb62ec754a, f_02efc35d4434, f_8843997b9ea2, f_2f3b8652e13c, f_1038893a645d, f_1c926671b680, f_43baeb45d62f, f_11fcfff990d5, f_95e9ad96476f, f_6e10562635e0, f_97a8e8162033, f_9a1984e8b808, f_60e261cc6895, f_bc8b3855e321, f_c6f51b74d708, f_cb0091ec8639, f_c7b5a2baa24f, f_78d851cd26d4, f_6b45e20e10cc, f_2bbf35a48d6f, f_c5813b608457, f_6faf4a01a6b7, f_a8f560a60e05, f_8fc9b080afcf, f_bd0bfd2bd810, f_348240536f0b, f_d98d3e0c37a2, f_e7e48cc54c80, f_1378fb9e44d8, f_2547c83d55e2, f_767a088a61b9, f_487e50fc4612, f_fd88374c81b9, f_907be63fbddd, f_176cced1de69, f_7d717299973c, f_f198a7603caa, f_9beefbb0197b, f_efe49c68dbf6, f_8131e399810b, f_5c92cab348fc, f_3bf72159f944, f_c382e968fb44]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_d28245a8fb91, f_e115e701be01, f_aa35a3d96802, f_9cc9c9e112a1, f_f075ba390e09, f_e8bd097589ee, f_77b2ea361a31, f_40d2fb60a086, f_4c3566471a69, f_a0a3d5b885c1, f_cc6dd0013ffa, f_4a98277ea02c, f_1c95411b6b04, f_a7a856929ff1, f_7fe55e51b7a1, f_c3035c2afd0b, f_fcea001dbd3b, f_cca70c6959f5, f_4e0f351966ed, f_29b187618bb0, f_5679add6ac3e, f_fc849d4c3c21, f_de59582bc1e4, f_12b77416f38e, f_d5bcba028b87, f_d58739a4ee63, f_6b4e742b3904, f_ad65803c7c38, f_3a150a301e1c, f_0ec867e787c4, f_b05bc80087cd, f_ad36220707bb, f_4d8160b86c35, f_e4f8493b21a1, f_1055c920ccb8, f_b356d0ddc2ce, f_0aae9d20dc13, f_4c8b6d00209a, f_62957787f1a2, f_7223474015f6, f_80566e946efd, f_f85ece9ec028, f_a9ee9b098692, f_3b35ff73cc56, f_ab3d2b5e4932, f_8f3cd5fa7728, f_6a89e6cfbedd, f_1c518090015a, f_6ae492ce57b5, f_d4e58c8142e8, f_a040f155c9af, f_082e0fff109e, f_55f93af67df0, f_a08c1ce162e6, f_e9eb62ec754a, f_02efc35d4434, f_8843997b9ea2, f_2f3b8652e13c, f_1038893a645d, f_1c926671b680, f_43baeb45d62f, f_11fcfff990d5, f_95e9ad96476f, f_6e10562635e0, f_97a8e8162033, f_9a1984e8b808, f_60e261cc6895, f_bc8b3855e321, f_c6f51b74d708, f_c7b5a2baa24f, f_78d851cd26d4, f_6b45e20e10cc, f_2bbf35a48d6f, f_c5813b608457, f_bd0bfd2bd810, f_348240536f0b, f_d98d3e0c37a2, f_e7e48cc54c80, f_1378fb9e44d8, f_2547c83d55e2, f_767a088a61b9, f_487e50fc4612, f_fd88374c81b9, f_907be63fbddd, f_176cced1de69, f_7d717299973c, f_f198a7603caa, f_9beefbb0197b, f_efe49c68dbf6, f_8131e399810b, f_5c92cab348fc, f_3bf72159f944, f_c382e968fb44].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.AuthorityMissing.F0
