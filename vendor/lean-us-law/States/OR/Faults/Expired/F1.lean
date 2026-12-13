import UsLaw.Kernel.Fault
import States.OR.Code.T90.S0
import States.OR.Const.TIV.S0
import States.OR.Const.TXVIII.S0

namespace States.OR.Faults.Expired.F1
open UsLaw

/-- /us/or/code/t90/s90.578/1: Reads as a live duty to complete a billing conversion by December 31, 2012. -/
noncomputable def f_c322e8faeef3 : Fault := { id := "c322e8faeef3", kind := .expired, site := ⟨States.OR.Code.T90.«s90.578», "1", some 0⟩, words := "shall complete the conversion no later than December 31, 2012", evidence := .reading "shall complete the conversion no later than December 31, 2012" "Reads as a live duty to complete a billing conversion by December 31, 2012.", note := "Reads as a live duty to complete a billing conversion by December 31, 2012." }
/-- /us/or/code/t90/s90.578/1: The deadline to "complete the conversion no later than December 31, 2012" is long past as of 2026-12-07. -/
noncomputable def f_R1332abf7e0d3 : Fault := { id := "R1332abf7e0d3", kind := .expired, site := ⟨States.OR.Code.T90.«s90.578», "1", some 0⟩, words := "complete the conversion no later than December 31, 2012", evidence := .reading "complete the conversion no later than December 31, 2012" "The deadline to \"complete the conversion no later than December 31, 2012\" is long past as of 2026-12-07.", note := "The deadline to \"complete the conversion no later than December 31, 2012\" is long past as of 2026-12-07." }
/-- /us/or/const/tIV/s4/3: The transitional rule that affected legislators "shall continue in office until the second Monday in January 1961" is wholly spent. -/
noncomputable def f_Rc59ec7692d0e : Fault := { id := "Rc59ec7692d0e", kind := .expired, site := ⟨States.OR.Const.TIV.«s4», "3", some 2⟩, words := "shall continue in office until the", evidence := .reading "shall continue in office until the" "The transitional rule that affected legislators \"shall continue in office until the second Monday in January 1961\" is wholly spent.", note := "The transitional rule that affected legislators \"shall continue in office until the second Monday in January 1961\" is wholly spent." }
/-- /us/or/const/tXVIII/s1: The section directs that "an election shall be held on the second Monday of November, in the year 1857", a date long past. -/
noncomputable def f_Rc7bfa21582eb : Fault := { id := "Rc7bfa21582eb", kind := .expired, site := ⟨States.OR.Const.TXVIII.«s1», "", none⟩, words := "election shall be held on the", evidence := .reading "election shall be held on the" "The section directs that \"an election shall be held on the second Monday of November, in the year 1857\", a date long past.", note := "The section directs that \"an election shall be held on the second Monday of November, in the year 1857\", a date long past." }
/-- /us/or/const/tXVIII/s2: The section prescribes voting and canvass procedures for the 1857 ratification election, including "abstracts of the votes transmitted to the Secretary of the Territory". -/
noncomputable def f_R1c733f92c66a : Fault := { id := "R1c733f92c66a", kind := .expired, site := ⟨States.OR.Const.TXVIII.«s2», "", none⟩, words := "abstracts of the votes transmitted", evidence := .reading "abstracts of the votes transmitted" "The section prescribes voting and canvass procedures for the 1857 ratification election, including \"abstracts of the votes transmitted to the Secretary of the Territory\".", note := "The section prescribes voting and canvass procedures for the 1857 ratification election, including \"abstracts of the votes transmitted to the Secretary of the Territory\"." }
/-- /us/or/const/tXVIII/s3: The section sets the threshold for the completed 1857 ratification vote, stating the Constitution "shall take effect accordingly" or "shall be void". -/
noncomputable def f_Rd98539b082ac : Fault := { id := "Rd98539b082ac", kind := .expired, site := ⟨States.OR.Const.TXVIII.«s3», "", none⟩, words := "shall take effect accordingly; and if", evidence := .reading "shall take effect accordingly; and if" "The section sets the threshold for the completed 1857 ratification vote, stating the Constitution \"shall take effect accordingly\" or \"shall be void\".", note := "The section sets the threshold for the completed 1857 ratification vote, stating the Constitution \"shall take effect accordingly\" or \"shall be void\"." }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_c322e8faeef3, f_R1332abf7e0d3, f_Rc59ec7692d0e, f_Rc7bfa21582eb, f_R1c733f92c66a, f_Rd98539b082ac].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_c322e8faeef3, f_R1332abf7e0d3, f_Rc59ec7692d0e, f_Rc7bfa21582eb, f_R1c733f92c66a, f_Rd98539b082ac]

end States.OR.Faults.Expired.F1
