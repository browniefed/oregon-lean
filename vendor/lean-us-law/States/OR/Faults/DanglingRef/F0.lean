import UsLaw.Kernel.Fault
import States.OR.Admin.T123.S1
import States.OR.Admin.T125.S0
import States.OR.Admin.T137.S0
import States.OR.Admin.T137.S1
import States.OR.Admin.T137.S2
import States.OR.Admin.T150.S0
import States.OR.Admin.T150.S1
import States.OR.Admin.T160.S0
import States.OR.Admin.T162.S0
import States.OR.Admin.T166.S0
import States.OR.Admin.T170.S0
import States.OR.Admin.T213.S0
import States.OR.Admin.T250.S0
import States.OR.Admin.T255.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T291.S1
import States.OR.Admin.T309.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T333.S1
import States.OR.Admin.T333.S2
import States.OR.Admin.T333.S7
import States.OR.Admin.T340.S0
import States.OR.Admin.T345.S0
import States.OR.Admin.T410.S0
import States.OR.Admin.T411.S0
import States.OR.Admin.T411.S1
import States.OR.Admin.T414.S0
import States.OR.Admin.T415.S0
import States.OR.Admin.T438.S0
import States.OR.Admin.T459.S0
import States.OR.Admin.T603.S3
import States.OR.Admin.T660.S1
import States.OR.Admin.T668.S0
import States.OR.Admin.T732.S0
import States.OR.Admin.T734.S1
import States.OR.Admin.T735.S1
import States.OR.Admin.T800.S0
import States.OR.Admin.T808.S0
import States.OR.Admin.T813.S0
import States.OR.Admin.T839.S2
import States.OR.Admin.T845.S0
import States.OR.Admin.T851.S0
import States.OR.Admin.T855.S0
import States.OR.Admin.T859.S0
import States.OR.Code.T101.Index
import States.OR.Code.T107.Index
import States.OR.Code.T109.S0
import States.OR.Code.T118.S0
import States.OR.Code.T12.S0
import States.OR.Code.T127.Index
import States.OR.Code.T130.S0
import States.OR.Code.T136.Index
import States.OR.Code.T137.Index
import States.OR.Code.T144.S0
import States.OR.Code.T147.S0
import States.OR.Code.T161.Index
import States.OR.Code.T161.S0
import States.OR.Code.T164.S0
import States.OR.Code.T166.Index
import States.OR.Code.T166.S0
import States.OR.Code.T167.Index
import States.OR.Code.T167.S0
import States.OR.Code.T171.Index
import States.OR.Code.T178.S0
import States.OR.Code.T179.Index
import States.OR.Code.T179.S0
import States.OR.Code.T180.Index
import States.OR.Code.T181A.S0
import States.OR.Code.T183.Index
import States.OR.Code.T183.S0
import States.OR.Code.T184.S0
import States.OR.Code.T192.Index
import States.OR.Code.T192.S0
import States.OR.Code.T194.Index
import States.OR.Code.T194.S0
import States.OR.Code.T195.S0
import States.OR.Code.T279C.S0
import States.OR.Code.T310.S0
import States.OR.Code.T459A.S0
import States.OR.Code.T58.S0
import States.OR.Code.T63.S0
import States.OR.Code.T646A.S0
import States.OR.Code.T659A.S0

namespace States.OR.Faults.DanglingRef.F0
open UsLaw

/-- /us/or/code/t130/s130.240/7: The citation "26 C.F.R. 2056(c)-2(b)(1)" omits the part number "20." and points to a nonexistent regulation; the estate tax regulation is 26 C.F.R. 20.2056(c)-2(b)(1). -/
noncomputable def f_D33ec8b9d28b1 : Fault := { id := "D33ec8b9d28b1", kind := .danglingRef, site := ⟨States.OR.Code.T130.«s130.240», "7", some 19⟩, words := "26 C.F.R. 2056(c)-2(b)(1)", evidence := .reading "26 C.F.R. 2056(c)-2(b)(1)" "The citation \"26 C.F.R. 2056(c)-2(b)(1)\" omits the part number \"20.\" and points to a nonexistent regulation; the estate tax regulation is 26 C.F.R. 20.2056(c)-2(b)(1).", note := "The citation \"26 C.F.R. 2056(c)-2(b)(1)\" omits the part number \"20.\" and points to a nonexistent regulation; the estate tax regulation is 26 C.F.R. 20.2056(c)-2(b)(1)." }
/-- /us/or/code/t144/s144.102/7/d/A: In 7/d/A, "paragraph (c) of this section" names a nonexistent subdivision; as 7/d shows with "paragraph (b) of this subsection", paragraphs belong to subsections. -/
noncomputable def f_Rd3ab98b4d133 : Fault := { id := "Rd3ab98b4d133", kind := .danglingRef, site := ⟨States.OR.Code.T144.«s144.102», "7/d/A", some 67⟩, words := "paragraph (c) of this section", evidence := .reading "paragraph (c) of this section" "In 7/d/A, \"paragraph (c) of this section\" names a nonexistent subdivision; as 7/d shows with \"paragraph (b) of this subsection\", paragraphs belong to subsections.", note := "In 7/d/A, \"paragraph (c) of this section\" names a nonexistent subdivision; as 7/d shows with \"paragraph (b) of this subsection\", paragraphs belong to subsections." }
/-- /us/or/code/t144/s144.102/7/d/A: Subparagraph (7)(d)(A) refers to "paragraph (c) of this section", but the section has numbered subsections rather than top-level paragraphs, as shown by "paragraph (b) of this subsection" in paragraph -/
noncomputable def f_D80d3cca27ae4 : Fault := { id := "D80d3cca27ae4", kind := .danglingRef, site := ⟨States.OR.Code.T144.«s144.102», "7/d/A", some 67⟩, words := "county of residence determined under paragraph (c) of this section", evidence := .reading "county of residence determined under paragraph (c) of this section" "Subparagraph (7)(d)(A) refers to \"paragraph (c) of this section\", but the section has numbered subsections rather than top-level paragraphs, as shown by \"paragraph (b) of this subsection\" in paragraph (7)(d).", note := "Subparagraph (7)(d)(A) refers to \"paragraph (c) of this section\", but the section has numbered subsections rather than top-level paragraphs, as shown by \"paragraph (b) of this subsection\" in paragraph (7)(d)." }
/-- /us/or/code/t144/s144.270/6/d/A: In 6/d/A, "paragraph (c) of this section" names a nonexistent subdivision; as 6/d shows with "paragraph (b) of this subsection", paragraphs belong to subsections. -/
noncomputable def f_Rbdb69a1a6d26 : Fault := { id := "Rbdb69a1a6d26", kind := .danglingRef, site := ⟨States.OR.Code.T144.«s144.270», "6/d/A", some 56⟩, words := "under paragraph (c) of this section", evidence := .reading "under paragraph (c) of this section" "In 6/d/A, \"paragraph (c) of this section\" names a nonexistent subdivision; as 6/d shows with \"paragraph (b) of this subsection\", paragraphs belong to subsections.", note := "In 6/d/A, \"paragraph (c) of this section\" names a nonexistent subdivision; as 6/d shows with \"paragraph (b) of this subsection\", paragraphs belong to subsections." }
/-- /us/or/code/t144/s144.270/6/d/A: Subparagraph (6)(d)(A) cites "paragraph (c) of this section", which does not exist; as shown by "paragraph (b) of this subsection" in (6)(d), paragraphs belong to subsections, not sections. -/
noncomputable def f_D7ba10f983e39 : Fault := { id := "D7ba10f983e39", kind := .danglingRef, site := ⟨States.OR.Code.T144.«s144.270», "6/d/A", some 56⟩, words := "county of residence determined under paragraph (c) of this section", evidence := .reading "county of residence determined under paragraph (c) of this section" "Subparagraph (6)(d)(A) cites \"paragraph (c) of this section\", which does not exist; as shown by \"paragraph (b) of this subsection\" in (6)(d), paragraphs belong to subsections, not sections.", note := "Subparagraph (6)(d)(A) cites \"paragraph (c) of this section\", which does not exist; as shown by \"paragraph (b) of this subsection\" in (6)(d), paragraphs belong to subsections, not sections." }
/-- /us/or/code/t279C/s279C.527/4/b: Paragraph (4)(b) is an undivided paragraph with no subparagraphs, so its reference to "subparagraph (B)(ii) of this paragraph" points to a nonexistent target. -/
noncomputable def f_D390d7c85a5b0 : Fault := { id := "D390d7c85a5b0", kind := .danglingRef, site := ⟨States.OR.Code.T279C.«s279C.527», "4/b", some 53⟩, words := "in accordance with subparagraph (B)(ii) of this paragraph", evidence := .reading "in accordance with subparagraph (B)(ii) of this paragraph" "Paragraph (4)(b) is an undivided paragraph with no subparagraphs, so its reference to \"subparagraph (B)(ii) of this paragraph\" points to a nonexistent target.", note := "Paragraph (4)(b) is an undivided paragraph with no subparagraphs, so its reference to \"subparagraph (B)(ii) of this paragraph\" points to a nonexistent target." }
/-- /us/or/code/t310/s310.222/6/c: ORS 310.222(6)(c) cites "the amount calculated under paragraph (b) of this section", but the section is divided into subsections rather than top-level paragraphs, so no paragraph (b) of the section ex -/
noncomputable def f_Dbfad000bc1b1 : Fault := { id := "Dbfad000bc1b1", kind := .danglingRef, site := ⟨States.OR.Code.T310.«s310.222», "6/c", some 16⟩, words := "amount calculated under paragraph (b) of this section", evidence := .reading "amount calculated under paragraph (b) of this section" "ORS 310.222(6)(c) cites \"the amount calculated under paragraph (b) of this section\", but the section is divided into subsections rather than top-level paragraphs, so no paragraph (b) of the section exists; paragraph (b) of subsection (6) is clearly meant.", note := "ORS 310.222(6)(c) cites \"the amount calculated under paragraph (b) of this section\", but the section is divided into subsections rather than top-level paragraphs, so no paragraph (b) of the section exists; paragraph (b) of subsection (6) is clearly meant." }
/-- /us/or/code/t459A/s459A.010/4/a: The words "calculated under subsection (3) of this subsection" cite a non-existent unit, as a subsection cannot contain a subsection; it plainly means subsection (3) of this section. -/
noncomputable def f_Dbf48281dd915 : Fault := { id := "Dbf48281dd915", kind := .danglingRef, site := ⟨States.OR.Code.T459A.«s459A.010», "4/a", some 70⟩, words := "calculated under subsection (3) of this subsection", evidence := .reading "calculated under subsection (3) of this subsection" "The words \"calculated under subsection (3) of this subsection\" cite a non-existent unit, as a subsection cannot contain a subsection; it plainly means subsection (3) of this section.", note := "The words \"calculated under subsection (3) of this subsection\" cite a non-existent unit, as a subsection cannot contain a subsection; it plainly means subsection (3) of this section." }
/-- /us/or/code/t58/s58.500/6/a/B: The citation "42 U.S.C. 1396d(1)(2)(B)" uses the numeral "1" instead of lowercase "l" for subsection (l), naming a nonexistent federal subsection. -/
noncomputable def f_D764246516850 : Fault := { id := "D764246516850", kind := .danglingRef, site := ⟨States.OR.Code.T58.«s58.500», "6/a/B", some 20⟩, words := "42 U.S.C. 1396d(1)(2)(B)", evidence := .reading "42 U.S.C. 1396d(1)(2)(B)" "The citation \"42 U.S.C. 1396d(1)(2)(B)\" uses the numeral \"1\" instead of lowercase \"l\" for subsection (l), naming a nonexistent federal subsection.", note := "The citation \"42 U.S.C. 1396d(1)(2)(B)\" uses the numeral \"1\" instead of lowercase \"l\" for subsection (l), naming a nonexistent federal subsection." }
/-- /us/or/code/t63/s63.004/3/c: Subsection (3)(c) refers to "paragraph (b) of this section" rather than "paragraph (b) of this subsection", naming a non-existent section-level paragraph. -/
noncomputable def f_R04b96f44568d : Fault := { id := "R04b96f44568d", kind := .danglingRef, site := ⟨States.OR.Code.T63.«s63.004», "3/c", some 25⟩, words := "in paragraph (b) of this section", evidence := .reading "in paragraph (b) of this section" "Subsection (3)(c) refers to \"paragraph (b) of this section\" rather than \"paragraph (b) of this subsection\", naming a non-existent section-level paragraph.", note := "Subsection (3)(c) refers to \"paragraph (b) of this section\" rather than \"paragraph (b) of this subsection\", naming a non-existent section-level paragraph." }
/-- /us/or/code/t63/s63.245/2/b: Subsection (2)(b) refers to "paragraph (c) of this section" rather than "paragraph (c) of this subsection", naming a non-existent section-level paragraph. -/
noncomputable def f_R9bc843bec32f : Fault := { id := "R9bc843bec32f", kind := .danglingRef, site := ⟨States.OR.Code.T63.«s63.245», "2/b", some 5⟩, words := "not governed by paragraph (c) of this section", evidence := .reading "not governed by paragraph (c) of this section" "Subsection (2)(b) refers to \"paragraph (c) of this section\" rather than \"paragraph (c) of this subsection\", naming a non-existent section-level paragraph.", note := "Subsection (2)(b) refers to \"paragraph (c) of this section\" rather than \"paragraph (c) of this subsection\", naming a non-existent section-level paragraph." }
/-- /us/or/code/t646A/s646A.683/4/b: The citation "41 C.F.R. 447.502" does not exist; the federal definition of "authorized generic drug" is in 42 C.F.R. 447.502. -/
noncomputable def f_Rd59409292533 : Fault := { id := "Rd59409292533", kind := .danglingRef, site := ⟨States.OR.Code.T646A.«s646A.683», "4/b", some 28⟩, words := "41 C.F.R. 447.502", evidence := .reading "41 C.F.R. 447.502" "The citation \"41 C.F.R. 447.502\" does not exist; the federal definition of \"authorized generic drug\" is in 42 C.F.R. 447.502.", note := "The citation \"41 C.F.R. 447.502\" does not exist; the federal definition of \"authorized generic drug\" is in 42 C.F.R. 447.502." }
/-- /us/or/code/t646A/s646A.683/4/b: Paragraph (4)(b) cites "41 C.F.R. 447.502" for the definition of "authorized generic drug," but Title 41 C.F.R. has no Part 447; the intended target is 42 C.F.R. 447.502. -/
noncomputable def f_D4b84207a8890 : Fault := { id := "D4b84207a8890", kind := .danglingRef, site := ⟨States.OR.Code.T646A.«s646A.683», "4/b", some 28⟩, words := "An authorized generic drug as defined by 41 C.F.R. 447.502;", evidence := .reading "An authorized generic drug as defined by 41 C.F.R. 447.502;" "Paragraph (4)(b) cites \"41 C.F.R. 447.502\" for the definition of \"authorized generic drug,\" but Title 41 C.F.R. has no Part 447; the intended target is 42 C.F.R. 447.502.", note := "Paragraph (4)(b) cites \"41 C.F.R. 447.502\" for the definition of \"authorized generic drug,\" but Title 41 C.F.R. has no Part 447; the intended target is 42 C.F.R. 447.502." }
/-- /us/or/code/t659A/s659A.370/1: Subsection (1) refers to "subsections (2) or (4) of this subsection", which do not exist; the intended target is clearly subsections (2) or (4) of this section. -/
noncomputable def f_D8899647ad40b : Fault := { id := "D8899647ad40b", kind := .danglingRef, site := ⟨States.OR.Code.T659A.«s659A.370», "1", some 0⟩, words := "Except as provided in subsections (2) or (4) of this subsection,", evidence := .reading "Except as provided in subsections (2) or (4) of this subsection," "Subsection (1) refers to \"subsections (2) or (4) of this subsection\", which do not exist; the intended target is clearly subsections (2) or (4) of this section.", note := "Subsection (1) refers to \"subsections (2) or (4) of this subsection\", which do not exist; the intended target is clearly subsections (2) or (4) of this section." }
/-- /us/or/admin/t411/s411-058-0000/9/d: the provision cited is not in the official text -/
noncomputable def f_97fc110870ec : Fault := { id := "97fc110870ec", kind := .danglingRef, site := ⟨States.OR.Admin.T411.«s411-058-0000», "9/d", some 12⟩, words := "ORS 101.320", evidence := .notAmong "320" "/us/or/code/t101/s101." States.OR.Code.T101.Idx.index 1 0, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-450-0105/4: the provision cited is not in the official text -/
noncomputable def f_1e3ee3a1aa53 : Fault := { id := "1e3ee3a1aa53", kind := .danglingRef, site := ⟨States.OR.Admin.T166.«s166-450-0105», "4", some 3⟩, words := "101.542", evidence := .notAmong "542" "/us/or/code/t101/s101." States.OR.Code.T101.Idx.index 1 0, note := "the provision cited is not in the official text" }
/-- /us/or/code/t109/s109.287/1/f: ORS 107.767 does not exist; typo for ORS 109.767 (UCCJEA information requirement). -/
noncomputable def f_66b6b21fd850 : Fault := { id := "66b6b21fd850", kind := .danglingRef, site := ⟨States.OR.Code.T109.«s109.287», "1/f", some 6⟩, words := "ORS 107.767", evidence := .notAmong "767" "/us/or/code/t107/s107." States.OR.Code.T107.Idx.index 0 1, note := "ORS 107.767 does not exist; typo for ORS 109.767 (UCCJEA information requirement)." }
/-- /us/or/admin/t150/s150-118-0030/1/b/C: the provision cited is not in the official text -/
noncomputable def f_36bab7931ddc : Fault := { id := "36bab7931ddc", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-118-0030», "1/b/C", some 8⟩, words := "ORS 118.010(4)(b)", evidence := .missing States.OR.Code.T118.«s118.010» "4/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-118-0060: the provision cited is not in the official text -/
noncomputable def f_82975d6ee7bf : Fault := { id := "82975d6ee7bf", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-118-0060», "", none⟩, words := "ORS 118.010(4)(b)", evidence := .missing States.OR.Code.T118.«s118.010» "4/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t166/s166-400-0025/9: the provision cited is not in the official text -/
noncomputable def f_a3d182b37055 : Fault := { id := "a3d182b37055", kind := .danglingRef, site := ⟨States.OR.Admin.T166.«s166-400-0025», "9", some 21⟩, words := "ORS 12.135(3)(b)", evidence := .missing States.OR.Code.T12.«s12.135» "3/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t411/s411-071-0005/24: the provision cited is not in the official text -/
noncomputable def f_0b0a4a869f7f : Fault := { id := "0b0a4a869f7f", kind := .danglingRef, site := ⟨States.OR.Admin.T411.«s411-071-0005», "24", some 23⟩, words := "ORS 127.305(10)", evidence := .notAmong "305" "/us/or/code/t127/s127." States.OR.Code.T127.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-005-0008/2/c: the provision cited is not in the official text -/
noncomputable def f_96f038cb93dd : Fault := { id := "96f038cb93dd", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-005-0008», "2/c", some 8⟩, words := "136.408", evidence := .notAmong "408" "/us/or/code/t136/s136." States.OR.Code.T136.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t291/s291-100-0005/1: the provision cited is not in the official text -/
noncomputable def f_3a010f9c8035 : Fault := { id := "3a010f9c8035", kind := .danglingRef, site := ⟨States.OR.Admin.T291.«s291-100-0005», "1", some 0⟩, words := "137.373", evidence := .notAmong "373" "/us/or/code/t137/s137." States.OR.Code.T137.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-030-0013: the provision cited is not in the official text -/
noncomputable def f_6dfe6396d1ea : Fault := { id := "6dfe6396d1ea", kind := .danglingRef, site := ⟨States.OR.Admin.T255.«s255-030-0013», "", none⟩, words := "144.120(7)", evidence := .missing States.OR.Code.T144.«s144.120» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-030-0025: the provision cited is not in the official text -/
noncomputable def f_9286f80e6427 : Fault := { id := "9286f80e6427", kind := .danglingRef, site := ⟨States.OR.Admin.T255.«s255-030-0025», "", none⟩, words := "144.120(7)", evidence := .missing States.OR.Code.T144.«s144.120» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-030-0026: the provision cited is not in the official text -/
noncomputable def f_05d43d2daf87 : Fault := { id := "05d43d2daf87", kind := .danglingRef, site := ⟨States.OR.Admin.T255.«s255-030-0026», "", none⟩, words := "144.120(7)", evidence := .missing States.OR.Code.T144.«s144.120» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-030-0027: the provision cited is not in the official text -/
noncomputable def f_af0329da96ec : Fault := { id := "af0329da96ec", kind := .danglingRef, site := ⟨States.OR.Admin.T255.«s255-030-0027», "", none⟩, words := "144.120(7)", evidence := .missing States.OR.Code.T144.«s144.120» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t255/s255-040-0035: the provision cited is not in the official text -/
noncomputable def f_7c44d721196a : Fault := { id := "7c44d721196a", kind := .danglingRef, site := ⟨States.OR.Admin.T255.«s255-040-0035», "", none⟩, words := "144.120(7)", evidence := .missing States.OR.Code.T144.«s144.120» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-076-0019/1/e: the provision cited is not in the official text -/
noncomputable def f_34f75c3e3dab : Fault := { id := "34f75c3e3dab", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-076-0019», "1/e", some 5⟩, words := "ORS 147.035 (1)(g)", evidence := .missing States.OR.Code.T147.«s147.035» "1/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-076-0037: the provision cited is not in the official text -/
noncomputable def f_7390d3da19f3 : Fault := { id := "7390d3da19f3", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-076-0037», "", none⟩, words := "147.035(12)", evidence := .missing States.OR.Code.T147.«s147.035» "12", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t859/s859-050-0015/4: the provision cited is not in the official text -/
noncomputable def f_d5468def371b : Fault := { id := "d5468def371b", kind := .danglingRef, site := ⟨States.OR.Admin.T859.«s859-050-0015», "4", some 3⟩, words := "ORS 161.341(3)(4)(5)", evidence := .missing States.OR.Code.T161.«s161.341» "3/4/5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t859/s859-400-0040/2: the provision cited is not in the official text -/
noncomputable def f_48fc85f3e97c : Fault := { id := "48fc85f3e97c", kind := .danglingRef, site := ⟨States.OR.Admin.T859.«s859-400-0040», "2", some 1⟩, words := "ORS 161.835", evidence := .notAmong "835" "/us/or/code/t161/s161." States.OR.Code.T161.Idx.index 1 0, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-017-0008/22: the provision cited is not in the official text -/
noncomputable def f_5e10644515ce : Fault := { id := "5e10644515ce", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-017-0008», "22", some 21⟩, words := "ORS 164.365(1)(e)", evidence := .missing States.OR.Code.T164.«s164.365» "1/e", note := "the provision cited is not in the official text" }
/-- /us/or/code/t166/s166.355/5: ORS 166.055 does not exist; typo for ORS 161.055 (affirmative defense). -/
noncomputable def f_126b903e727c : Fault := { id := "126b903e727c", kind := .danglingRef, site := ⟨States.OR.Code.T166.«s166.355», "5", some 26⟩, words := "ORS 166.055", evidence := .notAmong "055" "/us/or/code/t166/s166." States.OR.Code.T166.Idx.index 0 1, note := "ORS 166.055 does not exist; typo for ORS 161.055 (affirmative defense)." }
/-- /us/or/admin/t213/s213-017-0006/63: the provision cited is not in the official text -/
noncomputable def f_5b51a9fc750c : Fault := { id := "5b51a9fc750c", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-017-0006», "63", some 62⟩, words := "ORS 166.264", evidence := .notAmong "264" "/us/or/code/t166/s166." States.OR.Code.T166.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-010-0010/2: the provision cited is not in the official text -/
noncomputable def f_dad2d6eed9bc : Fault := { id := "dad2d6eed9bc", kind := .danglingRef, site := ⟨States.OR.Admin.T257.«s257-010-0010», "2", some 1⟩, words := "166.415", evidence := .notAmong "415" "/us/or/code/t166/s166." States.OR.Code.T166.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-025-0020: the provision cited is not in the official text -/
noncomputable def f_531fc6a02a3b : Fault := { id := "531fc6a02a3b", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-025-0020», "", none⟩, words := "167.117(10)(12)", evidence := .missing States.OR.Code.T167.«s167.117» "10/12", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-025-0045: the provision cited is not in the official text -/
noncomputable def f_08edaef9e320 : Fault := { id := "08edaef9e320", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-025-0045», "", none⟩, words := "167.117(10)(12)", evidence := .missing States.OR.Code.T167.«s167.117» "10/12", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t213/s213-005-0008/2/d: the provision cited is not in the official text -/
noncomputable def f_7d48d9c26c6c : Fault := { id := "7d48d9c26c6c", kind := .danglingRef, site := ⟨States.OR.Admin.T213.«s213-005-0008», "2/d", some 9⟩, words := "167.670", evidence := .notAmong "670" "/us/or/code/t167/s167." States.OR.Code.T167.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t734/s734-074-0005/3: the provision cited is not in the official text -/
noncomputable def f_a3c5a5838be4 : Fault := { id := "a3c5a5838be4", kind := .danglingRef, site := ⟨States.OR.Admin.T734.«s734-074-0005», "3", some 2⟩, words := "ORS 171.101(3)", evidence := .notAmong "101" "/us/or/code/t171/s171." States.OR.Code.T171.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t170/s170-080-0066: the provision cited is not in the official text -/
noncomputable def f_3df15ca3df09 : Fault := { id := "3df15ca3df09", kind := .danglingRef, site := ⟨States.OR.Admin.T170.«s170-080-0066», "", none⟩, words := "178.205(h)", evidence := .missing States.OR.Code.T178.«s178.205» "h", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-106-0005/14: the provision cited is not in the official text -/
noncomputable def f_b46e748c7631 : Fault := { id := "b46e748c7631", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-106-0005», "14", some 17⟩, words := "ORS 179.173", evidence := .notAmong "173" "/us/or/code/t179/s179." States.OR.Code.T179.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-112-0005/1: the provision cited is not in the official text -/
noncomputable def f_653d76ce2b37 : Fault := { id := "653d76ce2b37", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-112-0005», "1", some 0⟩, words := "ORS 179.360(1)(f)", evidence := .missing States.OR.Code.T179.«s179.360» "1/f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-081-0010/1: the provision cited is not in the official text -/
noncomputable def f_c7715ff2fbfe : Fault := { id := "c7715ff2fbfe", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-081-0010», "1", some 0⟩, words := "ORS 180.270", evidence := .notAmong "270" "/us/or/code/t180/s180." States.OR.Code.T180.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t851/s851-001-0122: the provision cited is not in the official text -/
noncomputable def f_19f670f206e8 : Fault := { id := "19f670f206e8", kind := .danglingRef, site := ⟨States.OR.Admin.T851.«s851-001-0122», "", none⟩, words := "181A.195(1)(c)", evidence := .missing States.OR.Code.T181A.«s181A.195» "1/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t851/s851-001-0122/1: the provision cited is not in the official text -/
noncomputable def f_633e89f922e3 : Fault := { id := "633e89f922e3", kind := .danglingRef, site := ⟨States.OR.Admin.T851.«s851-001-0122», "1", some 0⟩, words := "ORS 181A.195(1)(c)", evidence := .missing States.OR.Code.T181A.«s181A.195» "1/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t855/s855-080-0029/2/c: the provision cited is not in the official text -/
noncomputable def f_b184528f8c1c : Fault := { id := "b184528f8c1c", kind := .danglingRef, site := ⟨States.OR.Admin.T855.«s855-080-0029», "2/c", some 9⟩, words := "ORS 183.073", evidence := .notAmong "073" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t333/s333-024-0012/5: the provision cited is not in the official text -/
noncomputable def f_797ecb469131 : Fault := { id := "797ecb469131", kind := .danglingRef, site := ⟨States.OR.Admin.T333.«s333-024-0012», "5", some 14⟩, words := "ORS 183.160", evidence := .notAmong "160" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t813/s813-025-0015/2/a: the provision cited is not in the official text -/
noncomputable def f_16581fc7bc03 : Fault := { id := "16581fc7bc03", kind := .danglingRef, site := ⟨States.OR.Admin.T813.«s813-025-0015», "2/a", some 2⟩, words := "ORS 183.325(2)(b)(E)", evidence := .missing States.OR.Code.T183.«s183.325» "2/b/E", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t668/s668-001-0000: the provision cited is not in the official text -/
noncomputable def f_0b934a5859cb : Fault := { id := "0b934a5859cb", kind := .danglingRef, site := ⟨States.OR.Admin.T668.«s668-001-0000», "", none⟩, words := "183.335(1993)", evidence := .missing States.OR.Code.T183.«s183.335» "1993", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t162/s162-001-0000/2: the provision cited is not in the official text -/
noncomputable def f_9b2fc0c528e8 : Fault := { id := "9b2fc0c528e8", kind := .danglingRef, site := ⟨States.OR.Admin.T162.«s162-001-0000», "2", some 1⟩, words := "ORS 183.351(4)", evidence := .notAmong "351" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-305-0392/2: the provision cited is not in the official text -/
noncomputable def f_f34832b0f406 : Fault := { id := "f34832b0f406", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-305-0392», "2", some 1⟩, words := "ORS 183.355(1)(b)", evidence := .missing States.OR.Code.T183.«s183.355» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-308-1020/3: the provision cited is not in the official text -/
noncomputable def f_433ab2d8d1ff : Fault := { id := "433ab2d8d1ff", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-308-1020», "3", some 13⟩, words := "183.355(1)(b)", evidence := .missing States.OR.Code.T183.«s183.355» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t150/s150-314-0152/3: the provision cited is not in the official text -/
noncomputable def f_042f87ba5ca3 : Fault := { id := "042f87ba5ca3", kind := .danglingRef, site := ⟨States.OR.Admin.T150.«s150-314-0152», "3", some 7⟩, words := "183.355(1)(b)", evidence := .missing States.OR.Code.T183.«s183.355» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t340/s340-016-0260/2: the provision cited is not in the official text -/
noncomputable def f_6b38eac870f3 : Fault := { id := "6b38eac870f3", kind := .danglingRef, site := ⟨States.OR.Admin.T340.«s340-016-0260», "2", some 3⟩, words := "183.384", evidence := .notAmong "384" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0025/9: the provision cited is not in the official text -/
noncomputable def f_c6272e378a1c : Fault := { id := "c6272e378a1c", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0025», "9", some 18⟩, words := "ORS 183.415(10)", evidence := .missing States.OR.Code.T183.«s183.415» "10", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-015-0403/3: the provision cited is not in the official text -/
noncomputable def f_1478a47b1810 : Fault := { id := "1478a47b1810", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-015-0403», "3", some 2⟩, words := "ORS 183.415(3)(g)", evidence := .missing States.OR.Code.T183.«s183.415» "3/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0005: the provision cited is not in the official text -/
noncomputable def f_ab21646f8e1f : Fault := { id := "ab21646f8e1f", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0005», "", none⟩, words := "183.415(4)", evidence := .missing States.OR.Code.T183.«s183.415» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0007: the provision cited is not in the official text -/
noncomputable def f_9b66409fe136 : Fault := { id := "9b66409fe136", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0007», "", none⟩, words := "183.415(4)", evidence := .missing States.OR.Code.T183.«s183.415» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0535: the provision cited is not in the official text -/
noncomputable def f_7aceb90dfb77 : Fault := { id := "7aceb90dfb77", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0535», "", none⟩, words := "183.415(4)", evidence := .missing States.OR.Code.T183.«s183.415» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0540: the provision cited is not in the official text -/
noncomputable def f_c8b0731f772a : Fault := { id := "c8b0731f772a", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0540», "", none⟩, words := "183.415(4)", evidence := .missing States.OR.Code.T183.«s183.415» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t845/s845-004-0065: the provision cited is not in the official text -/
noncomputable def f_ea1920654694 : Fault := { id := "ea1920654694", kind := .danglingRef, site := ⟨States.OR.Admin.T845.«s845-004-0065», "", none⟩, words := "183.415 (4)", evidence := .missing States.OR.Code.T183.«s183.415» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0565: the provision cited is not in the official text -/
noncomputable def f_9901c58197f5 : Fault := { id := "9901c58197f5", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0565», "", none⟩, words := "183.415(5)", evidence := .missing States.OR.Code.T183.«s183.415» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0565/5: the provision cited is not in the official text -/
noncomputable def f_347745c38a64 : Fault := { id := "347745c38a64", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0565», "5", some 4⟩, words := "ORS 183.415(5)", evidence := .missing States.OR.Code.T183.«s183.415» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t410/s410-050-0830/5: the provision cited is not in the official text -/
noncomputable def f_fb6a1df1c357 : Fault := { id := "fb6a1df1c357", kind := .danglingRef, site := ⟨States.OR.Admin.T410.«s410-050-0830», "5", some 6⟩, words := "ORS 183.415(5)", evidence := .missing States.OR.Code.T183.«s183.415» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t603/s603-054-0055/7: the provision cited is not in the official text -/
noncomputable def f_943ba89e9222 : Fault := { id := "943ba89e9222", kind := .danglingRef, site := ⟨States.OR.Admin.T603.«s603-054-0055», "7", some 12⟩, words := "ORS 183.415(5)", evidence := .missing States.OR.Code.T183.«s183.415» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-152-0090/1: the provision cited is not in the official text -/
noncomputable def f_0fee988f8470 : Fault := { id := "0fee988f8470", kind := .danglingRef, site := ⟨States.OR.Admin.T735.«s735-152-0090», "1", some 0⟩, words := "ORS 183.415(5)", evidence := .missing States.OR.Code.T183.«s183.415» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t808/s808-009-0200: the provision cited is not in the official text -/
noncomputable def f_d81ac138b71a : Fault := { id := "d81ac138b71a", kind := .danglingRef, site := ⟨States.OR.Admin.T808.«s808-009-0200», "", none⟩, words := "ORS 183.415(5)", evidence := .missing States.OR.Code.T183.«s183.415» "5", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0075: the provision cited is not in the official text -/
noncomputable def f_55a26c8769f9 : Fault := { id := "55a26c8769f9", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0075», "", none⟩, words := "183.415(6)", evidence := .missing States.OR.Code.T183.«s183.415» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t438/s438-085-0810: the provision cited is not in the official text -/
noncomputable def f_dedd7a7a0171 : Fault := { id := "dedd7a7a0171", kind := .danglingRef, site := ⟨States.OR.Admin.T438.«s438-085-0810», "", none⟩, words := "183.415(6)", evidence := .missing States.OR.Code.T183.«s183.415» "6", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0001: the provision cited is not in the official text -/
noncomputable def f_3b6cf287c0f6 : Fault := { id := "3b6cf287c0f6", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0001», "", none⟩, words := "183.415(7)", evidence := .missing States.OR.Code.T183.«s183.415» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-045-0130/2: the provision cited is not in the official text -/
noncomputable def f_59d9e1355cec : Fault := { id := "59d9e1355cec", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-045-0130», "2", some 1⟩, words := "183.415(7)", evidence := .missing States.OR.Code.T183.«s183.415» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t839/s839-050-0250/1: the provision cited is not in the official text -/
noncomputable def f_1b7765f5810b : Fault := { id := "1b7765f5810b", kind := .danglingRef, site := ⟨States.OR.Admin.T839.«s839-050-0250», "1", some 0⟩, words := "183.415(7)", evidence := .missing States.OR.Code.T183.«s183.415» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0035: the provision cited is not in the official text -/
noncomputable def f_bab6f1d15e3e : Fault := { id := "bab6f1d15e3e", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0035», "", none⟩, words := "183.415(9)", evidence := .missing States.OR.Code.T183.«s183.415» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0040: the provision cited is not in the official text -/
noncomputable def f_6dad250c082c : Fault := { id := "6dad250c082c", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0040», "", none⟩, words := "183.415(9)", evidence := .missing States.OR.Code.T183.«s183.415» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t137/s137-003-0055: the provision cited is not in the official text -/
noncomputable def f_31203ddfa6a2 : Fault := { id := "31203ddfa6a2", kind := .danglingRef, site := ⟨States.OR.Admin.T137.«s137-003-0055», "", none⟩, words := "183.415(9)", evidence := .missing States.OR.Code.T183.«s183.415» "9", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-200-2200: the provision cited is not in the official text -/
noncomputable def f_5f7be65c0a53 : Fault := { id := "5f7be65c0a53", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-200-2200», "", none⟩, words := "183.450(7)", evidence := .missing States.OR.Code.T183.«s183.450» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-001-0060/1: the provision cited is not in the official text -/
noncomputable def f_dbc1a967a262 : Fault := { id := "dbc1a967a262", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-001-0060», "1", some 0⟩, words := "ORS 183.450(7)", evidence := .missing States.OR.Code.T183.«s183.450» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-200-2200: the provision cited is not in the official text -/
noncomputable def f_7cb352019afa : Fault := { id := "7cb352019afa", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-200-2200», "", none⟩, words := "183.450(7)(b)", evidence := .missing States.OR.Code.T183.«s183.450» "7/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-200-2200: the provision cited is not in the official text -/
noncomputable def f_526b8ed405e6 : Fault := { id := "526b8ed405e6", kind := .danglingRef, site := ⟨States.OR.Admin.T123.«s123-200-2200», "", none⟩, words := "183.450(8)", evidence := .missing States.OR.Code.T183.«s183.450» "8", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t250/s250-001-0035/4: the provision cited is not in the official text -/
noncomputable def f_44cfb583cb17 : Fault := { id := "44cfb583cb17", kind := .danglingRef, site := ⟨States.OR.Admin.T250.«s250-001-0035», "4", some 3⟩, words := "ORS 183.450(8)", evidence := .missing States.OR.Code.T183.«s183.450» "8", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t345/s345-001-0060: the provision cited is not in the official text -/
noncomputable def f_0dc3148c27dd : Fault := { id := "0dc3148c27dd", kind := .danglingRef, site := ⟨States.OR.Admin.T345.«s345-001-0060», "", none⟩, words := "183.450(8)", evidence := .missing States.OR.Code.T183.«s183.450» "8", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t800/s800-001-0010/2: the provision cited is not in the official text -/
noncomputable def f_1f24680add27 : Fault := { id := "1f24680add27", kind := .danglingRef, site := ⟨States.OR.Admin.T800.«s800-001-0010», "2", some 1⟩, words := "ORS 183.450(8)", evidence := .missing States.OR.Code.T183.«s183.450» "8", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-045-1240/7: the provision cited is not in the official text -/
noncomputable def f_43c6aa328816 : Fault := { id := "43c6aa328816", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-045-1240», "7", some 14⟩, words := "ORS 183.746", evidence := .notAmong "746" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-073-0190/6: the provision cited is not in the official text -/
noncomputable def f_2246627cba31 : Fault := { id := "2246627cba31", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-073-0190», "6", some 13⟩, words := "ORS 183.746", evidence := .notAmong "746" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t333/s333-027-0190/5: the provision cited is not in the official text -/
noncomputable def f_8906c81b9cc6 : Fault := { id := "8906c81b9cc6", kind := .danglingRef, site := ⟨States.OR.Admin.T333.«s333-027-0190», "5", some 8⟩, words := "ORS 183.746", evidence := .notAmong "746" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t333/s333-536-0125/6: the provision cited is not in the official text -/
noncomputable def f_c96310e76b8c : Fault := { id := "c96310e76b8c", kind := .danglingRef, site := ⟨States.OR.Admin.T333.«s333-536-0125», "6", some 9⟩, words := "ORS 183.746", evidence := .notAmong "746" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t411/s411-039-0240/7: the provision cited is not in the official text -/
noncomputable def f_9faa031836a6 : Fault := { id := "9faa031836a6", kind := .danglingRef, site := ⟨States.OR.Admin.T411.«s411-039-0240», "7", some 14⟩, words := "ORS 183.746", evidence := .notAmong "746" "/us/or/code/t183/s183." States.OR.Code.T183.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-246-0120/3: the provision cited is not in the official text -/
noncomputable def f_ef1e0223e901 : Fault := { id := "ef1e0223e901", kind := .danglingRef, site := ⟨States.OR.Admin.T125.«s125-246-0120», "3", some 2⟩, words := "ORS 184.421(1)", evidence := .missing States.OR.Code.T184.«s184.421» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t414/s414-070-0000/1: the provision cited is not in the official text -/
noncomputable def f_76294a04ba5e : Fault := { id := "76294a04ba5e", kind := .danglingRef, site := ⟨States.OR.Admin.T414.«s414-070-0000», "1", some 0⟩, words := "ORS 184.421(1)", evidence := .missing States.OR.Code.T184.«s184.421» "1", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t732/s732-040-0055: the provision cited is not in the official text -/
noncomputable def f_ddab5b01d9b5 : Fault := { id := "ddab5b01d9b5", kind := .danglingRef, site := ⟨States.OR.Admin.T732.«s732-040-0055», "", none⟩, words := "184.758(3)(e)", evidence := .missing States.OR.Code.T184.«s184.758» "3/e", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-018-0115/1/e: the provision cited is not in the official text -/
noncomputable def f_cd0feecffc78 : Fault := { id := "cd0feecffc78", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-018-0115», "1/e", some 5⟩, words := "192.507", evidence := .notAmong "507" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-019-0115/1/e: the provision cited is not in the official text -/
noncomputable def f_5a978869b5aa : Fault := { id := "5a978869b5aa", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-019-0115», "1/e", some 5⟩, words := "192.507", evidence := .notAmong "507" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t309/s309-022-0115/1/f: the provision cited is not in the official text -/
noncomputable def f_b90bfec5f556 : Fault := { id := "b90bfec5f556", kind := .danglingRef, site := ⟨States.OR.Admin.T309.«s309-022-0115», "1/f", some 6⟩, words := "192.507", evidence := .notAmong "507" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t415/s415-050-0120/1/e: the provision cited is not in the official text -/
noncomputable def f_44b2235272cb : Fault := { id := "44b2235272cb", kind := .danglingRef, site := ⟨States.OR.Admin.T415.«s415-050-0120», "1/e", some 5⟩, words := "192.507", evidence := .notAmong "507" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t415/s415-054-0481/1/e: the provision cited is not in the official text -/
noncomputable def f_047c58be885f : Fault := { id := "047c58be885f", kind := .danglingRef, site := ⟨States.OR.Admin.T415.«s415-054-0481», "1/e", some 5⟩, words := "192.507", evidence := .notAmong "507" "/us/or/code/t192/s192." States.OR.Code.T192.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t459/s459-001-0015/13: the provision cited is not in the official text -/
noncomputable def f_15d30b1b5677 : Fault := { id := "15d30b1b5677", kind := .danglingRef, site := ⟨States.OR.Admin.T459.«s459-001-0015», "13", some 12⟩, words := "ORS 192.660(1)(d)", evidence := .missing States.OR.Code.T192.«s192.660» "1/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-100-0610/42: the provision cited is not in the official text -/
noncomputable def f_08c2c80a95d8 : Fault := { id := "08c2c80a95d8", kind := .danglingRef, site := ⟨States.OR.Admin.T160.«s160-100-0610», "42", some 41⟩, words := "ORS 194.344", evidence := .notAmong "344" "/us/or/code/t194/s194." States.OR.Code.T194.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-100-0400/2: the provision cited is not in the official text -/
noncomputable def f_9a6ed884bd4a : Fault := { id := "9a6ed884bd4a", kind := .danglingRef, site := ⟨States.OR.Admin.T160.«s160-100-0400», "2", some 1⟩, words := "ORS 194.400(2)(a)(b)", evidence := .missing States.OR.Code.T194.«s194.400» "2/a/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t660/s660-027-0010/10: the provision cited is not in the official text -/
noncomputable def f_50bdae4ce434 : Fault := { id := "50bdae4ce434", kind := .danglingRef, site := ⟨States.OR.Admin.T660.«s660-027-0010», "10", some 9⟩, words := "ORS 195.060(2)", evidence := .missing States.OR.Code.T195.«s195.060» "2", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_D33ec8b9d28b1, f_Rd3ab98b4d133, f_D80d3cca27ae4, f_Rbdb69a1a6d26, f_D7ba10f983e39, f_D390d7c85a5b0, f_Dbfad000bc1b1, f_Dbf48281dd915, f_D764246516850, f_R04b96f44568d].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_R9bc843bec32f, f_Rd59409292533, f_D4b84207a8890, f_D8899647ad40b, f_97fc110870ec, f_1e3ee3a1aa53, f_66b6b21fd850, f_36bab7931ddc, f_82975d6ee7bf, f_a3d182b37055].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_0b0a4a869f7f, f_96f038cb93dd, f_3a010f9c8035, f_6dfe6396d1ea, f_9286f80e6427, f_05d43d2daf87, f_af0329da96ec, f_7c44d721196a, f_34f75c3e3dab, f_7390d3da19f3].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_d5468def371b, f_48fc85f3e97c, f_5e10644515ce, f_126b903e727c, f_5b51a9fc750c, f_dad2d6eed9bc, f_531fc6a02a3b, f_08edaef9e320, f_7d48d9c26c6c, f_a3c5a5838be4].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_3df15ca3df09, f_b46e748c7631, f_653d76ce2b37, f_c7715ff2fbfe, f_19f670f206e8, f_633e89f922e3, f_b184528f8c1c, f_797ecb469131, f_16581fc7bc03, f_0b934a5859cb].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_9b2fc0c528e8, f_f34832b0f406, f_433ab2d8d1ff, f_042f87ba5ca3, f_6b38eac870f3, f_c6272e378a1c, f_1478a47b1810, f_ab21646f8e1f, f_9b66409fe136, f_7aceb90dfb77].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_c8b0731f772a, f_ea1920654694, f_9901c58197f5, f_347745c38a64, f_fb6a1df1c357, f_943ba89e9222, f_0fee988f8470, f_d81ac138b71a, f_55a26c8769f9, f_dedd7a7a0171].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_3b6cf287c0f6, f_59d9e1355cec, f_1b7765f5810b, f_bab6f1d15e3e, f_6dad250c082c, f_31203ddfa6a2, f_5f7be65c0a53, f_dbc1a967a262, f_7cb352019afa, f_526b8ed405e6].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_44cfb583cb17, f_0dc3148c27dd, f_1f24680add27, f_43c6aa328816, f_2246627cba31, f_8906c81b9cc6, f_c96310e76b8c, f_9faa031836a6, f_ef1e0223e901, f_76294a04ba5e].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_ddab5b01d9b5, f_cd0feecffc78, f_5a978869b5aa, f_b90bfec5f556, f_44b2235272cb, f_047c58be885f, f_15d30b1b5677, f_08c2c80a95d8, f_9a6ed884bd4a, f_50bdae4ce434].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_D33ec8b9d28b1, f_Rd3ab98b4d133, f_D80d3cca27ae4, f_Rbdb69a1a6d26, f_D7ba10f983e39, f_D390d7c85a5b0, f_Dbfad000bc1b1, f_Dbf48281dd915, f_D764246516850, f_R04b96f44568d, f_R9bc843bec32f, f_Rd59409292533, f_D4b84207a8890, f_D8899647ad40b, f_97fc110870ec, f_1e3ee3a1aa53, f_66b6b21fd850, f_36bab7931ddc, f_82975d6ee7bf, f_a3d182b37055, f_0b0a4a869f7f, f_96f038cb93dd, f_3a010f9c8035, f_6dfe6396d1ea, f_9286f80e6427, f_05d43d2daf87, f_af0329da96ec, f_7c44d721196a, f_34f75c3e3dab, f_7390d3da19f3, f_d5468def371b, f_48fc85f3e97c, f_5e10644515ce, f_126b903e727c, f_5b51a9fc750c, f_dad2d6eed9bc, f_531fc6a02a3b, f_08edaef9e320, f_7d48d9c26c6c, f_a3c5a5838be4, f_3df15ca3df09, f_b46e748c7631, f_653d76ce2b37, f_c7715ff2fbfe, f_19f670f206e8, f_633e89f922e3, f_b184528f8c1c, f_797ecb469131, f_16581fc7bc03, f_0b934a5859cb, f_9b2fc0c528e8, f_f34832b0f406, f_433ab2d8d1ff, f_042f87ba5ca3, f_6b38eac870f3, f_c6272e378a1c, f_1478a47b1810, f_ab21646f8e1f, f_9b66409fe136, f_7aceb90dfb77, f_c8b0731f772a, f_ea1920654694, f_9901c58197f5, f_347745c38a64, f_fb6a1df1c357, f_943ba89e9222, f_0fee988f8470, f_d81ac138b71a, f_55a26c8769f9, f_dedd7a7a0171, f_3b6cf287c0f6, f_59d9e1355cec, f_1b7765f5810b, f_bab6f1d15e3e, f_6dad250c082c, f_31203ddfa6a2, f_5f7be65c0a53, f_dbc1a967a262, f_7cb352019afa, f_526b8ed405e6, f_44cfb583cb17, f_0dc3148c27dd, f_1f24680add27, f_43c6aa328816, f_2246627cba31, f_8906c81b9cc6, f_c96310e76b8c, f_9faa031836a6, f_ef1e0223e901, f_76294a04ba5e, f_ddab5b01d9b5, f_cd0feecffc78, f_5a978869b5aa, f_b90bfec5f556, f_44b2235272cb, f_047c58be885f, f_15d30b1b5677, f_08c2c80a95d8, f_9a6ed884bd4a, f_50bdae4ce434]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_97fc110870ec, f_1e3ee3a1aa53, f_66b6b21fd850, f_36bab7931ddc, f_82975d6ee7bf, f_a3d182b37055, f_0b0a4a869f7f, f_96f038cb93dd, f_3a010f9c8035, f_6dfe6396d1ea, f_9286f80e6427, f_05d43d2daf87, f_af0329da96ec, f_7c44d721196a, f_34f75c3e3dab, f_7390d3da19f3, f_d5468def371b, f_48fc85f3e97c, f_5e10644515ce, f_126b903e727c, f_5b51a9fc750c, f_dad2d6eed9bc, f_531fc6a02a3b, f_08edaef9e320, f_7d48d9c26c6c, f_a3c5a5838be4, f_3df15ca3df09, f_b46e748c7631, f_653d76ce2b37, f_c7715ff2fbfe, f_19f670f206e8, f_633e89f922e3, f_b184528f8c1c, f_797ecb469131, f_16581fc7bc03, f_0b934a5859cb, f_9b2fc0c528e8, f_f34832b0f406, f_433ab2d8d1ff, f_042f87ba5ca3, f_6b38eac870f3, f_c6272e378a1c, f_1478a47b1810, f_ab21646f8e1f, f_9b66409fe136, f_7aceb90dfb77, f_c8b0731f772a, f_ea1920654694, f_9901c58197f5, f_347745c38a64, f_fb6a1df1c357, f_943ba89e9222, f_0fee988f8470, f_d81ac138b71a, f_55a26c8769f9, f_dedd7a7a0171, f_3b6cf287c0f6, f_59d9e1355cec, f_1b7765f5810b, f_bab6f1d15e3e, f_6dad250c082c, f_31203ddfa6a2, f_5f7be65c0a53, f_dbc1a967a262, f_7cb352019afa, f_526b8ed405e6, f_44cfb583cb17, f_0dc3148c27dd, f_1f24680add27, f_43c6aa328816, f_2246627cba31, f_8906c81b9cc6, f_c96310e76b8c, f_9faa031836a6, f_ef1e0223e901, f_76294a04ba5e, f_ddab5b01d9b5, f_cd0feecffc78, f_5a978869b5aa, f_b90bfec5f556, f_44b2235272cb, f_047c58be885f, f_15d30b1b5677, f_08c2c80a95d8, f_9a6ed884bd4a, f_50bdae4ce434].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DanglingRef.F0
