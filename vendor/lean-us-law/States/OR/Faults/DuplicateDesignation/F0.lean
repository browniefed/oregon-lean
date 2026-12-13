import UsLaw.Kernel.Fault
import States.OR.Code.T100.S0
import States.OR.Const.TI.S0

namespace States.OR.Faults.DuplicateDesignation.F0
open UsLaw

/-- /us/or/code/t100/s100.740/_3/2: The designation "_3/2" is duplicated for both "INQUIRE OF YOUR LENDER" and the separate operative rule beginning "Except as provided in ORS 100.665". -/
noncomputable def f_R7859b9474813 : Fault := { id := "R7859b9474813", kind := .duplicateDesignation, site := ⟨States.OR.Code.T100.«s100.740», "_3/2", some 8⟩, words := "Except as provided in ORS 100.665", evidence := .reading "Except as provided in ORS 100.665" "The designation \"_3/2\" is duplicated for both \"INQUIRE OF YOUR LENDER\" and the separate operative rule beginning \"Except as provided in ORS 100.665\".", note := "The designation \"_3/2\" is duplicated for both \"INQUIRE OF YOUR LENDER\" and the separate operative rule beginning \"Except as provided in ORS 100.665\"." }
/-- /us/or/const/tI/s42: Article I, section 42 contains two subsections designated (6). -/
noncomputable def f_c9b994971d7b : Fault := { id := "c9b994971d7b", kind := .duplicateDesignation, site := ⟨States.OR.Const.TI.«s42», "", none⟩, words := "6", evidence := .duplicate States.OR.Const.TI.«s42» "6", note := "Article I, section 42 contains two subsections designated (6)." }
/-- /us/or/const/tI/s42: Duplicate subsection (6) in Article I, section 42 creates two paragraphs (6)(b). -/
noncomputable def f_b6aab1ad0580 : Fault := { id := "b6aab1ad0580", kind := .duplicateDesignation, site := ⟨States.OR.Const.TI.«s42», "", none⟩, words := "6/b", evidence := .duplicate States.OR.Const.TI.«s42» "6/b", note := "Duplicate subsection (6) in Article I, section 42 creates two paragraphs (6)(b)." }
/-- /us/or/const/tI/s42: Duplicate subsection (6) in Article I, section 42 creates two paragraphs (6)(c). -/
noncomputable def f_977d4e94b181 : Fault := { id := "977d4e94b181", kind := .duplicateDesignation, site := ⟨States.OR.Const.TI.«s42», "", none⟩, words := "6/c", evidence := .duplicate States.OR.Const.TI.«s42» "6/c", note := "Duplicate subsection (6) in Article I, section 42 creates two paragraphs (6)(c)." }
/-- /us/or/const/tI/s42: Duplicate subsection (6) in Article I, section 42 creates two paragraphs (6)(d). -/
noncomputable def f_a958b965f4b7 : Fault := { id := "a958b965f4b7", kind := .duplicateDesignation, site := ⟨States.OR.Const.TI.«s42», "", none⟩, words := "6/d", evidence := .duplicate States.OR.Const.TI.«s42» "6/d", note := "Duplicate subsection (6) in Article I, section 42 creates two paragraphs (6)(d)." }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_R7859b9474813, f_c9b994971d7b, f_b6aab1ad0580, f_977d4e94b181, f_a958b965f4b7].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_R7859b9474813, f_c9b994971d7b, f_b6aab1ad0580, f_977d4e94b181, f_a958b965f4b7]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_c9b994971d7b, f_b6aab1ad0580, f_977d4e94b181, f_a958b965f4b7].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DuplicateDesignation.F0
