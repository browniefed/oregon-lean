import UsLaw.Kernel.Norm
import States.OR.Code.T551.S0

namespace States.OR.Rules.Code.T551.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T551.«s551.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T551.«s551.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T551.«s551.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T551.«s551.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T551.«s551.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T551.«s551.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T551.«s551.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T551.«s551.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T551.«s551.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T551.«s551.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T551.«s551.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T551.«s551.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T551.«s551.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T551.«s551.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T551.«s551.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T551.«s551.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T551.«s551.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T551.«s551.180»

noncomputable def c_s551_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "lands", "excludes improvements for taxation purposes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "railway roadbed in district", "subject to diking taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "county engineer", "perform duties of county surveyor", ["county employs registered professional engineer"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s551_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.right, "landowners", "petition county court for diking district", ["own half or more acreage"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "require preliminary expense bond", ["petition statements substantially correct"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "county court", "publish petition and order to appear", [], [], "once weekly for 4 weeks", "4 weeks", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "county court", "appoint three viewers and county surveyor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s551_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "surveyors and viewers", "follow county road establishment procedures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surveyors and viewers", "meet as prescribed by court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surveyors and viewers", "trace line and record magnetic bearings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surveyors and viewers", "designate width of right of way", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "designated right of way", "becomes property of district", ["petition granted"], [], "", "", "", [], ""⟩,
        ⟨.duty, "surveyors and viewers", "define boundaries and list lands owners", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surveyors and viewers", "plan and estimate costs of works", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surveyors and viewers", "file report with county clerk", [], [], "at least 1 week before hearing", "1 week", "", [], ""⟩,
        ⟨.right, "public", "inspect report", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "county court", "postpone hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "dismiss petition and report at costs", ["benefits do not justify expenditure"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "grant petition and form district", ["improvement benefits public good"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "adopt report and assess preliminary costs", ["improvement benefits public good"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "county court", "apportion cost among landowners by valuation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "apportioned cost", "tax on land placed on roll", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "taxes for diking purposes", "collected as other county taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "county court", "advertise for bids on proposed work", [], [], "when tax collected or application filed", "", "", [], ""⟩,
        ⟨.duty, "county court", "publish bid advertisement in official paper", [], [], "once weekly for 2 successive weeks", "2 weeks", "", [], ""⟩,
        ⟨.duty, "county court", "draw contracts insuring against loss; require bond", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county court", "award contract exceeding tax levied", [], ["personal subscriptions make up difference"], "", "", "", [], ""⟩,
        ⟨.power, "county court", "modify plan to match tax levy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.right, "assessed property owner", "apply to pay assessment in installments", ["assessed at least $50"], [], "within 10 days after apportionment", "$50; 10 days", "", [], ""⟩,
        ⟨.procedure, "assessed property owner", "application waives irregularities and defects", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "assessed property owner", "application agrees to five annual installments", [], [], "", "5 annual installments; 6 percent interest", "", [], ""⟩,
        ⟨.prohibition, "clerk of county court", "receive application exceeding assessed property valuation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "property owner", "pay installments annually from apportionment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "collect entire unpaid sum as tax", ["default for 20 days"], [], "", "20 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "petitioners", "call meeting to choose advisory board", [], [], "within 10 days after petition granted", "10 days", "", [], ""⟩,
        ⟨.duty, "petitioners", "post notice in three public places", [], [], "5 days before meeting", "5 days; 3 places", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "quorum", "half landowners owning half acres", [], [], "", "", "", [], ""⟩,
        ⟨.right, "landowner", "one vote per acre owned", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "secretary", "certify and file proceedings with court", [], [], "within 5 days after meeting", "5 days", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "advisory board", "assist superintendent with advice and counsel", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "advisory board members", "hold office until next annual meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.procedure, "landowners", "hold annual meeting", [], [], "first Monday in November at 11 a.m.", "", "", [], ""⟩,
        ⟨.procedure, "landowners", "choose advisory board and nominate superintendent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secretary", "certify selection to county court", [], [], "on or before January 1", "January 1", "", [], ""⟩,
        ⟨.duty, "county court", "appoint nominated person as superintendent", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "select and appoint superintendent", ["district fails to certify nomination"], [], "", "", "", [], ""⟩,
        ⟨.effect, "superintendent", "serves until next annual appointment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "remove superintendent for cause", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "fill superintendent vacancy until annual selection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s551_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.right, "superintendent", "receive pay allowed by court", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county court", "pay superintendent more than county surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "superintendent", "oversee construction and repair of works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "superintendent", "see contracts executed and work done", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.power, "superintendent", "employ maintenance labor at usual wages", [], [], "after dikes completed", "", "", [], ""⟩,
        ⟨.power, "county court", "allow higher wages in emergency", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "allow maintenance work by contract", ["approval of advisory board"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 5⟩, [⟨.duty, "superintendent", "file maintenance cost estimate with court", [], [], "15 to 30 days before year", "15 to 30 days", "", [], ""⟩,
        ⟨.effect, "estimates plus indebtedness", "basis of next year's tax", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory board", "file maintenance cost estimate with court", [], [], "on or before 15th day prior", "15 days", "", [], ""⟩,
        ⟨.power, "county court", "consider estimates in making levy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s551_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "superintendent", "deposit moneys in designated institutions", [], [], "", "", "consultation with advisory board", [], ""⟩,
        ⟨.prohibition, "superintendent", "withdraw moneys without order and warrant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "order", "specify payee name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "order", "specify fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "order", "state purpose of payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "order", "be entered in meeting record", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s551_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "aggrieved land owner", "recover proper damages for right of way", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "land owner", "file claims determined under road law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "assess damages against district lands", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "pay damages to aggrieved parties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "owners of diked land", "organize repair and maintenance district", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "comply with chapter petition procedures", [], ["petition signed by over half acreage"], "", "", "", [], ""⟩,
        ⟨.duty, "board of viewers", "provide for thorough repair of dikes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of viewers", "levy repair costs in proportion to benefits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of viewers", "estimate standing value; credit original cost", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "credit for original cost", "limited to release from first repairs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.permission, "landowner", "construct dike upon new lines", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landowner", "file application with plat endorsed by superintendent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "grant application", ["change not detrimental to district"], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "construct new dike at own expense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "superintendent", "judge standard of new dike", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "new dike", "becomes property of district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "original right of way", "becomes vacated", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "county court", "vacate dikes and dams right of way", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "vacated right of way", "reverts to original owner", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "county governing body", "regulate building and maintenance of dikes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.permission, "party", "appeal county court action under road law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appeal judgment", "district expense funded by district tax levy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s551_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "diking district", "be dissolved under ORS 198.920-198.955", ["conditions in 1/a to 1/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "drainage or water control district", "agree to provide operation and maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "sponsoring governmental agency", "consent to dissolution and turnover", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "dissolving district", "have no outstanding indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.permission, "county commissioners", "initiate dissolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county commissioners", "dispense with ORS 198.935 election", ["proposal meets subsection 1 conditions"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s551_010, c_s551_020, c_s551_030, c_s551_040, c_s551_050, c_s551_060, c_s551_070, c_s551_080, c_s551_090, c_s551_100, c_s551_110, c_s551_120, c_s551_130, c_s551_140, c_s551_150, c_s551_160, c_s551_170, c_s551_180]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s551_010, c_s551_020, c_s551_030, c_s551_040, c_s551_050, c_s551_060, c_s551_070, c_s551_080, c_s551_090, c_s551_100, c_s551_110, c_s551_120, c_s551_130, c_s551_140, c_s551_150, c_s551_160, c_s551_170, c_s551_180].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T551.N0
