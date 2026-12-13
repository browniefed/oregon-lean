import UsLaw.Kernel.Norm
import States.OR.Code.T330.S0

namespace States.OR.Rules.Code.T330.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T330.«s330.003»
noncomputable abbrev x1 : Sec := States.OR.Code.T330.«s330.005»
noncomputable abbrev x2 : Sec := States.OR.Code.T330.«s330.080»
noncomputable abbrev x3 : Sec := States.OR.Code.T330.«s330.090»
noncomputable abbrev x4 : Sec := States.OR.Code.T330.«s330.092»
noncomputable abbrev x5 : Sec := States.OR.Code.T330.«s330.095»
noncomputable abbrev x6 : Sec := States.OR.Code.T330.«s330.101»
noncomputable abbrev x7 : Sec := States.OR.Code.T330.«s330.103»
noncomputable abbrev x8 : Sec := States.OR.Code.T330.«s330.106»
noncomputable abbrev x9 : Sec := States.OR.Code.T330.«s330.107»
noncomputable abbrev x10 : Sec := States.OR.Code.T330.«s330.113»
noncomputable abbrev x11 : Sec := States.OR.Code.T330.«s330.123»
noncomputable abbrev x12 : Sec := States.OR.Code.T330.«s330.133»
noncomputable abbrev x13 : Sec := States.OR.Code.T330.«s330.400»

noncomputable def c_s330_003 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "merger", "alteration, annexation, merger, consolidation or lengthening course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "merger", "proceedings merging entire territory of involved district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "permanent operating tax rate limit", "rate producing same cumulative operating tax revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.definition, "school district", "taxing district providing public elementary secondary education", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "education service district", "not a school district", [], ["tax levying ESD or component district"], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3]⟩

noncomputable def c_s330_005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.establishment, "State of Oregon", "school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.definition, "school district", "common, joint, or union high school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.definition, "common school district", "district primarily providing kindergarten through grade 12", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.definition, "joint school district", "common or union district in multiple counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.definition, "union high school district", "district responsible for high school grades only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 6⟩, [⟨.definition, "governing body of the county", "county court, commissioners, or designated charter unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 7⟩, [⟨.definition, "most populous district", "district with largest average daily membership", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s330_080 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "governing body of county", "district boundary board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "district boundary board", "has jurisdiction over county and joint districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "district boundary board", "make school district alterations and changes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district boundary board", "maintain district boundary and number record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "district boundary board", "submit boundary changes record to department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "make boundary changes available on website", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s330_090 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "district boundary board", "order school district merger with adjoining district", ["continuation not required", "statutory condition met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.effect, "district boundary board order", "takes effect under ORS 330.103", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.duty, "district boundary board", "merge smaller districts or change boundaries", ["requested by boards or qualified petition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 6⟩, [⟨.prohibition, "district boundary board", "boundary change resulting in under 20 children", [], [], "", "fewer than 20 children", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 7⟩, [⟨.prohibition, "district boundary board", "boundary change resulting in noncontiguous district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 8⟩, [⟨.right, "affected school boards or petitioners", "appeal boundary change refusal to state board", ["boundary board fails schedule or approval"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Education", "order boundary change and direct boundary board", ["appealed under subsection (6)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 9⟩, [], true⟩,
    ⟨⟨x3, "7/a", some 10⟩, [⟨.definition, "affected district", "two or more K-12 districts merged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 11⟩, [⟨.definition, "affected district", "component districts and union high school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/c", some 12⟩, [⟨.definition, "affected district", "union high, component, and joining unified districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/d", some 13⟩, [⟨.definition, "affected district", "specified merging K-6/8, union high, component districts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s330_092 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "school district boundaries", "changed pursuant to ORS 330.090", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "school district boundaries", "changed by vote lengthening course under chapter 335", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.exemption, "school district boundaries", "changed by mutual consent of affected boards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.exemption, "school district boundaries", "changed on request or merger proposal by electors", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s330_095 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "requester or petitioner", "direct request or petition to boundary board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "requester or petitioner", "include names and numbers of affected districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "requester or petitioner", "include statement of change and legal description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "requester or petitioner", "include petitioner signatures, addresses, and district names", ["petition of electors involved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.duty, "requester or petitioner", "include proposals for distribution of debt", ["merger requested or petitioned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.duty, "district boundary board of populous county", "act first on cross-county change or merger", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "initiating boundary board", "submit change or merger to other affected boards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 7⟩, [⟨.permission, "proposed merger", "recommend retaining name/number or new name/seven members", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s330_101 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "district boundary board", "give notice of proposed change or merger", [], [], "before change or merger ordered", "", "", [], ""⟩,
        ⟨.duty, "district boundary board", "issue effective order under ORS 330.103", [], ["remonstrance petition submitted"], "", "", "", [], ""⟩,
        ⟨.prohibition, "district boundary board", "issue order before affected boards have opportunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "district boundary board", "submit question to electors of remonstrating districts", ["valid remonstrance petition filed", "boards acted"], [], "petition within 20 days of order", "", "", [], ""⟩,
        ⟨.procedure, "district boundary board", "hold sequential elections from least to most populous", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district boundary board", "hold election in next populous district", ["majority in prior election favor change"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "district school boards", "prorate cost of election under ORS 255.305", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "change or merger", "defeated if majority oppose in any district", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district boundary board", "order same or similar change for 12 months", ["change or merger defeated"], [], "12 months from election", "", "", [], ""⟩,
        ⟨.duty, "district boundary board", "declare change effective and issue order", ["vote favorable in all remonstrating districts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.prohibition, "electors", "file remonstrance petition or hold election", ["merger initiated under ORS 327.161(2)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [], true⟩,
    ⟨⟨x6, "5/a", some 5⟩, [⟨.right, "students of former elementary district", "attend 1992-1993 out-of-state high school", ["specified unified elementary district merges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/b", some 6⟩, [⟨.duty, "merged district", "pay student tuition up to average expenditure", ["specified unified elementary district merges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/c", some 7⟩, [⟨.duty, "parents", "agree to pay excess tuition difference", ["wishing student to attend out-of-state"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s330_103 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "school district change or merger", "takes effect May 31 following declaration", ["merger occurs July 1 to March 31"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.effect, "school district change or merger", "takes effect May 31 of following year", ["merger occurs March 31 to June 30"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.duty, "affected districts", "continue operating separately until fiscal year end", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "affected districts", "no additional audit necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.right, "electors", "vote in elections of future residing district", [], ["subsection (1) effective dates"], "", "", "", [], ""⟩,
        ⟨.right, "electors", "be candidates and serve on board/committee", [], ["ORS 332.018"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s330_106 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "populous district or annexing board", "take essential action before merger takes effect", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "affected school districts", "pay board expenditures under ORS 330.123", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s330_107 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "district boundary board", "complete action within 100 days of receipt", [], [], "within 100 days", "", "", [], ""⟩,
        ⟨.procedure, "second boundary board", "utilize additional 60 days for ratification", [], [], "within additional 60 days", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "grant reasonable extension of time for action", ["boundary board requests", "special circumstances"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s330_113 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "district boundary board", "assign recommended new name", [], ["recommendation to retain name and number"], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "assign new unused number", [], ["recommendation to retain name and number"], "", "", "", [], ""⟩,
        ⟨.effect, "enlarged school district", "named County School District", ["boundaries match county boundaries"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.effect, "component school districts", "become identified with enlarged district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.effect, "employees of component districts", "become employees of enlarged district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.prohibition, "school district", "deprive employee of seniority or sick leave", ["duties assumed through merger or change"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 5⟩, [⟨.effect, "board of most populous district", "constitutes board of enlarged district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "terms of other directors", "expire on merger effective date", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "enlarged district", "increase number of directors to seven", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 6⟩, [⟨.effect, "property of component districts", "becomes property of enlarged district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 7⟩, [⟨.power, "board of enlarged district", "levy taxes conforming to debt proposals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 8⟩, [⟨.duty, "requesting school districts", "provide for distribution of existing debt", [], ["ORS 328.555"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s330_123 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "affected district school boards", "equitably divide assets and liabilities", [], [], "immediately after boundary change", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "board of arbitrators", "decide asset and liability division", ["boards fail to agree within 20 days"], [], "", "", "", [], ""⟩,
        ⟨.establishment, "board of arbitrators", "consists of district appointees plus additional appointee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Superintendent of Public Instruction", "appoint arbitrator", ["district board fails within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Superintendent of Public Instruction", "notify senior circuit court judge", ["arbitrators fail to appoint within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "senior circuit court judge", "appoint additional arbitrator", [], [], "within 10 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.right, "arbitrator", "sum of $20 per day plus expenses", [], [], "", "$20 per day", "", [], ""⟩,
        ⟨.appropriation, "concerned districts", "equally apportion expenses of arbitrators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.right, "party to arbitration", "seek confirmation, vacation, modification or correction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "vacate, modify, or correct award under statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.definition, "assets", "all school property and moneys of district", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "liabilities", "all debts for which districts are liable", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district boards or arbitrators", "estimate school property at real market value", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district boards or arbitrators", "divide assets/liabilities by assessed property value", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district retaining real property", "pay determined sums to other districts", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "administrative office of county", "apportion school year funds by resident ADM", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s330_133 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "separated districts", "hold elections before change effective date", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "electors in separated area", "vote in separated district elections", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "election measure in separating district", "does not affect or encumber separated area", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s330_400 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "hearing convener", "publish notice in general circulation newspaper", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "hearing convener", "publish notice in at least two issues", [], [], "", "at least 2 issues", "", [], ""⟩,
        ⟨.procedure, "hearing convener", "publish first notice 15 to 25 days before", [], [], "15 to 25 days before hearing", "", "", [], ""⟩,
        ⟨.procedure, "hearing convener", "publish last notice 8 to 14 days before", [], [], "8 to 14 days before hearing", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s330_003, c_s330_005, c_s330_080, c_s330_090, c_s330_092, c_s330_095, c_s330_101, c_s330_103, c_s330_106, c_s330_107, c_s330_113, c_s330_123, c_s330_133, c_s330_400]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s330_003, c_s330_005, c_s330_080, c_s330_090, c_s330_092, c_s330_095, c_s330_101, c_s330_103, c_s330_106, c_s330_107, c_s330_113, c_s330_123, c_s330_133, c_s330_400].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T330.N0
