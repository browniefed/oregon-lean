import UsLaw.Kernel.Norm
import States.OR.Code.T215.S0

namespace States.OR.Rules.Code.T215.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T215.«s215.783»
noncomputable abbrev x1 : Sec := States.OR.Code.T215.«s215.785»
noncomputable abbrev x2 : Sec := States.OR.Code.T215.«s215.788»
noncomputable abbrev x3 : Sec := States.OR.Code.T215.«s215.791»
noncomputable abbrev x4 : Sec := States.OR.Code.T215.«s215.794»
noncomputable abbrev x5 : Sec := States.OR.Code.T215.«s215.799»

noncomputable def c_s215_783 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "county governing body or designee", "approve proposed partition of land", ["in forest or mixed zone", "creates one parcel for conservation buyer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.duty, "parcel not sold to conservation", "support continued residential or allowed use", ["contains dwelling or allowed use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.right, "parcel not sold to conservation", "site dwelling under ORS provisions", ["parcel does not contain dwelling"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.duty, "county governing body or designee", "require recording of irrevocable deed restriction", [], [], "before approving land division", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 5⟩, [⟨.prohibition, "conservation provider or organization", "establish dwelling or unauthorized use", [], [], "", "", "parcel retained by provider", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 6⟩, [⟨.prohibition, "conservation provider or organization", "pursue action for farming or forest practices", [], [], "", "", "parcel retained by provider", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.duty, "owner", "pay additional taxes under ORS provisions", ["results in disqualification or withdrawal", "before county approves division"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s215_785 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "parcel", "meaning given in ORS 92.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "county governing body or designee", "approve proposed division by partition", ["outside UGB portion smaller than minimum"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.procedure, "created parcel in forest/mixed zone", "be partitioned along urban growth boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.duty, "created parcel in forest/mixed zone", "support continued residential use", ["parcel contains dwelling"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x1, "3/b/A", some 5⟩, [⟨.prohibition, "created parcel in forest/mixed zone", "site dwelling", [], ["as authorized under ORS 195.120"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/B", some 6⟩, [⟨.prohibition, "created parcel in forest/mixed zone", "be considered in dwelling application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/C", some 7⟩, [⟨.prohibition, "created parcel in forest/mixed zone", "be considered in forestland redesignation", [], ["rezoning for park or resource use"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 8⟩, [⟨.duty, "county governing body or designee", "require recording irrevocable deed restriction", ["parcel not containing dwelling"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner and successors in interest", "pursue action for farming/forest practices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s215_788 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "county", "conduct legislative review of zoned lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "county", "undertake reacknowledgment process", ["department approves work plan"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Land Conservation", "condition approval of work plan", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "work plan and department approval", "not final orders for review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "county", "provide opportunity for all eligible lands", ["county undertakes reacknowledgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.duty, "county", "plan and zone for farm use", ["meets definition of agricultural land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 5⟩, [⟨.duty, "county", "plan and zone for forest use", ["meets definition of forest land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 6⟩, [⟨.duty, "county", "plan and zone mixed farm/forest use", ["meets both definitions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/d", some 7⟩, [⟨.duty, "county", "plan and zone for nonresource use", ["does not meet either definition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/e", some 8⟩, [⟨.duty, "county", "plan and zone for other use", ["provided in goal", "subject to exception"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 9⟩, [⟨.permission, "county", "consider adjacent and nearby land use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s215_791 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "county", "review nonresource lands for ecological significance", ["amending plan or zoning under ORS"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "consider appropriate goals and Conservation Strategy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "county", "maintain inventory of significant nonresource lands", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "establish program to protect significant areas", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county", "use nonregulatory protection programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "county", "review nonresource lands for carrying capacity", ["amending plan or zoning under ORS"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x3, "3/a/A", some 4⟩, [⟨.duty, "county", "ensure development is rural in character", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/B", some 5⟩, [⟨.duty, "county", "ensure development avoids farm/forest conflicts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x3, "3/a/C/i", some 7⟩, [⟨.duty, "county", "ensure development avoids significant water effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C/ii", some 8⟩, [⟨.duty, "county", "ensure development avoids adverse energy effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C/iii", some 9⟩, [⟨.duty, "county", "ensure development avoids transportation facility effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C/iv", some 10⟩, [⟨.duty, "county", "ensure development avoids fish/wildlife habitat effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C/v", some 11⟩, [⟨.duty, "county", "ensure development avoids wildland fire effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C/vi", some 12⟩, [⟨.duty, "county", "ensure development avoids public facilities effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C/vii", some 13⟩, [⟨.duty, "county", "ensure development avoids local fiscal effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 14⟩, [], true⟩,
    ⟨⟨x3, "3/b/A", some 15⟩, [⟨.duty, "county", "cluster residential development to minimize effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b/B", some 16⟩, [⟨.duty, "county", "cluster residential development avoiding natural hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b/C", some 17⟩, [⟨.duty, "county", "cluster residential development reducing public costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s215_794 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "county", "submit planning and rezoning decisions", [], [], "", "", "to Department of Land Conservation", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "Department of Land Conservation", "coordinate with Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "Department of Land Conservation", "coordinate with State Forestry Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.power, "Land Conservation and Development Commission", "exclusive jurisdiction to review county decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.prohibition, "participant in county proceeding", "raise new issue before commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.power, "Land Conservation and Development Commission", "adopt rules implementing ORS provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s215_799 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.permission, "lawfully existing dwellings", "remain on wildlife habitat land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.permission, "new dwellings", "be allowed on wildlife habitat land", ["no dwelling", "complies with zoning"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.prohibition, "county or entity", "treat wildlife assessment as dwelling factor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s215_783, c_s215_785, c_s215_788, c_s215_791, c_s215_794, c_s215_799]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s215_783, c_s215_785, c_s215_788, c_s215_791, c_s215_794, c_s215_799].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T215.N1
