import UsLaw.Kernel.Norm
import States.OR.Code.T699.S0

namespace States.OR.Rules.Code.T699.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T699.«s699.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T699.«s699.008»
noncomputable abbrev x2 : Sec := States.OR.Code.T699.«s699.010»
noncomputable abbrev x3 : Sec := States.OR.Code.T699.«s699.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T699.«s699.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T699.«s699.040»
noncomputable abbrev x6 : Sec := States.OR.Code.T699.«s699.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T699.«s699.055»
noncomputable abbrev x8 : Sec := States.OR.Code.T699.«s699.060»

noncomputable def c_s699_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Facility fee", "fee charged to all guests for amenities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Hotel or inn", "property renting rooms as transient lodgings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Hotelkeeper or innkeeper", "business entity managing, renting or operating hotel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [], true⟩,
    ⟨⟨x0, "4/a", some 4⟩, [⟨.definition, "Transient lodging", "room rented for under 30 consecutive days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 5⟩, [⟨.definition, "Transient lodging", "room provided with normal hotel services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s699_008 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "hotelkeeper or innkeeper", "charge undisclosed facility fee", [], [], "at guest reservation or rental", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "travel arrangement company", "disclose facility fee at reservation or rental", [], [], "at reservation or rental", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.permission, "hotelkeeper or innkeeper", "assess transient lodging taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s699_010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "hotelkeeper or innkeeper", "not liable for loss of guest valuables", [], ["innkeeper refused deposited safe custody"], "", "", "", [], ""⟩,
        ⟨.effect, "hotelkeeper or innkeeper", "not obliged to receive valuables over $300", [], [], "", "$300", "", [], ""⟩,
        ⟨.effect, "hotelkeeper or innkeeper", "liability limited to $300", [], [], "", "$300", "", [], ""⟩,
        ⟨.permission, "hotelkeeper or innkeeper", "receive other property under special written agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "hotelkeeper or innkeeper", "liable for loss caused by theft, negligence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s699_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "guest or intending guest", "demand claim check or receipt for baggage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "hotel proprietor", "give claim check or receipt for baggage", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "hotel proprietor", "not liable for loss of baggage", [], ["actually delivered", "loss through negligence"], "", "", "", [], ""⟩,
        ⟨.permission, "hotel proprietor", "receive baggage under special written agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s699_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "hotelkeeper or innkeeper", "liability is that of depository for hire", [], ["agreed in writing to greater liability"], "", "", "", [], ""⟩,
        ⟨.effect, "hotelkeeper or innkeeper", "liability limited to specified amounts per item", [], ["agreed in writing to greater liability"], "", "$150, $50, or $10", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "hotelkeeper or innkeeper", "hold retained or forwarded baggage at guest's risk", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s699_040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "hotelkeeper or innkeeper", "liability limited to $50 in other cases", [], ["loss due to theft or gross negligence"], "", "$50", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s699_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "hotelkeeper or innkeeper", "sell property left over 60 days", [], [], "10 days after notice; 60 days", "", "", [], ""⟩,
        ⟨.procedure, "hotelkeeper or innkeeper", "apply sale proceeds first to storage, costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "hotelkeeper or innkeeper", "pay residue to guest on demand", [], [], "within six months", "", "", [], ""⟩,
        ⟨.duty, "hotelkeeper or innkeeper", "deposit unclaimed residue with county treasurer", [], [], "after six months", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "credit residue to general revenue fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.procedure, "notice of sale", "follow statutory form substantially", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s699_055 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "hotelkeeper", "have trespassing guest and chattels removed", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "hotelkeeper", "no liability for removal of trespasser", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "hotelkeeper", "retain possession of chattels pursuant to ORS 87.156", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s699_060 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "hotelkeeper and innkeeper", "post printed copy of statutes conspicuously", [], [], "", "at least 10 or 5 places", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s699_005, c_s699_008, c_s699_010, c_s699_020, c_s699_030, c_s699_040, c_s699_050, c_s699_055, c_s699_060]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s699_005, c_s699_008, c_s699_010, c_s699_020, c_s699_030, c_s699_040, c_s699_050, c_s699_055, c_s699_060].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T699.N0
