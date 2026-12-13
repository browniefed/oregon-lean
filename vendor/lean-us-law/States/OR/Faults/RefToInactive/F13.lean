import UsLaw.Kernel.Fault
import States.OR.Admin.T137.S2
import States.OR.Admin.T150.S1
import States.OR.Admin.T150.S2
import States.OR.Admin.T230.S0
import States.OR.Admin.T330.S0
import States.OR.Admin.T340.S0
import States.OR.Admin.T340.S1
import States.OR.Admin.T340.S2
import States.OR.Admin.T340.S3
import States.OR.Admin.T340.S5
import States.OR.Admin.T340.S6
import States.OR.Admin.T411.S0
import States.OR.Admin.T411.S1
import States.OR.Admin.T415.S0
import States.OR.Admin.T632.S0
import States.OR.Admin.T635.S4
import States.OR.Admin.T660.S0
import States.OR.Admin.T813.S0
import States.OR.Admin.T813.S1
import States.OR.Admin.T813.S2
import States.OR.Admin.T860.S1
import States.OR.Admin.T918.S0
import States.OR.Admin.T918.S1
import States.OR.Admin.T918.S2
import States.OR.Code.T443.S0
import States.OR.Code.T447.S0
import States.OR.Code.T449.S0
import States.OR.Code.T454.S0
import States.OR.Code.T455.S0
import States.OR.Code.T456.S0
import States.OR.Code.T458.S0
import States.OR.Code.T459A.S0
import States.OR.Code.T46.S0
import States.OR.Code.T460.S0
import States.OR.Code.T463.S0
import States.OR.Code.T465.S0
import States.OR.Code.T466.S0
import States.OR.Code.T468.S0
import States.OR.Code.T468.S1
import States.OR.Code.T468A.S0
import States.OR.Code.T468B.S0
import States.OR.Code.T469.S0
import States.OR.Code.T479.S0
import States.OR.Code.T537.S0

namespace States.OR.Faults.RefToInactive.F13
open UsLaw

/-- /us/or/admin/t411/s411-046-0110/27: the provision cited is repealed or renumbered -/
noncomputable def f_d29cb57606ed : Fault := { id := "d29cb57606ed", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-046-0110», "27", some 61⟩, words := "ORS 443.005", evidence := .inactive States.OR.Code.T443.«s443.005» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t411/s411-054-0026/2/k: the provision cited is repealed or renumbered -/
noncomputable def f_10e552643906 : Fault := { id := "10e552643906", kind := .refToInactive, site := ⟨States.OR.Admin.T411.«s411-054-0026», "2/k", some 12⟩, words := "ORS 443.437", evidence := .inactive States.OR.Code.T443.«s443.437» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t415/s415-012-0065/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_526c563e9c18 : Fault := { id := "526c563e9c18", kind := .refToInactive, site := ⟨States.OR.Admin.T415.«s415-012-0065», "2/b", some 3⟩, words := "ORS 443.440", evidence := .inactive States.OR.Code.T443.«s443.440» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t479/s479.540/17: Live definition reference to ORS 443.580, repealed in 1989. -/
noncomputable def f_9c8a1069b831 : Fault := { id := "9c8a1069b831", kind := .refToInactive, site := ⟨States.OR.Code.T479.«s479.540», "17", some 72⟩, words := "ORS 443.580", evidence := .inactive States.OR.Code.T443.«s443.580» "", note := "Live definition reference to ORS 443.580, repealed in 1989." }
/-- /us/or/admin/t918/s918-100-0070/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_277f691f9c1d : Fault := { id := "277f691f9c1d", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-100-0070», "2/a", some 2⟩, words := "ORS 447.030", evidence := .inactive States.OR.Code.T447.«s447.030» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-695-0000/3/b: the provision cited is repealed or renumbered -/
noncomputable def f_b4f125cb9d51 : Fault := { id := "b4f125cb9d51", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-695-0000», "3/b", some 4⟩, words := "ORS 447.030", evidence := .inactive States.OR.Code.T447.«s447.030» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-780-0130/1: the provision cited is repealed or renumbered -/
noncomputable def f_aafb88e88bfa : Fault := { id := "aafb88e88bfa", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-780-0130», "1", some 0⟩, words := "ORS 447.030", evidence := .inactive States.OR.Code.T447.«s447.030» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t150/s150-315-0140/2: the provision cited is repealed or renumbered -/
noncomputable def f_3b5bcbe096f3 : Fault := { id := "3b5bcbe096f3", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-315-0140», "2", some 1⟩, words := "ORS 449.625", evidence := .inactive States.OR.Code.T449.«s449.625» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-046-0035/2: the provision cited is repealed or renumbered -/
noncomputable def f_000c11771e89 : Fault := { id := "000c11771e89", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-046-0035», "2", some 3⟩, words := "ORS 449.990", evidence := .inactive States.OR.Code.T449.«s449.990» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-052-0025/4/b: the provision cited is repealed or renumbered -/
noncomputable def f_8d49456ea6b4 : Fault := { id := "8d49456ea6b4", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-052-0025», "4/b", some 5⟩, words := "ORS 454.425", evidence := .inactive States.OR.Code.T454.«s454.425» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-100-0080/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_ad1c9d9b7308 : Fault := { id := "ad1c9d9b7308", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-100-0080», "1/a", some 1⟩, words := "ORS 455.190", evidence := .inactive States.OR.Code.T455.«s455.190» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-100-0080/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_0180fbefe1ba : Fault := { id := "0180fbefe1ba", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-100-0080», "2/a", some 5⟩, words := "ORS 455.190", evidence := .inactive States.OR.Code.T455.«s455.190» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t660/s660-012-0430/3/f: the provision cited is repealed or renumbered -/
noncomputable def f_7556588d3f26 : Fault := { id := "7556588d3f26", kind := .refToInactive, site := ⟨States.OR.Admin.T660.«s660-012-0430», "3/f", some 10⟩, words := "ORS 456.250", evidence := .inactive States.OR.Code.T456.«s456.250» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t443/s443.480/2/b/B: Cites ORS 456.250, which was renumbered to ORS 456.766 in 2025. -/
noncomputable def f_a59ea6a84df4 : Fault := { id := "a59ea6a84df4", kind := .refToInactive, site := ⟨States.OR.Code.T443.«s443.480», "2/b/B", some 11⟩, words := "ORS 456.250", evidence := .inactive States.OR.Code.T456.«s456.250» "", note := "Cites ORS 456.250, which was renumbered to ORS 456.766 in 2025." }
/-- /us/or/admin/t813/s813-395-0010/2: the provision cited is not in the official text -/
noncomputable def f_508dd50e8669 : Fault := { id := "508dd50e8669", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-395-0010», "2", some 1⟩, words := "ORS 456.250 (6)", evidence := .inactive States.OR.Code.T456.«s456.250» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t813/s813-115-0050: the provision cited is repealed or renumbered -/
noncomputable def f_1e55d872f6f9 : Fault := { id := "1e55d872f6f9", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-115-0050», "", none⟩, words := "ORS 456.260", evidence := .inactive States.OR.Code.T456.«s456.260» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-115-0050: the provision cited is repealed or renumbered -/
noncomputable def f_6ba9034f4024 : Fault := { id := "6ba9034f4024", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-115-0050», "", none⟩, words := "ORS 456.262", evidence := .inactive States.OR.Code.T456.«s456.262» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-115-0070/1: the provision cited is repealed or renumbered -/
noncomputable def f_f3aeb848b716 : Fault := { id := "f3aeb848b716", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-115-0070», "1", some 0⟩, words := "ORS 456.262", evidence := .inactive States.OR.Code.T456.«s456.262» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-115-0070/4: the provision cited is repealed or renumbered -/
noncomputable def f_78e0f603cef8 : Fault := { id := "78e0f603cef8", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-115-0070», "4", some 10⟩, words := "ORS 456.263", evidence := .inactive States.OR.Code.T456.«s456.263» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-009-0005/4: the provision cited is repealed or renumbered -/
noncomputable def f_859774ad978a : Fault := { id := "859774ad978a", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-009-0005», "4", some 8⟩, words := "ORS 456.615", evidence := .inactive States.OR.Code.T456.«s456.615» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-015-0006/4: the provision cited is not in the official text -/
noncomputable def f_ee0bd7469673 : Fault := { id := "ee0bd7469673", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-015-0006», "4", some 3⟩, words := "ORS 456.615(14)", evidence := .inactive States.OR.Code.T456.«s456.615» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-066-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_f0ccc83539c4 : Fault := { id := "f0ccc83539c4", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-066-0010», "2", some 1⟩, words := "ORS 456.746", evidence := .inactive States.OR.Code.T456.«s456.746» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t860/s860-030-0045/3: the provision cited is repealed or renumbered -/
noncomputable def f_52148a50f6dd : Fault := { id := "52148a50f6dd", kind := .refToInactive, site := ⟨States.OR.Admin.T860.«s860-030-0045», "3", some 2⟩, words := "ORS 456.746", evidence := .inactive States.OR.Code.T456.«s456.746» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-005-0030: the provision cited is repealed or renumbered -/
noncomputable def f_b201398abaa4 : Fault := { id := "b201398abaa4", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-005-0030», "", none⟩, words := "458.005 through 458.740", evidence := .inactive States.OR.Code.T458.«s458.005» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t813/s813-140-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_9cdab4993004 : Fault := { id := "9cdab4993004", kind := .refToInactive, site := ⟨States.OR.Admin.T813.«s813-140-0010», "1", some 0⟩, words := "ORS 458.710", evidence := .inactive States.OR.Code.T458.«s458.710» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-012-0140/4/a/M: the provision cited is repealed or renumbered -/
noncomputable def f_5a99e761dfa3 : Fault := { id := "5a99e761dfa3", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-012-0140», "4/a/M", some 107⟩, words := "ORS 459A.675 through 459A.685", evidence := .inactive States.OR.Code.T459A.«s459A.675» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t137/s137-100-0020/_1: the provision cited is repealed or renumbered -/
noncomputable def f_0c5d233b664e : Fault := { id := "0c5d233b664e", kind := .refToInactive, site := ⟨States.OR.Admin.T137.«s137-100-0020», "_1", some 24⟩, words := "46.276", evidence := .inactive States.OR.Code.T46.«s46.276» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-400-0525: the provision cited is repealed or renumbered -/
noncomputable def f_3cb13c3bca37 : Fault := { id := "3cb13c3bca37", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-400-0525», "", none⟩, words := "ORS 460.048", evidence := .inactive States.OR.Code.T460.«s460.048» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-400-0525/2: the provision cited is repealed or renumbered -/
noncomputable def f_1b6eb848bc26 : Fault := { id := "1b6eb848bc26", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-400-0525», "2", some 4⟩, words := "ORS 460.048", evidence := .inactive States.OR.Code.T460.«s460.048» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t918/s918-400-0535/1: the provision cited is repealed or renumbered -/
noncomputable def f_d1a3b951d88b : Fault := { id := "d1a3b951d88b", kind := .refToInactive, site := ⟨States.OR.Admin.T918.«s918-400-0535», "1", some 0⟩, words := "460.048", evidence := .inactive States.OR.Code.T460.«s460.048» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t230/s230-040-0010/4: the provision cited is repealed or renumbered -/
noncomputable def f_db27eda8ea24 : Fault := { id := "db27eda8ea24", kind := .refToInactive, site := ⟨States.OR.Admin.T230.«s230-040-0010», "4", some 3⟩, words := "ORS 463.310", evidence := .inactive States.OR.Code.T463.«s463.310» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0520/2: the provision cited is repealed or renumbered -/
noncomputable def f_527003c35e3e : Fault := { id := "527003c35e3e", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0520», "2", some 1⟩, words := "ORS 465.380", evidence := .inactive States.OR.Code.T465.«s465.380» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0010/1: the provision cited is repealed or renumbered -/
noncomputable def f_17ad8204639a : Fault := { id := "17ad8204639a", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0010», "1", some 0⟩, words := "465.500 through 465.548", evidence := .inactive States.OR.Code.T465.«s465.500» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0065/5/e: the provision cited is not in the official text -/
noncomputable def f_0f7faf057e2c : Fault := { id := "0f7faf057e2c", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0065», "5/e", some 26⟩, words := "ORS 465.503(3)", evidence := .inactive States.OR.Code.T465.«s465.503» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-012-0140/5/a/G: the provision cited is repealed or renumbered -/
noncomputable def f_313d4ec51d6a : Fault := { id := "313d4ec51d6a", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-012-0140», "5/a/G", some 130⟩, words := "ORS 465.505", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0040: the provision cited is repealed or renumbered -/
noncomputable def f_44013aea4a47 : Fault := { id := "44013aea4a47", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0040», "", none⟩, words := "ORS 465.505", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0040/3: the provision cited is repealed or renumbered -/
noncomputable def f_b19c9c2c3766 : Fault := { id := "b19c9c2c3766", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0040», "3", some 44⟩, words := "ORS 465.505", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0060/2: the provision cited is repealed or renumbered -/
noncomputable def f_ab478093c442 : Fault := { id := "ab478093c442", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0060», "2", some 8⟩, words := "ORS 465.505", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-142-0001/7: the provision cited is repealed or renumbered -/
noncomputable def f_1177fab5dab1 : Fault := { id := "1177fab5dab1", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-142-0001», "7", some 8⟩, words := "ORS 465.505", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0040: the provision cited is not in the official text -/
noncomputable def f_b95087c6f49b : Fault := { id := "b95087c6f49b", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0040», "", none⟩, words := "465.505(1)(c)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-142-0050/1/j: the provision cited is not in the official text -/
noncomputable def f_b23691100b1a : Fault := { id := "b23691100b1a", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-142-0050», "1/j", some 10⟩, words := "ORS 465.505(4)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0010: the provision cited is not in the official text -/
noncomputable def f_00569ca0f019 : Fault := { id := "00569ca0f019", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0010», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0015: the provision cited is not in the official text -/
noncomputable def f_21c546654e2a : Fault := { id := "21c546654e2a", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0015», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0020: the provision cited is not in the official text -/
noncomputable def f_f30fe736841c : Fault := { id := "f30fe736841c", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0020», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0040: the provision cited is not in the official text -/
noncomputable def f_6084c1d7323e : Fault := { id := "6084c1d7323e", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0040», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0050: the provision cited is not in the official text -/
noncomputable def f_392e3ff40658 : Fault := { id := "392e3ff40658", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0050», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0055: the provision cited is not in the official text -/
noncomputable def f_1f71d85312f8 : Fault := { id := "1f71d85312f8", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0055», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0060: the provision cited is not in the official text -/
noncomputable def f_9738620591a2 : Fault := { id := "9738620591a2", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0060», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0065: the provision cited is not in the official text -/
noncomputable def f_3ba5fd2547e5 : Fault := { id := "3ba5fd2547e5", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0065», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0070: the provision cited is not in the official text -/
noncomputable def f_18513b9a9329 : Fault := { id := "18513b9a9329", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0070», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0080: the provision cited is not in the official text -/
noncomputable def f_006c331be08d : Fault := { id := "006c331be08d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0080», "", none⟩, words := "465.505(5)", evidence := .inactive States.OR.Code.T465.«s465.505» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0020/1: the provision cited is repealed or renumbered -/
noncomputable def f_8cd2739330eb : Fault := { id := "8cd2739330eb", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0020», "1", some 0⟩, words := "ORS 465.510", evidence := .inactive States.OR.Code.T465.«s465.510» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0020/9: the provision cited is repealed or renumbered -/
noncomputable def f_40814ed1edc1 : Fault := { id := "40814ed1edc1", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0020», "9", some 8⟩, words := "ORS 465.510", evidence := .inactive States.OR.Code.T465.«s465.510» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-124-0065: the provision cited is not in the official text -/
noncomputable def f_40933d900bbc : Fault := { id := "40933d900bbc", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0065», "", none⟩, words := "465.510(3)", evidence := .inactive States.OR.Code.T465.«s465.510» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0060/1/d: the provision cited is not in the official text -/
noncomputable def f_976a206cf120 : Fault := { id := "976a206cf120", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0060», "1/d", some 7⟩, words := "ORS 465.510(a)", evidence := .inactive States.OR.Code.T465.«s465.510» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-124-0065/5/e: the provision cited is repealed or renumbered -/
noncomputable def f_70ac2a1b9451 : Fault := { id := "70ac2a1b9451", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-124-0065», "5/e", some 26⟩, words := "ORS 465.517 to 465.523", evidence := .inactive States.OR.Code.T465.«s465.517» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-130-0005/15: the provision cited is not in the official text -/
noncomputable def f_aeb81e0fb35d : Fault := { id := "aeb81e0fb35d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-130-0005», "15", some 20⟩, words := "ORS 466.540(14)", evidence := .inactive States.OR.Code.T466.«s466.540» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-130-0005/7: the provision cited is not in the official text -/
noncomputable def f_99a736bd8975 : Fault := { id := "99a736bd8975", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-130-0005», "7", some 12⟩, words := "ORS 466.540(9)", evidence := .inactive States.OR.Code.T466.«s466.540» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-317-0200/1: the provision cited is repealed or renumbered -/
noncomputable def f_789d97ca0eab : Fault := { id := "789d97ca0eab", kind := .refToInactive, site := ⟨States.OR.Admin.T150.«s150-317-0200», "1", some 0⟩, words := "ORS 466.705 to 466.835", evidence := .inactive States.OR.Code.T466.«s466.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0205: the provision cited is repealed or renumbered -/
noncomputable def f_fd48dc47a79b : Fault := { id := "fd48dc47a79b", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0205», "", none⟩, words := "ORS 466.705 through 466.835", evidence := .inactive States.OR.Code.T466.«s466.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-172-0010/45: the provision cited is repealed or renumbered -/
noncomputable def f_ff991c42c6bf : Fault := { id := "ff991c42c6bf", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-172-0010», "45", some 47⟩, words := "ORS 466.790", evidence := .inactive States.OR.Code.T466.«s466.790» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-102-0010/5: the provision cited is repealed or renumbered -/
noncomputable def f_1f49e934ed0e : Fault := { id := "1f49e934ed0e", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-102-0010», "5", some 15⟩, words := "466.880", evidence := .inactive States.OR.Code.T466.«s466.880» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-102-0010/5: the provision cited is repealed or renumbered -/
noncomputable def f_2afd4bf9c9d5 : Fault := { id := "2afd4bf9c9d5", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-102-0010», "5", some 15⟩, words := "466.890", evidence := .inactive States.OR.Code.T466.«s466.890» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-102-0010/5: the provision cited is repealed or renumbered -/
noncomputable def f_b87a6cc1254d : Fault := { id := "b87a6cc1254d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-102-0010», "5", some 15⟩, words := "466.895", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0010/2: the provision cited is repealed or renumbered -/
noncomputable def f_b2c5f5737151 : Fault := { id := "b2c5f5737151", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0010», "2", some 1⟩, words := "466.895", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-122-0030/4: the provision cited is repealed or renumbered -/
noncomputable def f_fce18fe7ea1d : Fault := { id := "fce18fe7ea1d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-122-0030», "4", some 9⟩, words := "466.895", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-170-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_e265c9ab10e6 : Fault := { id := "e265c9ab10e6", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-170-0005», "1", some 0⟩, words := "466.895 through 466.995", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-170-0005/2: the provision cited is repealed or renumbered -/
noncomputable def f_e535fb9c5fd9 : Fault := { id := "e535fb9c5fd9", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-170-0005», "2", some 1⟩, words := "466.895 through 466.995", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-172-0080/1: the provision cited is repealed or renumbered -/
noncomputable def f_caa3c61301f2 : Fault := { id := "caa3c61301f2", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-172-0080», "1", some 0⟩, words := "466.895 through 466.995", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-172-0130/3: the provision cited is repealed or renumbered -/
noncomputable def f_26fc19e11c14 : Fault := { id := "26fc19e11c14", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-172-0130», "3", some 6⟩, words := "ORS 466.895", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-180-0005/1: the provision cited is repealed or renumbered -/
noncomputable def f_665f61bfb6e1 : Fault := { id := "665f61bfb6e1", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-180-0005», "1", some 0⟩, words := "466.895 through 466.995", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-180-0005/2/a: the provision cited is repealed or renumbered -/
noncomputable def f_e30103b1b2a2 : Fault := { id := "e30103b1b2a2", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-180-0005», "2/a", some 2⟩, words := "466.895 through 466.995", evidence := .inactive States.OR.Code.T466.«s466.895» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-102-0010/5: the provision cited is repealed or renumbered -/
noncomputable def f_fefd832f83b9 : Fault := { id := "fefd832f83b9", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-102-0010», "5", some 15⟩, words := "466.900", evidence := .inactive States.OR.Code.T466.«s466.900» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t466/s466.625/3: Typo for ORS 466.990 (3), as written later in the same sentence. -/
noncomputable def f_c6ab02bab5fb : Fault := { id := "c6ab02bab5fb", kind := .refToInactive, site := ⟨States.OR.Code.T466.«s466.625», "3", some 2⟩, words := "466.900 (3)", evidence := .inactive States.OR.Code.T466.«s466.900» "", note := "Typo for ORS 466.990 (3), as written later in the same sentence." }
/-- /us/or/admin/t632/s632-037-0077/5: the provision cited is repealed or renumbered -/
noncomputable def f_382618bc1c81 : Fault := { id := "382618bc1c81", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-037-0077», "5", some 4⟩, words := "ORS 468.310 to 468.330", evidence := .inactive States.OR.Code.T468.«s468.310» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0010: the provision cited is repealed or renumbered -/
noncomputable def f_d879f1198310 : Fault := { id := "d879f1198310", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0010», "", none⟩, words := "ORS 468.451 to 468.491", evidence := .inactive States.OR.Code.T468.«s468.451» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0020/1/c: the provision cited is repealed or renumbered -/
noncomputable def f_ec9844e60737 : Fault := { id := "ec9844e60737", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0020», "1/c", some 3⟩, words := "ORS 468.451 to 468.491", evidence := .inactive States.OR.Code.T468.«s468.451» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0020/1/a: the provision cited is repealed or renumbered -/
noncomputable def f_9044ceab87c2 : Fault := { id := "9044ceab87c2", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0020», "1/a", some 1⟩, words := "ORS 468.461", evidence := .inactive States.OR.Code.T468.«s468.461» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0025/2/d/D: the provision cited is repealed or renumbered -/
noncomputable def f_7b6b0f873b11 : Fault := { id := "7b6b0f873b11", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0025», "2/d/D", some 16⟩, words := "ORS 468.461", evidence := .inactive States.OR.Code.T468.«s468.461» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0040/1: the provision cited is repealed or renumbered -/
noncomputable def f_b22f73cffb07 : Fault := { id := "b22f73cffb07", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0040», "1", some 0⟩, words := "ORS 468.466", evidence := .inactive States.OR.Code.T468.«s468.466» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-040-0105/3: the provision cited is repealed or renumbered -/
noncomputable def f_9d3a2e552ca5 : Fault := { id := "9d3a2e552ca5", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-040-0105», "3", some 2⟩, words := "ORS 468.691", evidence := .inactive States.OR.Code.T468.«s468.691» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-040-0105/7: the provision cited is repealed or renumbered -/
noncomputable def f_9dc0780b1d0c : Fault := { id := "9dc0780b1d0c", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-040-0105», "7", some 6⟩, words := "ORS 468.691", evidence := .inactive States.OR.Code.T468.«s468.691» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-016-0010/11/a: the provision cited is repealed or renumbered -/
noncomputable def f_c77e2f882424 : Fault := { id := "c77e2f882424", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-016-0010», "11/a", some 19⟩, words := "ORS 468.700", evidence := .inactive States.OR.Code.T468.«s468.700» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-040-0010/15: the provision cited is not in the official text -/
noncomputable def f_1004d92490ec : Fault := { id := "1004d92490ec", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-040-0010», "15", some 14⟩, words := "ORS 468.700(3)", evidence := .inactive States.OR.Code.T468.«s468.700» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-041-0007/15/a: the provision cited is repealed or renumbered -/
noncomputable def f_d686a22dabbe : Fault := { id := "d686a22dabbe", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-041-0007», "15/a", some 20⟩, words := "ORS 468.740", evidence := .inactive States.OR.Code.T468.«s468.740» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-037-0077/3: the provision cited is repealed or renumbered -/
noncomputable def f_0185ca9d53f6 : Fault := { id := "0185ca9d53f6", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-037-0077», "3", some 2⟩, words := "ORS 468.740", evidence := .inactive States.OR.Code.T468.«s468.740» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t632/s632-037-0077/4: the provision cited is repealed or renumbered -/
noncomputable def f_84e40edb3da8 : Fault := { id := "84e40edb3da8", kind := .refToInactive, site := ⟨States.OR.Admin.T632.«s632-037-0077», "4", some 3⟩, words := "ORS 468.740", evidence := .inactive States.OR.Code.T468.«s468.740» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t635/s635-420-0100/2/b: the provision cited is repealed or renumbered -/
noncomputable def f_e608d8a9b0ec : Fault := { id := "e608d8a9b0ec", kind := .refToInactive, site := ⟨States.OR.Admin.T635.«s635-420-0100», "2/b", some 3⟩, words := "ORS 468.745", evidence := .inactive States.OR.Code.T468.«s468.745» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-130-0010/1/c: the provision cited is repealed or renumbered -/
noncomputable def f_df126026a97d : Fault := { id := "df126026a97d", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-130-0010», "1/c", some 3⟩, words := "468.795", evidence := .inactive States.OR.Code.T468.«s468.795» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-093-0040/3/a: the provision cited is not in the official text -/
noncomputable def f_140cc2673f39 : Fault := { id := "140cc2673f39", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-093-0040», "3/a", some 5⟩, words := "ORS 468.850(5)", evidence := .inactive States.OR.Code.T468.«s468.850» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-090-0005: the provision cited is repealed or renumbered -/
noncomputable def f_6f7414123430 : Fault := { id := "6f7414123430", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-090-0005», "", none⟩, words := "468.862", evidence := .inactive States.OR.Code.T468.«s468.862» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-150-0600/1/b/H: the provision cited is repealed or renumbered -/
noncomputable def f_901abe808269 : Fault := { id := "901abe808269", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-150-0600», "1/b/H", some 10⟩, words := "468.910", evidence := .inactive States.OR.Code.T468.«s468.910» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-017-0055/6: the provision cited is not in the official text -/
noncomputable def f_d47faaca2574 : Fault := { id := "d47faaca2574", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-017-0055», "6", some 5⟩, words := "ORS 468.955(3)", evidence := .inactive States.OR.Code.T468.«s468.955» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-253-0000/3: the provision cited is repealed or renumbered -/
noncomputable def f_9aed5d5455fa : Fault := { id := "9aed5d5455fa", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-253-0000», "3", some 2⟩, words := "ORS 468A.270", evidence := .inactive States.OR.Code.T468A.«s468A.270» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t340/s340-262-0500/2: the provision cited is repealed or renumbered -/
noncomputable def f_e00073d99917 : Fault := { id := "e00073d99917", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-262-0500», "2", some 3⟩, words := "ORS 468A.480", evidence := .inactive States.OR.Code.T468A.«s468A.480» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t537/s537.665/2: Live reference to ORS 468B.185, renumbered ORS 468B.190 in 1995. -/
noncomputable def f_608c27acc02e : Fault := { id := "608c27acc02e", kind := .refToInactive, site := ⟨States.OR.Code.T537.«s537.665», "2", some 1⟩, words := "ORS 468B.185", evidence := .inactive States.OR.Code.T468B.«s468B.185» "", note := "Live reference to ORS 468B.185, renumbered ORS 468B.190 in 1995." }
/-- /us/or/admin/t340/s340-142-0005/3: the provision cited is not in the official text -/
noncomputable def f_5a8fa1c7aaff : Fault := { id := "5a8fa1c7aaff", kind := .refToInactive, site := ⟨States.OR.Admin.T340.«s340-142-0005», "3", some 2⟩, words := "468B.990(3)", evidence := .inactive States.OR.Code.T468B.«s468B.990» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-110-0010/15: the provision cited is repealed or renumbered -/
noncomputable def f_721d6f0bd2fb : Fault := { id := "721d6f0bd2fb", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-110-0010», "15", some 23⟩, words := "ORS 469.070", evidence := .inactive States.OR.Code.T469.«s469.070» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t330/s330-025-0015/1: the provision cited is not in the official text -/
noncomputable def f_c0bf99b4cd06 : Fault := { id := "c0bf99b4cd06", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-025-0015», "1", some 0⟩, words := "ORS 469.070(4)", evidence := .inactive States.OR.Code.T469.«s469.070» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-050-0010/4: the provision cited is not in the official text -/
noncomputable def f_10be993e6d9f : Fault := { id := "10be993e6d9f", kind := .refToInactive, site := ⟨States.OR.Admin.T330.«s330-050-0010», "4", some 9⟩, words := "subsection (4) of ORS 469.070", evidence := .inactive States.OR.Code.T469.«s469.070» "", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_d29cb57606ed, f_10e552643906, f_526c563e9c18, f_9c8a1069b831, f_277f691f9c1d, f_b4f125cb9d51, f_aafb88e88bfa, f_3b5bcbe096f3, f_000c11771e89, f_8d49456ea6b4].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_ad1c9d9b7308, f_0180fbefe1ba, f_7556588d3f26, f_a59ea6a84df4, f_508dd50e8669, f_1e55d872f6f9, f_6ba9034f4024, f_f3aeb848b716, f_78e0f603cef8, f_859774ad978a].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_ee0bd7469673, f_f0ccc83539c4, f_52148a50f6dd, f_b201398abaa4, f_9cdab4993004, f_5a99e761dfa3, f_0c5d233b664e, f_3cb13c3bca37, f_1b6eb848bc26, f_d1a3b951d88b].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_db27eda8ea24, f_527003c35e3e, f_17ad8204639a, f_0f7faf057e2c, f_313d4ec51d6a, f_44013aea4a47, f_b19c9c2c3766, f_ab478093c442, f_1177fab5dab1, f_b95087c6f49b].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_b23691100b1a, f_00569ca0f019, f_21c546654e2a, f_f30fe736841c, f_6084c1d7323e, f_392e3ff40658, f_1f71d85312f8, f_9738620591a2, f_3ba5fd2547e5, f_18513b9a9329].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_006c331be08d, f_8cd2739330eb, f_40814ed1edc1, f_40933d900bbc, f_976a206cf120, f_70ac2a1b9451, f_aeb81e0fb35d, f_99a736bd8975, f_789d97ca0eab, f_fd48dc47a79b].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_ff991c42c6bf, f_1f49e934ed0e, f_2afd4bf9c9d5, f_b87a6cc1254d, f_b2c5f5737151, f_fce18fe7ea1d, f_e265c9ab10e6, f_e535fb9c5fd9, f_caa3c61301f2, f_26fc19e11c14].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_665f61bfb6e1, f_e30103b1b2a2, f_fefd832f83b9, f_c6ab02bab5fb, f_382618bc1c81, f_d879f1198310, f_ec9844e60737, f_9044ceab87c2, f_7b6b0f873b11, f_b22f73cffb07].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_9d3a2e552ca5, f_9dc0780b1d0c, f_c77e2f882424, f_1004d92490ec, f_d686a22dabbe, f_0185ca9d53f6, f_84e40edb3da8, f_e608d8a9b0ec, f_df126026a97d, f_140cc2673f39].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_6f7414123430, f_901abe808269, f_d47faaca2574, f_9aed5d5455fa, f_e00073d99917, f_608c27acc02e, f_5a8fa1c7aaff, f_721d6f0bd2fb, f_c0bf99b4cd06, f_10be993e6d9f].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_d29cb57606ed, f_10e552643906, f_526c563e9c18, f_9c8a1069b831, f_277f691f9c1d, f_b4f125cb9d51, f_aafb88e88bfa, f_3b5bcbe096f3, f_000c11771e89, f_8d49456ea6b4, f_ad1c9d9b7308, f_0180fbefe1ba, f_7556588d3f26, f_a59ea6a84df4, f_508dd50e8669, f_1e55d872f6f9, f_6ba9034f4024, f_f3aeb848b716, f_78e0f603cef8, f_859774ad978a, f_ee0bd7469673, f_f0ccc83539c4, f_52148a50f6dd, f_b201398abaa4, f_9cdab4993004, f_5a99e761dfa3, f_0c5d233b664e, f_3cb13c3bca37, f_1b6eb848bc26, f_d1a3b951d88b, f_db27eda8ea24, f_527003c35e3e, f_17ad8204639a, f_0f7faf057e2c, f_313d4ec51d6a, f_44013aea4a47, f_b19c9c2c3766, f_ab478093c442, f_1177fab5dab1, f_b95087c6f49b, f_b23691100b1a, f_00569ca0f019, f_21c546654e2a, f_f30fe736841c, f_6084c1d7323e, f_392e3ff40658, f_1f71d85312f8, f_9738620591a2, f_3ba5fd2547e5, f_18513b9a9329, f_006c331be08d, f_8cd2739330eb, f_40814ed1edc1, f_40933d900bbc, f_976a206cf120, f_70ac2a1b9451, f_aeb81e0fb35d, f_99a736bd8975, f_789d97ca0eab, f_fd48dc47a79b, f_ff991c42c6bf, f_1f49e934ed0e, f_2afd4bf9c9d5, f_b87a6cc1254d, f_b2c5f5737151, f_fce18fe7ea1d, f_e265c9ab10e6, f_e535fb9c5fd9, f_caa3c61301f2, f_26fc19e11c14, f_665f61bfb6e1, f_e30103b1b2a2, f_fefd832f83b9, f_c6ab02bab5fb, f_382618bc1c81, f_d879f1198310, f_ec9844e60737, f_9044ceab87c2, f_7b6b0f873b11, f_b22f73cffb07, f_9d3a2e552ca5, f_9dc0780b1d0c, f_c77e2f882424, f_1004d92490ec, f_d686a22dabbe, f_0185ca9d53f6, f_84e40edb3da8, f_e608d8a9b0ec, f_df126026a97d, f_140cc2673f39, f_6f7414123430, f_901abe808269, f_d47faaca2574, f_9aed5d5455fa, f_e00073d99917, f_608c27acc02e, f_5a8fa1c7aaff, f_721d6f0bd2fb, f_c0bf99b4cd06, f_10be993e6d9f]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_d29cb57606ed, f_10e552643906, f_526c563e9c18, f_9c8a1069b831, f_277f691f9c1d, f_b4f125cb9d51, f_aafb88e88bfa, f_3b5bcbe096f3, f_000c11771e89, f_8d49456ea6b4, f_ad1c9d9b7308, f_0180fbefe1ba, f_7556588d3f26, f_a59ea6a84df4, f_508dd50e8669, f_1e55d872f6f9, f_6ba9034f4024, f_f3aeb848b716, f_78e0f603cef8, f_859774ad978a, f_ee0bd7469673, f_f0ccc83539c4, f_52148a50f6dd, f_b201398abaa4, f_9cdab4993004, f_5a99e761dfa3, f_0c5d233b664e, f_3cb13c3bca37, f_1b6eb848bc26, f_d1a3b951d88b, f_db27eda8ea24, f_527003c35e3e, f_17ad8204639a, f_0f7faf057e2c, f_313d4ec51d6a, f_44013aea4a47, f_b19c9c2c3766, f_ab478093c442, f_1177fab5dab1, f_b95087c6f49b, f_b23691100b1a, f_00569ca0f019, f_21c546654e2a, f_f30fe736841c, f_6084c1d7323e, f_392e3ff40658, f_1f71d85312f8, f_9738620591a2, f_3ba5fd2547e5, f_18513b9a9329, f_006c331be08d, f_8cd2739330eb, f_40814ed1edc1, f_40933d900bbc, f_976a206cf120, f_70ac2a1b9451, f_aeb81e0fb35d, f_99a736bd8975, f_789d97ca0eab, f_fd48dc47a79b, f_ff991c42c6bf, f_1f49e934ed0e, f_2afd4bf9c9d5, f_b87a6cc1254d, f_b2c5f5737151, f_fce18fe7ea1d, f_e265c9ab10e6, f_e535fb9c5fd9, f_caa3c61301f2, f_26fc19e11c14, f_665f61bfb6e1, f_e30103b1b2a2, f_fefd832f83b9, f_c6ab02bab5fb, f_382618bc1c81, f_d879f1198310, f_ec9844e60737, f_9044ceab87c2, f_7b6b0f873b11, f_b22f73cffb07, f_9d3a2e552ca5, f_9dc0780b1d0c, f_c77e2f882424, f_1004d92490ec, f_d686a22dabbe, f_0185ca9d53f6, f_84e40edb3da8, f_e608d8a9b0ec, f_df126026a97d, f_140cc2673f39, f_6f7414123430, f_901abe808269, f_d47faaca2574, f_9aed5d5455fa, f_e00073d99917, f_608c27acc02e, f_5a8fa1c7aaff, f_721d6f0bd2fb, f_c0bf99b4cd06, f_10be993e6d9f].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F13
