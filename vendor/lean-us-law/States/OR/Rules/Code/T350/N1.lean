import UsLaw.Kernel.Norm
import States.OR.Code.T350.S0

namespace States.OR.Rules.Code.T350.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T350.«s350.770»
noncomputable abbrev x1 : Sec := States.OR.Code.T350.«s350.775»
noncomputable abbrev x2 : Sec := States.OR.Code.T350.«s350.780»
noncomputable abbrev x3 : Sec := States.OR.Code.T350.«s350.785»
noncomputable abbrev x4 : Sec := States.OR.Code.T350.«s350.790»
noncomputable abbrev x5 : Sec := States.OR.Code.T350.«s350.795»
noncomputable abbrev x6 : Sec := States.OR.Code.T350.«s350.800»
noncomputable abbrev x7 : Sec := States.OR.Code.T350.«s350.805»
noncomputable abbrev x8 : Sec := States.OR.Code.T350.«s350.810»

noncomputable def c_s350_770 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "Western Regional Higher Education Compact", "ratified and approved by Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s350_775 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.establishment, "compacting states and territories", "create Western Interstate Commission for Higher Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "a", some 0⟩, [⟨.power, "commission", "contract with institutions for educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "b", some 1⟩, [⟨.power, "commission", "contract with institutions for student placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "_1", some 2⟩, [⟨.effect, "operating costs of commission", "apportioned equally among compacting states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "_2", some 3⟩, [⟨.effect, "compact", "operative upon five adoptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "_3", some 4⟩, [⟨.right, "compacting state or territory", "withdraw from compact upon two-year notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "_4", some 5⟩, [⟨.effect, "defaulting state", "rights suspended and compact terminable", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s350_780 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Governor", "execute compact on behalf of state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s350_785 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Governor", "appoint Oregon members of commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "members of the commission", "conform to Article IV compact terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "Governor", "remove commission member for cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s350_790 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "designated state entities", "take action to achieve compact ends", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s350_795 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Oregon commission members", "determine student quotas and recommend budget", [], [], "prior to June 1 even years", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "HECC and OHSU Board", "negotiate service contracts with interstate commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Higher Education Coordinating Commission", "make contract payments from appropriated money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Higher Education Coordinating Commission", "contract with nonmember institutions for services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s350_800 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "Oregon resident", "apply to commission for out-of-state service", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Higher Education Coordinating Commission", "select students to fill quotas", [], [], "", "", "ORS 350.795", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "commission and Oregon WICHE members", "jointly establish selection criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "Higher Education Coordinating Commission", "certify selected students to WICHE and institutions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s350_805 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "governing boards and OHSU board", "contract with WICHE for educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "governing boards and OHSU board", "determine accepted out-of-state student numbers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing boards and OHSU board", "make final decisions on individual applicant admission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.procedure, "public university", "deposit WICHE contract payments like resident fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board of public university", "consider estimated payments in biennial budget requests", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Health and Science University", "deposit WICHE contract payments for enrolled students", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s350_810 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "act of registering to vote", "no effect on Western Undergraduate Exchange eligibility", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s350_770, c_s350_775, c_s350_780, c_s350_785, c_s350_790, c_s350_795, c_s350_800, c_s350_805, c_s350_810]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s350_770, c_s350_775, c_s350_780, c_s350_785, c_s350_790, c_s350_795, c_s350_800, c_s350_805, c_s350_810].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T350.N1
