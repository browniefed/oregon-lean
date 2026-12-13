import UsLaw.Kernel.Fault
import States.OR.Admin.T160.S0
import States.OR.Admin.T340.S0
import States.OR.Admin.T416.S0
import States.OR.Admin.T437.S1
import States.OR.Admin.T603.S0
import States.OR.Admin.T603.S1
import States.OR.Admin.T603.S2
import States.OR.Admin.T603.S4
import States.OR.Admin.T603.S5
import States.OR.Admin.T611.S0
import States.OR.Admin.T629.S0
import States.OR.Admin.T629.S1
import States.OR.Admin.T632.S0
import States.OR.Admin.T635.S0
import States.OR.Admin.T635.S1
import States.OR.Admin.T635.S2
import States.OR.Admin.T645.S0
import States.OR.Admin.T660.S0
import States.OR.Admin.T669.S0
import States.OR.Admin.T690.S0
import States.OR.Admin.T690.S1
import States.OR.Admin.T690.S2
import States.OR.Admin.T690.S3
import States.OR.Admin.T813.S0
import States.OR.Admin.T855.S0
import States.OR.Admin.T855.S1
import States.OR.Admin.T863.S0
import States.OR.Admin.T875.S0
import States.OR.Code.T483.Index
import States.OR.Code.T496.Index
import States.OR.Code.T498.Index
import States.OR.Code.T506.Index
import States.OR.Code.T508.Index
import States.OR.Code.T517.Index
import States.OR.Code.T520.Index
import States.OR.Code.T522.Index
import States.OR.Code.T527.Index
import States.OR.Code.T536.Index
import States.OR.Code.T537.Index
import States.OR.Code.T56.Index
import States.OR.Code.T576.Index
import States.OR.Code.T596.Index
import States.OR.Code.T603.Index
import States.OR.Code.T606.Index
import States.OR.Code.T616.Index
import States.OR.Code.T62.Index

namespace States.OR.Faults.AuthorityMissing.F4
open UsLaw

/-- /us/or/admin/t340/s340-016-0009: the statute cited as authority is not in the official text -/
noncomputable def f_ba32846ccc54 : Fault := { id := "ba32846ccc54", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-016-0009», "", none⟩, words := "483.335(5)", evidence := .notAmong "335" "/us/or/code/t483/s483." States.OR.Code.T483.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t660/s660-012-0160: the statute cited as authority is not in the official text -/
noncomputable def f_1dd78f4f72b0 : Fault := { id := "1dd78f4f72b0", kind := .authorityMissing, site := ⟨States.OR.Admin.T660.«s660-012-0160», "", none⟩, words := "486A.205", evidence := .reading "486A.205" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t855/s855-041-1046: the statute cited as authority is not in the official text -/
noncomputable def f_ba48df44463c : Fault := { id := "ba48df44463c", kind := .authorityMissing, site := ⟨States.OR.Admin.T855.«s855-041-1046», "", none⟩, words := "495A.218", evidence := .reading "495A.218" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t855/s855-139-0460: the statute cited as authority is not in the official text -/
noncomputable def f_f34f61d2e283 : Fault := { id := "f34f61d2e283", kind := .authorityMissing, site := ⟨States.OR.Admin.T855.«s855-139-0460», "", none⟩, words := "495A.218", evidence := .reading "495A.218" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-010-0159: the statute cited as authority is not in the official text -/
noncomputable def f_735dff8fc6f3 : Fault := { id := "735dff8fc6f3", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-010-0159», "", none⟩, words := "496.497", evidence := .notAmong "497" "/us/or/code/t496/s496." States.OR.Code.T496.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-043-0058: the statute cited as authority is not in the official text -/
noncomputable def f_48fdb29fe1fd : Fault := { id := "48fdb29fe1fd", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-043-0058», "", none⟩, words := "498.043", evidence := .notAmong "043" "/us/or/code/t498/s498." States.OR.Code.T498.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-001-0105: the statute cited as authority is not in the official text -/
noncomputable def f_7f9f9b03ecb2 : Fault := { id := "7f9f9b03ecb2", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-001-0105», "", none⟩, words := "498.118", evidence := .notAmong "118" "/us/or/code/t498/s498." States.OR.Code.T498.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-005-0455: the statute cited as authority is not in the official text -/
noncomputable def f_e9abb5fc24c0 : Fault := { id := "e9abb5fc24c0", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-005-0455», "", none⟩, words := "506.931", evidence := .notAmong "931" "/us/or/code/t506/s506." States.OR.Code.T506.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-005-0929: the statute cited as authority is not in the official text -/
noncomputable def f_337abc250591 : Fault := { id := "337abc250591", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-005-0929», "", none⟩, words := "508.036", evidence := .notAmong "036" "/us/or/code/t508/s508." States.OR.Code.T508.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-006-0135: the statute cited as authority is not in the official text -/
noncomputable def f_ce16389bb319 : Fault := { id := "ce16389bb319", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-006-0135», "", none⟩, words := "508.036", evidence := .notAmong "036" "/us/or/code/t508/s508." States.OR.Code.T508.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-035-0005: the statute cited as authority is not in the official text -/
noncomputable def f_7606c9bbe72b : Fault := { id := "7606c9bbe72b", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-035-0005», "", none⟩, words := "517.517", evidence := .notAmong "517" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0005: the statute cited as authority is not in the official text -/
noncomputable def f_864bbf556896 : Fault := { id := "864bbf556896", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0005», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0010: the statute cited as authority is not in the official text -/
noncomputable def f_df0c8d0eba72 : Fault := { id := "df0c8d0eba72", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0010», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0015: the statute cited as authority is not in the official text -/
noncomputable def f_d58e5578c23a : Fault := { id := "d58e5578c23a", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0015», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0020: the statute cited as authority is not in the official text -/
noncomputable def f_5ed8c35c8660 : Fault := { id := "5ed8c35c8660", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0020», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0025: the statute cited as authority is not in the official text -/
noncomputable def f_6b5a80c2bf09 : Fault := { id := "6b5a80c2bf09", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0025», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0030: the statute cited as authority is not in the official text -/
noncomputable def f_07ae7b5ba9b4 : Fault := { id := "07ae7b5ba9b4", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0030», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0035: the statute cited as authority is not in the official text -/
noncomputable def f_9ad0c5b35b8a : Fault := { id := "9ad0c5b35b8a", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0035», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0040: the statute cited as authority is not in the official text -/
noncomputable def f_4a641156a3b1 : Fault := { id := "4a641156a3b1", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0040», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0045: the statute cited as authority is not in the official text -/
noncomputable def f_6f0c024c7e91 : Fault := { id := "6f0c024c7e91", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0045», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0050: the statute cited as authority is not in the official text -/
noncomputable def f_3ed69a1fef84 : Fault := { id := "3ed69a1fef84", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0050», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0055: the statute cited as authority is not in the official text -/
noncomputable def f_19cd3abe921f : Fault := { id := "19cd3abe921f", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0055», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0060: the statute cited as authority is not in the official text -/
noncomputable def f_95d2ff39eb13 : Fault := { id := "95d2ff39eb13", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0060», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0070: the statute cited as authority is not in the official text -/
noncomputable def f_f691640250c5 : Fault := { id := "f691640250c5", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0070», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0075: the statute cited as authority is not in the official text -/
noncomputable def f_a03130462a1e : Fault := { id := "a03130462a1e", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0075», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0077: the statute cited as authority is not in the official text -/
noncomputable def f_4d79b8afd980 : Fault := { id := "4d79b8afd980", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0077», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0080: the statute cited as authority is not in the official text -/
noncomputable def f_f7c0c5a49770 : Fault := { id := "f7c0c5a49770", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0080», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0085: the statute cited as authority is not in the official text -/
noncomputable def f_e3b2e860a681 : Fault := { id := "e3b2e860a681", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0085», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0090: the statute cited as authority is not in the official text -/
noncomputable def f_e82f926e2608 : Fault := { id := "e82f926e2608", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0090», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0095: the statute cited as authority is not in the official text -/
noncomputable def f_289f80acff8e : Fault := { id := "289f80acff8e", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0095», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0100: the statute cited as authority is not in the official text -/
noncomputable def f_49a39eb4140b : Fault := { id := "49a39eb4140b", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0100», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0105: the statute cited as authority is not in the official text -/
noncomputable def f_4e58ed68969f : Fault := { id := "4e58ed68969f", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0105», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0110: the statute cited as authority is not in the official text -/
noncomputable def f_cb12edaf982d : Fault := { id := "cb12edaf982d", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0110», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0115: the statute cited as authority is not in the official text -/
noncomputable def f_44fffb65cb07 : Fault := { id := "44fffb65cb07", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0115», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0118: the statute cited as authority is not in the official text -/
noncomputable def f_e119a3639375 : Fault := { id := "e119a3639375", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0118», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0120: the statute cited as authority is not in the official text -/
noncomputable def f_22ebf318208b : Fault := { id := "22ebf318208b", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0120», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0125: the statute cited as authority is not in the official text -/
noncomputable def f_16ae052e8aa0 : Fault := { id := "16ae052e8aa0", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0125», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0130: the statute cited as authority is not in the official text -/
noncomputable def f_cff28b7e611d : Fault := { id := "cff28b7e611d", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0130», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0135: the statute cited as authority is not in the official text -/
noncomputable def f_4b0d5c432c5c : Fault := { id := "4b0d5c432c5c", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0135», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0140: the statute cited as authority is not in the official text -/
noncomputable def f_492778ea40b3 : Fault := { id := "492778ea40b3", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0140», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0145: the statute cited as authority is not in the official text -/
noncomputable def f_ef034d205cc2 : Fault := { id := "ef034d205cc2", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0145», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0150: the statute cited as authority is not in the official text -/
noncomputable def f_fb74c17beacc : Fault := { id := "fb74c17beacc", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0150», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-037-0155: the statute cited as authority is not in the official text -/
noncomputable def f_c0fd862c3838 : Fault := { id := "c0fd862c3838", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-037-0155», "", none⟩, words := "517.995", evidence := .notAmong "995" "/us/or/code/t517/s517." States.OR.Code.T517.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t416/s416-425-0000: the statute cited as authority is not in the official text -/
noncomputable def f_87d32bd65744 : Fault := { id := "87d32bd65744", kind := .authorityMissing, site := ⟨States.OR.Admin.T416.«s416-425-0000», "", none⟩, words := "520.505", evidence := .notAmong "505" "/us/or/code/t520/s520." States.OR.Code.T520.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t416/s416-425-0010: the statute cited as authority is not in the official text -/
noncomputable def f_e134e1b8fe04 : Fault := { id := "e134e1b8fe04", kind := .authorityMissing, site := ⟨States.OR.Admin.T416.«s416-425-0010», "", none⟩, words := "520.505", evidence := .notAmong "505" "/us/or/code/t520/s520." States.OR.Code.T520.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t416/s416-425-0020: the statute cited as authority is not in the official text -/
noncomputable def f_59513b846d61 : Fault := { id := "59513b846d61", kind := .authorityMissing, site := ⟨States.OR.Admin.T416.«s416-425-0020», "", none⟩, words := "520.505", evidence := .notAmong "505" "/us/or/code/t520/s520." States.OR.Code.T520.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t632/s632-010-0157: the statute cited as authority is not in the official text -/
noncomputable def f_7da653399508 : Fault := { id := "7da653399508", kind := .authorityMissing, site := ⟨States.OR.Admin.T632.«s632-010-0157», "", none⟩, words := "522.434", evidence := .notAmong "434" "/us/or/code/t522/s522." States.OR.Code.T522.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t629/s629-605-0210: the statute cited as authority is not in the official text -/
noncomputable def f_3ecbefb9236a : Fault := { id := "3ecbefb9236a", kind := .authorityMissing, site := ⟨States.OR.Admin.T629.«s629-605-0210», "", none⟩, words := "527.7210", evidence := .notAmong "7210" "/us/or/code/t527/s527." States.OR.Code.T527.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-077-0010: the statute cited as authority is not in the official text -/
noncomputable def f_8ec7f750b07d : Fault := { id := "8ec7f750b07d", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-077-0010», "", none⟩, words := "536.332", evidence := .notAmong "332" "/us/or/code/t536/s536." States.OR.Code.T536.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-509-0160: the statute cited as authority is not in the official text -/
noncomputable def f_8d3eba219064 : Fault := { id := "8d3eba219064", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-509-0160», "", none⟩, words := "536.358", evidence := .notAmong "358" "/us/or/code/t536/s536." States.OR.Code.T536.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-380-4030: the statute cited as authority is not in the official text -/
noncomputable def f_e8a1ee2b2e71 : Fault := { id := "e8a1ee2b2e71", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-380-4030», "", none⟩, words := "536.620", evidence := .notAmong "620" "/us/or/code/t536/s536." States.OR.Code.T536.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-380-5050: the statute cited as authority is not in the official text -/
noncomputable def f_9f1b52c0a4e1 : Fault := { id := "9f1b52c0a4e1", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-380-5050», "", none⟩, words := "536.623", evidence := .notAmong "623" "/us/or/code/t536/s536." States.OR.Code.T536.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-205-0045: the statute cited as authority is not in the official text -/
noncomputable def f_2003958a47e1 : Fault := { id := "2003958a47e1", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-205-0045», "", none⟩, words := "536.992", evidence := .notAmong "992" "/us/or/code/t536/s536." States.OR.Code.T536.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-310-0200: the statute cited as authority is not in the official text -/
noncomputable def f_cbd642a70aba : Fault := { id := "cbd642a70aba", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-310-0200», "", none⟩, words := "537.077", evidence := .notAmong "077" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-310-0220: the statute cited as authority is not in the official text -/
noncomputable def f_c4fcf5a5bb56 : Fault := { id := "c4fcf5a5bb56", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-310-0220», "", none⟩, words := "537.077", evidence := .notAmong "077" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0005: the statute cited as authority is not in the official text -/
noncomputable def f_d32e13552909 : Fault := { id := "d32e13552909", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0005», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0010: the statute cited as authority is not in the official text -/
noncomputable def f_7d3532b4cbd3 : Fault := { id := "7d3532b4cbd3", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0010», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0030: the statute cited as authority is not in the official text -/
noncomputable def f_d2ddd8931427 : Fault := { id := "d2ddd8931427", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0030», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0050: the statute cited as authority is not in the official text -/
noncomputable def f_ccea980c2808 : Fault := { id := "ccea980c2808", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0050», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0070: the statute cited as authority is not in the official text -/
noncomputable def f_d5f983b9f0a6 : Fault := { id := "d5f983b9f0a6", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0070», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0100: the statute cited as authority is not in the official text -/
noncomputable def f_d38215f6264c : Fault := { id := "d38215f6264c", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0100», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0110: the statute cited as authority is not in the official text -/
noncomputable def f_826bd71744fe : Fault := { id := "826bd71744fe", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0110», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0150: the statute cited as authority is not in the official text -/
noncomputable def f_2626c4a74a96 : Fault := { id := "2626c4a74a96", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0150», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0310: the statute cited as authority is not in the official text -/
noncomputable def f_f0baca146728 : Fault := { id := "f0baca146728", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0310», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-013-0350: the statute cited as authority is not in the official text -/
noncomputable def f_f2d7e0699c1b : Fault := { id := "f2d7e0699c1b", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-013-0350», "", none⟩, words := "537.325", evidence := .notAmong "325" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t690/s690-240-0560: the statute cited as authority is not in the official text -/
noncomputable def f_45aaa187c535 : Fault := { id := "45aaa187c535", kind := .authorityMissing, site := ⟨States.OR.Admin.T690.«s690-240-0560», "", none⟩, words := "537.7952", evidence := .notAmong "7952" "/us/or/code/t537/s537." States.OR.Code.T537.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-030-0034: the statute cited as authority is not in the official text -/
noncomputable def f_10116e1aef2a : Fault := { id := "10116e1aef2a", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-030-0034», "", none⟩, words := "56.723", evidence := .notAmong "723" "/us/or/code/t56/s56." States.OR.Code.T56.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-047-0100: the statute cited as authority is not in the official text -/
noncomputable def f_9a464f3fa2e6 : Fault := { id := "9a464f3fa2e6", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-047-0100», "", none⟩, words := "574.744", evidence := .reading "574.744" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t669/s669-001-0000: the statute cited as authority is not in the official text -/
noncomputable def f_ad32a2239796 : Fault := { id := "ad32a2239796", kind := .authorityMissing, site := ⟨States.OR.Admin.T669.«s669-001-0000», "", none⟩, words := "575.305", evidence := .reading "575.305" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t645/s645-010-0005: the statute cited as authority is not in the official text -/
noncomputable def f_7c6600b25e96 : Fault := { id := "7c6600b25e96", kind := .authorityMissing, site := ⟨States.OR.Admin.T645.«s645-010-0005», "", none⟩, words := "575.585", evidence := .reading "575.585" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t611/s611-040-0100: the statute cited as authority is not in the official text -/
noncomputable def f_b7db3fea2580 : Fault := { id := "b7db3fea2580", kind := .authorityMissing, site := ⟨States.OR.Admin.T611.«s611-040-0100», "", none⟩, words := "576.264", evidence := .notAmong "264" "/us/or/code/t576/s576." States.OR.Code.T576.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-011-1900: the statute cited as authority is not in the official text -/
noncomputable def f_df3dbe3cb0e2 : Fault := { id := "df3dbe3cb0e2", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-011-1900», "", none⟩, words := "591.416", evidence := .reading "591.416" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-011-1910: the statute cited as authority is not in the official text -/
noncomputable def f_835d2eb2fa2f : Fault := { id := "835d2eb2fa2f", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-011-1910», "", none⟩, words := "591.416", evidence := .reading "591.416" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-0500: the statute cited as authority is not in the official text -/
noncomputable def f_1d4314b6c076 : Fault := { id := "1d4314b6c076", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-0500», "", none⟩, words := "593.392", evidence := .reading "593.392" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-012-0250: the statute cited as authority is not in the official text -/
noncomputable def f_7c28f023f1b1 : Fault := { id := "7c28f023f1b1", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-012-0250», "", none⟩, words := "596.955", evidence := .notAmong "955" "/us/or/code/t596/s596." States.OR.Code.T596.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-0315: the statute cited as authority is not in the official text -/
noncomputable def f_d919586cd758 : Fault := { id := "d919586cd758", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-0315», "", none⟩, words := "603.026", evidence := .notAmong "026" "/us/or/code/t603/s603." States.OR.Code.T603.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-0340: the statute cited as authority is not in the official text -/
noncomputable def f_f0063359dcca : Fault := { id := "f0063359dcca", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-0340», "", none⟩, words := "603.036", evidence := .notAmong "036" "/us/or/code/t603/s603." States.OR.Code.T603.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t875/s875-040-0000: the statute cited as authority is not in the official text -/
noncomputable def f_9f8a0cd75420 : Fault := { id := "9f8a0cd75420", kind := .authorityMissing, site := ⟨States.OR.Admin.T875.«s875-040-0000», "", none⟩, words := "606.110", evidence := .notAmong "110" "/us/or/code/t606/s606." States.OR.Code.T606.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t863/s863-025-0068: the statute cited as authority is not in the official text -/
noncomputable def f_dd67d60ed72e : Fault := { id := "dd67d60ed72e", kind := .authorityMissing, site := ⟨States.OR.Admin.T863.«s863-025-0068», "", none⟩, words := "606.381", evidence := .notAmong "381" "/us/or/code/t606/s606." States.OR.Code.T606.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-0700: the statute cited as authority is not in the official text -/
noncomputable def f_26fbf448b6be : Fault := { id := "26fbf448b6be", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-0700», "", none⟩, words := "613.065", evidence := .reading "613.065" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-1004: the statute cited as authority is not in the official text -/
noncomputable def f_f5c5d25a5e8d : Fault := { id := "f5c5d25a5e8d", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-1004», "", none⟩, words := "616.046", evidence := .notAmong "046" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0330: the statute cited as authority is not in the official text -/
noncomputable def f_705c5f530532 : Fault := { id := "705c5f530532", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0330», "", none⟩, words := "616.273", evidence := .notAmong "273" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0335: the statute cited as authority is not in the official text -/
noncomputable def f_e04cf81cb396 : Fault := { id := "e04cf81cb396", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0335», "", none⟩, words := "616.273", evidence := .notAmong "273" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0520: the statute cited as authority is not in the official text -/
noncomputable def f_f374780dbdeb : Fault := { id := "f374780dbdeb", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0520», "", none⟩, words := "616.692", evidence := .notAmong "692" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-013-0603: the statute cited as authority is not in the official text -/
noncomputable def f_af450d9f4b48 : Fault := { id := "af450d9f4b48", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-013-0603», "", none⟩, words := "616.697", evidence := .notAmong "697" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0520: the statute cited as authority is not in the official text -/
noncomputable def f_cce26b706eb2 : Fault := { id := "cce26b706eb2", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0520», "", none⟩, words := "616.697", evidence := .notAmong "697" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0525: the statute cited as authority is not in the official text -/
noncomputable def f_e16ac7ffa333 : Fault := { id := "e16ac7ffa333", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0525», "", none⟩, words := "616.697", evidence := .notAmong "697" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0530: the statute cited as authority is not in the official text -/
noncomputable def f_c9e8b212e430 : Fault := { id := "c9e8b212e430", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0530», "", none⟩, words := "616.697", evidence := .notAmong "697" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-025-0535: the statute cited as authority is not in the official text -/
noncomputable def f_2956b7045816 : Fault := { id := "2956b7045816", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-025-0535», "", none⟩, words := "616.697", evidence := .notAmong "697" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-100-0105: the statute cited as authority is not in the official text -/
noncomputable def f_7ad4f6f4d30b : Fault := { id := "7ad4f6f4d30b", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-100-0105», "", none⟩, words := "616.697", evidence := .notAmong "697" "/us/or/code/t616/s616." States.OR.Code.T616.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-029-0405: the statute cited as authority is not in the official text -/
noncomputable def f_486b7a8b124b : Fault := { id := "486b7a8b124b", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-029-0405», "", none⟩, words := "617.700", evidence := .reading "617.700" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-076-0016: the statute cited as authority is not in the official text -/
noncomputable def f_c83f144308e3 : Fault := { id := "c83f144308e3", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0016», "", none⟩, words := "62.0115", evidence := .notAmong "0115" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-076-0018: the statute cited as authority is not in the official text -/
noncomputable def f_0c0d0842828d : Fault := { id := "0c0d0842828d", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0018», "", none⟩, words := "62.0115", evidence := .notAmong "0115" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-076-0019: the statute cited as authority is not in the official text -/
noncomputable def f_aa7a95e9e458 : Fault := { id := "aa7a95e9e458", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0019», "", none⟩, words := "62.0115", evidence := .notAmong "0115" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-076-0021: the statute cited as authority is not in the official text -/
noncomputable def f_ab7dd7aaf159 : Fault := { id := "ab7dd7aaf159", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0021», "", none⟩, words := "62.0115", evidence := .notAmong "0115" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-076-0022: the statute cited as authority is not in the official text -/
noncomputable def f_9e10674b60bb : Fault := { id := "9e10674b60bb", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0022», "", none⟩, words := "62.0115", evidence := .notAmong "0115" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t160/s160-010-0100: the statute cited as authority is not in the official text -/
noncomputable def f_bceaa7de786d : Fault := { id := "bceaa7de786d", kind := .authorityMissing, site := ⟨States.OR.Admin.T160.«s160-010-0100», "", none⟩, words := "62.453", evidence := .notAmong "453" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t603/s603-076-0106: the statute cited as authority is not in the official text -/
noncomputable def f_dbb8fa654af5 : Fault := { id := "dbb8fa654af5", kind := .authorityMissing, site := ⟨States.OR.Admin.T603.«s603-076-0106», "", none⟩, words := "62.846(2)(3)(4)", evidence := .notAmong "846" "/us/or/code/t62/s62." States.OR.Code.T62.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t629/s629-029-0000: the statute cited as authority is not in the official text -/
noncomputable def f_303f74ce0903 : Fault := { id := "303f74ce0903", kind := .authorityMissing, site := ⟨States.OR.Admin.T629.«s629-029-0000», "", none⟩, words := "630.050", evidence := .reading "630.050" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t437/s437-003-0080: the statute cited as authority is not in the official text -/
noncomputable def f_97d6bc1d6045 : Fault := { id := "97d6bc1d6045", kind := .authorityMissing, site := ⟨States.OR.Admin.T437.«s437-003-0080», "", none⟩, words := "643.014(1)", evidence := .reading "643.014(1)" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_ba32846ccc54, f_1dd78f4f72b0, f_ba48df44463c, f_f34f61d2e283, f_735dff8fc6f3, f_48fdb29fe1fd, f_7f9f9b03ecb2, f_e9abb5fc24c0, f_337abc250591, f_ce16389bb319].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_7606c9bbe72b, f_864bbf556896, f_df0c8d0eba72, f_d58e5578c23a, f_5ed8c35c8660, f_6b5a80c2bf09, f_07ae7b5ba9b4, f_9ad0c5b35b8a, f_4a641156a3b1, f_6f0c024c7e91].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_3ed69a1fef84, f_19cd3abe921f, f_95d2ff39eb13, f_f691640250c5, f_a03130462a1e, f_4d79b8afd980, f_f7c0c5a49770, f_e3b2e860a681, f_e82f926e2608, f_289f80acff8e].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_49a39eb4140b, f_4e58ed68969f, f_cb12edaf982d, f_44fffb65cb07, f_e119a3639375, f_22ebf318208b, f_16ae052e8aa0, f_cff28b7e611d, f_4b0d5c432c5c, f_492778ea40b3].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_ef034d205cc2, f_fb74c17beacc, f_c0fd862c3838, f_87d32bd65744, f_e134e1b8fe04, f_59513b846d61, f_7da653399508, f_3ecbefb9236a, f_8ec7f750b07d, f_8d3eba219064].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_e8a1ee2b2e71, f_9f1b52c0a4e1, f_2003958a47e1, f_cbd642a70aba, f_c4fcf5a5bb56, f_d32e13552909, f_7d3532b4cbd3, f_d2ddd8931427, f_ccea980c2808, f_d5f983b9f0a6].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_d38215f6264c, f_826bd71744fe, f_2626c4a74a96, f_f0baca146728, f_f2d7e0699c1b, f_45aaa187c535, f_10116e1aef2a, f_9a464f3fa2e6, f_ad32a2239796, f_7c6600b25e96].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_b7db3fea2580, f_df3dbe3cb0e2, f_835d2eb2fa2f, f_1d4314b6c076, f_7c28f023f1b1, f_d919586cd758, f_f0063359dcca, f_9f8a0cd75420, f_dd67d60ed72e, f_26fbf448b6be].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_f5c5d25a5e8d, f_705c5f530532, f_e04cf81cb396, f_f374780dbdeb, f_af450d9f4b48, f_cce26b706eb2, f_e16ac7ffa333, f_c9e8b212e430, f_2956b7045816, f_7ad4f6f4d30b].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_486b7a8b124b, f_c83f144308e3, f_0c0d0842828d, f_aa7a95e9e458, f_ab7dd7aaf159, f_9e10674b60bb, f_bceaa7de786d, f_dbb8fa654af5, f_303f74ce0903, f_97d6bc1d6045].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_ba32846ccc54, f_1dd78f4f72b0, f_ba48df44463c, f_f34f61d2e283, f_735dff8fc6f3, f_48fdb29fe1fd, f_7f9f9b03ecb2, f_e9abb5fc24c0, f_337abc250591, f_ce16389bb319, f_7606c9bbe72b, f_864bbf556896, f_df0c8d0eba72, f_d58e5578c23a, f_5ed8c35c8660, f_6b5a80c2bf09, f_07ae7b5ba9b4, f_9ad0c5b35b8a, f_4a641156a3b1, f_6f0c024c7e91, f_3ed69a1fef84, f_19cd3abe921f, f_95d2ff39eb13, f_f691640250c5, f_a03130462a1e, f_4d79b8afd980, f_f7c0c5a49770, f_e3b2e860a681, f_e82f926e2608, f_289f80acff8e, f_49a39eb4140b, f_4e58ed68969f, f_cb12edaf982d, f_44fffb65cb07, f_e119a3639375, f_22ebf318208b, f_16ae052e8aa0, f_cff28b7e611d, f_4b0d5c432c5c, f_492778ea40b3, f_ef034d205cc2, f_fb74c17beacc, f_c0fd862c3838, f_87d32bd65744, f_e134e1b8fe04, f_59513b846d61, f_7da653399508, f_3ecbefb9236a, f_8ec7f750b07d, f_8d3eba219064, f_e8a1ee2b2e71, f_9f1b52c0a4e1, f_2003958a47e1, f_cbd642a70aba, f_c4fcf5a5bb56, f_d32e13552909, f_7d3532b4cbd3, f_d2ddd8931427, f_ccea980c2808, f_d5f983b9f0a6, f_d38215f6264c, f_826bd71744fe, f_2626c4a74a96, f_f0baca146728, f_f2d7e0699c1b, f_45aaa187c535, f_10116e1aef2a, f_9a464f3fa2e6, f_ad32a2239796, f_7c6600b25e96, f_b7db3fea2580, f_df3dbe3cb0e2, f_835d2eb2fa2f, f_1d4314b6c076, f_7c28f023f1b1, f_d919586cd758, f_f0063359dcca, f_9f8a0cd75420, f_dd67d60ed72e, f_26fbf448b6be, f_f5c5d25a5e8d, f_705c5f530532, f_e04cf81cb396, f_f374780dbdeb, f_af450d9f4b48, f_cce26b706eb2, f_e16ac7ffa333, f_c9e8b212e430, f_2956b7045816, f_7ad4f6f4d30b, f_486b7a8b124b, f_c83f144308e3, f_0c0d0842828d, f_aa7a95e9e458, f_ab7dd7aaf159, f_9e10674b60bb, f_bceaa7de786d, f_dbb8fa654af5, f_303f74ce0903, f_97d6bc1d6045]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_ba32846ccc54, f_735dff8fc6f3, f_48fdb29fe1fd, f_7f9f9b03ecb2, f_e9abb5fc24c0, f_337abc250591, f_ce16389bb319, f_7606c9bbe72b, f_864bbf556896, f_df0c8d0eba72, f_d58e5578c23a, f_5ed8c35c8660, f_6b5a80c2bf09, f_07ae7b5ba9b4, f_9ad0c5b35b8a, f_4a641156a3b1, f_6f0c024c7e91, f_3ed69a1fef84, f_19cd3abe921f, f_95d2ff39eb13, f_f691640250c5, f_a03130462a1e, f_4d79b8afd980, f_f7c0c5a49770, f_e3b2e860a681, f_e82f926e2608, f_289f80acff8e, f_49a39eb4140b, f_4e58ed68969f, f_cb12edaf982d, f_44fffb65cb07, f_e119a3639375, f_22ebf318208b, f_16ae052e8aa0, f_cff28b7e611d, f_4b0d5c432c5c, f_492778ea40b3, f_ef034d205cc2, f_fb74c17beacc, f_c0fd862c3838, f_87d32bd65744, f_e134e1b8fe04, f_59513b846d61, f_7da653399508, f_3ecbefb9236a, f_8ec7f750b07d, f_8d3eba219064, f_e8a1ee2b2e71, f_9f1b52c0a4e1, f_2003958a47e1, f_cbd642a70aba, f_c4fcf5a5bb56, f_d32e13552909, f_7d3532b4cbd3, f_d2ddd8931427, f_ccea980c2808, f_d5f983b9f0a6, f_d38215f6264c, f_826bd71744fe, f_2626c4a74a96, f_f0baca146728, f_f2d7e0699c1b, f_45aaa187c535, f_10116e1aef2a, f_b7db3fea2580, f_7c28f023f1b1, f_d919586cd758, f_f0063359dcca, f_9f8a0cd75420, f_dd67d60ed72e, f_f5c5d25a5e8d, f_705c5f530532, f_e04cf81cb396, f_f374780dbdeb, f_af450d9f4b48, f_cce26b706eb2, f_e16ac7ffa333, f_c9e8b212e430, f_2956b7045816, f_7ad4f6f4d30b, f_c83f144308e3, f_0c0d0842828d, f_aa7a95e9e458, f_ab7dd7aaf159, f_9e10674b60bb, f_bceaa7de786d, f_dbb8fa654af5].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.AuthorityMissing.F4
