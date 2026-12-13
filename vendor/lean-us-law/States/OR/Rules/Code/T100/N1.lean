import UsLaw.Kernel.Norm
import States.OR.Code.T100.S0

namespace States.OR.Rules.Code.T100.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T100.«s100.745»
noncomputable abbrev x1 : Sec := States.OR.Code.T100.«s100.750»
noncomputable abbrev x2 : Sec := States.OR.Code.T100.«s100.770»
noncomputable abbrev x3 : Sec := States.OR.Code.T100.«s100.775»
noncomputable abbrev x4 : Sec := States.OR.Code.T100.«s100.780»
noncomputable abbrev x5 : Sec := States.OR.Code.T100.«s100.785»
noncomputable abbrev x6 : Sec := States.OR.Code.T100.«s100.900»
noncomputable abbrev x7 : Sec := States.OR.Code.T100.«s100.905»
noncomputable abbrev x8 : Sec := States.OR.Code.T100.«s100.910»
noncomputable abbrev x9 : Sec := States.OR.Code.T100.«s100.920»
noncomputable abbrev x10 : Sec := States.OR.Code.T100.«s100.990»

noncomputable def c_s100_745 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "purchaser or encumbrance holder", "deposit title-assuring instruments in escrow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.prohibition, "developer", "dispose or encumber vendor's interest", [], ["terms provide means for compliance"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s100_750 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.right, "Real Estate Commissioner", "inspect records of condominium unit sale", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "custodian of records", "make records available in Oregon", [], [], "at request of commissioner", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s100_770 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "developer or agent", "employ device, scheme or artifice to defraud", [], [], "", "", "in connection with unit sale", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "developer or agent", "make untrue or misleading material statement", [], [], "", "", "in connection with unit sale", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.prohibition, "developer or agent", "engage in fraudulent or deceptive practice", [], [], "", "", "in connection with unit sale", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.prohibition, "developer or agent", "publish literature containing untrue material statement", [], [], "", "", "in connection with unit sale", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.prohibition, "developer or agent", "publish advertising matter without clearly indicating name", [], [], "", "", "in connection with unit sale", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.prohibition, "developer or agent", "represent condominium is approved by commissioner", [], [], "", "", "in connection with unit sale", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s100_775 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "developer or agent", "publish or circularize false advertising", [], [], "", "", "in sale of condominium unit", [], ""⟩,
        ⟨.exemption, "publisher, printer or broadcaster", "no liability for publication", [], ["actual knowledge or interest in condominium"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s100_780 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "provision waiving legal rights against developer", "void and contrary to public policy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s100_785 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "developer", "convey condominium unit subject to blanket encumbrance", [], ["ORS 100.720"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "developer", "conform to commissioner's acceptable alternative method", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s100_900 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Real Estate Commissioner", "impose civil penalty for specified violations", [], [], "", "up to $1,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.procedure, "Real Estate Commissioner", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.appropriation, "State Treasury", "credit recovered penalties to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s100_905 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Real Estate Commissioner", "issue cease and desist order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "Real Estate Commissioner", "bring circuit court proceedings for injunction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s100_910 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.appropriation, "State Treasury", "place received moneys to General Fund", [], [], "", "", "Oregon Real Estate Department Account", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s100_920 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "mortgagee", "deemed to approve requested change", [], ["posts negative response within 60 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.procedure, "requesting party", "make request in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.procedure, "requesting party", "name mortgagor in request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.procedure, "requesting party", "identify mortgaged property by description or address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.procedure, "requesting party", "identify mortgage by loan or recording numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.procedure, "requesting party", "deliver request by certified or registered mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 7⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 8⟩, [⟨.exemption, "mortgagee consent under ORS 100.100/100.600", "exempt from section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 9⟩, [⟨.exemption, "governing documents prescribing different procedure", "exempt from section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s100_990 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.penalty, "violator of specified condominium laws", "Class C felony", [], ["ORS 153.022"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s100_745, c_s100_750, c_s100_770, c_s100_775, c_s100_780, c_s100_785, c_s100_900, c_s100_905, c_s100_910, c_s100_920, c_s100_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s100_745, c_s100_750, c_s100_770, c_s100_775, c_s100_780, c_s100_785, c_s100_900, c_s100_905, c_s100_910, c_s100_920, c_s100_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T100.N1
