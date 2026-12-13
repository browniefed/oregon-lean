import UsLaw.Kernel.Norm
import States.OR.Code.T90.S0

namespace States.OR.Rules.Code.T90.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T90.«s90.580»
noncomputable abbrev x1 : Sec := States.OR.Code.T90.«s90.582»
noncomputable abbrev x2 : Sec := States.OR.Code.T90.«s90.584»
noncomputable abbrev x3 : Sec := States.OR.Code.T90.«s90.600»
noncomputable abbrev x4 : Sec := States.OR.Code.T90.«s90.605»
noncomputable abbrev x5 : Sec := States.OR.Code.T90.«s90.610»
noncomputable abbrev x6 : Sec := States.OR.Code.T90.«s90.620»
noncomputable abbrev x7 : Sec := States.OR.Code.T90.«s90.630»
noncomputable abbrev x8 : Sec := States.OR.Code.T90.«s90.632»
noncomputable abbrev x9 : Sec := States.OR.Code.T90.«s90.634»
noncomputable abbrev x10 : Sec := States.OR.Code.T90.«s90.640»
noncomputable abbrev x11 : Sec := States.OR.Code.T90.«s90.643»
noncomputable abbrev x12 : Sec := States.OR.Code.T90.«s90.645»
noncomputable abbrev x13 : Sec := States.OR.Code.T90.«s90.650»
noncomputable abbrev x14 : Sec := States.OR.Code.T90.«s90.655»
noncomputable abbrev x15 : Sec := States.OR.Code.T90.«s90.660»
noncomputable abbrev x16 : Sec := States.OR.Code.T90.«s90.671»
noncomputable abbrev x17 : Sec := States.OR.Code.T90.«s90.675»
noncomputable abbrev x18 : Sec := States.OR.Code.T90.«s90.680»
noncomputable abbrev x19 : Sec := States.OR.Code.T90.«s90.710»
noncomputable abbrev x20 : Sec := States.OR.Code.T90.«s90.720»
noncomputable abbrev x21 : Sec := States.OR.Code.T90.«s90.725»
noncomputable abbrev x22 : Sec := States.OR.Code.T90.«s90.727»
noncomputable abbrev x23 : Sec := States.OR.Code.T90.«s90.729»
noncomputable abbrev x24 : Sec := States.OR.Code.T90.«s90.730»
noncomputable abbrev x25 : Sec := States.OR.Code.T90.«s90.732»
noncomputable abbrev x26 : Sec := States.OR.Code.T90.«s90.734»
noncomputable abbrev x27 : Sec := States.OR.Code.T90.«s90.736»
noncomputable abbrev x28 : Sec := States.OR.Code.T90.«s90.738»
noncomputable abbrev x29 : Sec := States.OR.Code.T90.«s90.740»
noncomputable abbrev x30 : Sec := States.OR.Code.T90.«s90.750»
noncomputable abbrev x31 : Sec := States.OR.Code.T90.«s90.755»
noncomputable abbrev x32 : Sec := States.OR.Code.T90.«s90.765»
noncomputable abbrev x33 : Sec := States.OR.Code.T90.«s90.767»
noncomputable abbrev x34 : Sec := States.OR.Code.T90.«s90.769»
noncomputable abbrev x35 : Sec := States.OR.Code.T90.«s90.771»
noncomputable abbrev x36 : Sec := States.OR.Code.T90.«s90.775»
noncomputable abbrev x37 : Sec := States.OR.Code.T90.«s90.800»
noncomputable abbrev x38 : Sec := States.OR.Code.T90.«s90.840»
noncomputable abbrev x39 : Sec := States.OR.Code.T90.«s90.842»
noncomputable abbrev x40 : Sec := States.OR.Code.T90.«s90.844»
noncomputable abbrev x41 : Sec := States.OR.Code.T90.«s90.846»
noncomputable abbrev x42 : Sec := States.OR.Code.T90.«s90.848»
noncomputable abbrev x43 : Sec := States.OR.Code.T90.«s90.849»
noncomputable abbrev x44 : Sec := States.OR.Code.T90.«s90.850»
noncomputable abbrev x45 : Sec := States.OR.Code.T90.«s90.860»
noncomputable abbrev x46 : Sec := States.OR.Code.T90.«s90.865»
noncomputable abbrev x47 : Sec := States.OR.Code.T90.«s90.870»
noncomputable abbrev x48 : Sec := States.OR.Code.T90.«s90.875»

noncomputable def c_s90_580 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "landlord using submeter billing", "install submeters to measure utility consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "landlord", "enter space to install or maintain submeter", [], [], "after notice under ORS 90.725", "", "", [], ""⟩,
        ⟨.procedure, "landlord", "install submeter at connection or within space", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "ensure submeter and waterline are insulated/protected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "landlord or agent", "enter space to read submeter without notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.prohibition, "landlord or agent", "remain on space for other purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.prohibition, "landlord or agent", "enter space more than once per month", [], [], "", "maximum once per month", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.duty, "landlord or agent", "enter space only between 8am and 6pm", [], [], "8 a.m. to 6 p.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [⟨.exemption, "landlord", "inspect or test submeters for accuracy", [], ["ORS 90.574 (4)(a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 7⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 8⟩, [⟨.duty, "landlord", "use submeter billing for water", [], [], "", "", "park constructed after June 23, 2011", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 9⟩, [⟨.duty, "landlord", "use submeter billing for water", [], [], "", "", "spaces added exceeding 200 after 6/23/2011", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s90_582 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "landlord", "post facility water bills in accessible area", ["using pro rata or submeter billing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "landlord", "make billing records available upon written request", [], [], "preceding year; during business hours", "", "", [], ""⟩,
        ⟨.prohibition, "tenant", "abuse inspection right or harass landlord", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.penalty, "landlord", "greater of one month rent or double damages", ["violates ORS 90.560 to 90.584"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s90_584 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "landlord", "convert billing to park specific billing", ["tenant approval", "under this section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "park specific billing", "allocate costs fairly without excess collections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.right, "each space in park", "cast one ballot in vote", [], [], "", "1 ballot per space", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.power, "landlord", "convert to park specific billing", ["majority of ballots cast approve"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c/A", some 6⟩, [⟨.permission, "ballot", "include two specified choices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c/A/i", some 7⟩, [], true⟩,
    ⟨⟨x2, "3/c/A/ii", some 8⟩, [], true⟩,
    ⟨⟨x2, "3/c/B", some 9⟩, [⟨.duty, "ballot", "explain voter choices", ["ballot includes two choices"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 10⟩, [⟨.duty, "landlord", "give notice and hold meeting", [], [], "notice 1 month prior; meeting 1 week prior", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s90_600 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.prohibition, "landlord", "increase rent without 90 days written notice", [], [], "at least 90 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.prohibition, "landlord", "increase rent more than once in 12 months", [], [], "within 12-month period", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.prohibition, "landlord", "increase rent above maximum under ORS 90.324(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.duty, "landlord", "specify required contents in rent increase notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x3, "2/c", some 7⟩, [], true⟩,
    ⟨⟨x3, "2/d", some 8⟩, [], true⟩,
    ⟨⟨x3, "3", some 9⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 10⟩, [⟨.exemption, "rent increase", "ORS 90.324(1) limit", ["first certificate of occupancy under 15 years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 11⟩, [⟨.exemption, "rent increase", "ORS 90.324(1) limit", ["affordable housing without tenant portion increase"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b/A", some 12⟩, [], true⟩,
    ⟨⟨x3, "3/b/B", some 13⟩, [], true⟩,
    ⟨⟨x3, "3/c", some 14⟩, [⟨.exemption, "rent increase", "ORS 90.324(1) limit", ["infrastructure project meeting all criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c/A", some 15⟩, [], true⟩,
    ⟨⟨x3, "3/c/B", some 16⟩, [], true⟩,
    ⟨⟨x3, "3/c/C", some 17⟩, [], true⟩,
    ⟨⟨x3, "3/c/D", some 18⟩, [], true⟩,
    ⟨⟨x3, "3/c/E", some 19⟩, [], true⟩,
    ⟨⟨x3, "3/c/F", some 20⟩, [], true⟩,
    ⟨⟨x3, "3/c/G", some 21⟩, [], true⟩,
    ⟨⟨x3, "3/c/G/i", some 22⟩, [], true⟩,
    ⟨⟨x3, "3/c/G/ii", some 23⟩, [], true⟩,
    ⟨⟨x3, "3/c/H", some 24⟩, [], true⟩,
    ⟨⟨x3, "4", some 25⟩, [⟨.penalty, "landlord", "three months rent plus actual damages", ["violation of subsection (1)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 26⟩, [⟨.effect, "this section", "does not create right to increase rent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 27⟩, [⟨.exemption, "landlord", "compromise, justify or reduce rent increase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 28⟩, [⟨.effect, "ORS 90.510 (1) and (4)", "do not create basis to challenge rent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8/a", some 30⟩, [⟨.power, "tenants", "elect committee of up to seven members", [], [], "", "up to 7 members", "", [], ""⟩,
        ⟨.right, "one tenant per space", "vote in committee election", [], [], "", "1 tenant per space", "", [], ""⟩,
        ⟨.duty, "landlord", "meet with committee within 10-30 days", [], [], "10 to 30 days after request", "", "", [], ""⟩,
        ⟨.duty, "landlord", "meet with committee 1 to 2 times yearly", [], [], "annually; 1 to 2 times", "", "", [], ""⟩,
        ⟨.duty, "tenants committee", "send written summary of issues to landlord", [], [], "after meeting", "", "", [], ""⟩,
        ⟨.duty, "landlord", "respond in good faith to summary in writing", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8/b", some 31⟩, [⟨.right, "tenants committee", "informal dispute resolution under ORS 90.769", ["landlord fails to meet or respond"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 30, some 31]⟩

noncomputable def c_s90_605 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "authorized person", "retains authority until notified otherwise", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "deliver written notice of authorized person changes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s90_610 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "eligible space", "rented space subject to ORS 90.505-90.850", [], ["tenant previously agreed or subject"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.power, "landlord", "propose rule changes by written notice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proposed rule change", "effective after 60 days", [], ["51 percent eligible spaces object within 30 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.power, "one tenant per space", "object via signed writing or petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x5, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x5, "4", some 9⟩, [⟨.effect, "multiple tenant signatures", "only latest signature counted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 10⟩, [⟨.permission, "tenant with disability", "use proxy to object in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 11⟩, [⟨.duty, "landlord", "give notice under ORS 90.155 with contents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 12⟩, [], true⟩,
    ⟨⟨x5, "6/b", some 13⟩, [], true⟩,
    ⟨⟨x5, "7", some 14⟩, [⟨.effect, "good faith mistake in notice", "does not invalidate notice or proposed change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 15⟩, [⟨.power, "landlord", "issue termination notice under ORS 90.630", ["tenant continues objected activity"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s90_620 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "tenant", "terminate tenancy without cause on 30-day notice", [], [], "at least 30 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "tenant", "terminate tenancy for cause under specified sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "landlord", "require tenant give over 30 days notice", [], [], "", "maximum 30 days notice", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s90_630 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "landlord", "terminate rental agreement for space", ["tenant commits designated violation"], ["subsection (5)"], "at least 30 days' notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "tenant", "commits designated violation", ["materially violates tenant conduct law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.effect, "tenant", "commits designated violation", ["materially violates occupancy condition provision"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.effect, "tenant", "commits designated violation", ["classified level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x7, "1/d/A", some 5⟩, [⟨.effect, "tenant", "commits designated violation", ["fails to pay late charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d/B", some 6⟩, [⟨.effect, "tenant", "commits designated violation", ["fails to pay fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d/C", some 7⟩, [⟨.effect, "tenant", "commits designated violation", ["fails to pay utility charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 8⟩, [⟨.definition, "violation making tenant subject to termination", "includes space maintenance failure", [], ["physical condition of dwelling"], "", "", "", [], ""⟩,
        ⟨.effect, "termination for dwelling physical condition", "may only occur under ORS 90.632", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 9⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 10⟩, [⟨.duty, "landlord", "state tenancy termination date in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 11⟩, [⟨.duty, "landlord", "state reasons for termination in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 12⟩, [], true⟩,
    ⟨⟨x7, "3/c/A", some 13⟩, [⟨.duty, "landlord", "state cure date at least 30 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c/B", some 14⟩, [⟨.duty, "landlord", "state cure date at least 3 days", ["conduct distinct act and not ongoing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/d", some 15⟩, [⟨.duty, "landlord", "state violation distinct and separate cure date", ["cure date given under (3)(c)(B)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/e", some 16⟩, [⟨.duty, "landlord", "state possible method to correct violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 17⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 18⟩, [⟨.definition, "ongoing conduct", "conduct constant, persistent or sufficiently repetitive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 19⟩, [⟨.definition, "ongoing conduct", "does not involve pet or assistance animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 20⟩, [⟨.effect, "tenancy", "terminates on designated termination date", [], ["tenant corrects violation by cure date"], "", "", "", [], ""⟩,
        ⟨.effect, "uncorrected violation", "must be corrected by termination date", ["notice fails to designate cure date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 21⟩, [⟨.permission, "landlord", "terminate tenancy upon 20 days' notice", ["same violation recurs within six months"], [], "at least 20 days' notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 22⟩, [⟨.prohibition, "level three sex offender tenant", "correct violation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "state tenant cannot avoid termination", ["notice given under subsection (1)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 23⟩, [⟨.effect, "this section", "does not limit termination for other cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 24⟩, [⟨.effect, "tenancy", "terminates on designated termination date", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rent", "uniformly apportionable from day to day", [], ["otherwise agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 25⟩, [⟨.permission, "landlord", "terminate agreement for repeated late rent", ["conditions in 10(a)-(c) met"], [], "at least 30 days' notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10/a", some 26⟩, [⟨.effect, "first condition for late rent termination", "unpaid rent triggering notice 3 of 12 months", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10/b", some 27⟩, [⟨.duty, "landlord", "warn tenant of risk of 30-day notice", [], [], "", "", "in at least two prior notices", [], ""⟩], true⟩,
    ⟨⟨x7, "10/c", some 28⟩, [⟨.duty, "landlord", "state facts sufficient to notify cause", [], [], "concurrent with or after third notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11", some 29⟩, [⟨.prohibition, "tenant receiving 30-day notice", "correct cause for notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "12", some 30⟩, [⟨.permission, "landlord", "give copy of notice to lienholder", [], [], "", "", "first class mail or ORS 90.150", [], ""⟩,
        ⟨.exemption, "landlord", "liable to tenant for damages", ["gave copy in good faith"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s90_632 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "landlord", "terminate agreement and require dwelling removal", [], ["complying with section and ORS 105.100-105.168"], "", "", "", [], ""⟩,
        ⟨.effect, "termination", "shall include removal of dwelling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "landlord", "require removal or deem disrepair for age/style", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.permission, "landlord", "terminate and require removal on 60 days' notice", ["dwelling exterior in disrepair or deteriorated"], ["subsections (4) and (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.permission, "landlord", "terminate and require removal on 30 days' notice", ["disrepair creates imminent serious harm risk"], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "describe risk of harm in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [], true⟩,
    ⟨⟨x8, "5/a", some 5⟩, [⟨.duty, "landlord", "state facts of specific disrepair in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 6⟩, [⟨.duty, "landlord", "state tenant can avoid termination by correcting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 7⟩, [⟨.duty, "landlord", "describe specifically required repairs in notice", ["reasonably known by landlord"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/d", some 8⟩, [⟨.duty, "landlord", "describe tenant right to notice of correction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/e", some 9⟩, [⟨.duty, "landlord", "describe tenant right to extension in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 10⟩, [⟨.right, "tenant", "avoid termination by correcting cause in period", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "landlord", "terminate and require removal on 30 days' notice", ["same condition recurs within 12 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 11⟩, [⟨.right, "tenant", "give written notice of correction to landlord", [], [], "during notice or extension period", "", "", [], ""⟩,
        ⟨.duty, "landlord", "respond in writing whether cause corrected", [], [], "within reasonable time", "", "", [], ""⟩,
        ⟨.right, "tenant", "assert landlord failure to respond as defense", ["correction notice given 14 days prior"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 12⟩, [], true⟩,
    ⟨⟨x8, "8/a", some 13⟩, [], true⟩,
    ⟨⟨x8, "8/a/A", some 14⟩, [⟨.duty, "landlord", "extend correction period by 60 days", ["weather prevents exterior work"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/a/B", some 15⟩, [⟨.duty, "landlord", "extend correction period by 60 days", ["extent of work cannot reasonably finish"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/b", some 16⟩, [⟨.duty, "landlord", "extend correction period by six months", ["disrepair existed over 12 months known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/c", some 17⟩, [⟨.duty, "landlord", "extend correction period by 10 months", ["disrepair relates to float of home"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 18⟩, [⟨.duty, "tenant", "give written notice describing extension necessity", [], [], "reasonable time prior to period end", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10", some 19⟩, [⟨.effect, "tenancy", "terminates on date designated in notice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rent", "uniformly apportionable from day to day", [], ["otherwise agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 20⟩, [⟨.effect, "this section", "does not limit termination for other cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "12", some 21⟩, [⟨.permission, "landlord", "give notice copy to lienholder", [], [], "", "", "first class mail or ORS 90.150", [], ""⟩,
        ⟨.exemption, "landlord", "liable to tenant for damages", ["copy given in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "13", some 22⟩, [⟨.right, "lienholder", "same rights as provided by ORS 90.675", ["tenant abandons dwelling after termination notice"], [], "within 90-day period under 90.675(20)", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s90_634 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "landlord", "assert lien under ORS 87.162 for rent", [], [], "", "", "manufactured dwelling or floating home", [], ""⟩,
        ⟨.power, "facility landlord", "sell or dispose of dwelling or home", ["receives space possession following restitution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "landlord", "send copy of abandonment notice to occupant", ["occupied by non-tenant and address known"], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of left goods", [], [], "", "", "dwelling or home", [], ""⟩,
        ⟨.duty, "landlord", "send occupant copy of goods notice", ["name and address of person known"], [], "", "", "", [], ""⟩,
        ⟨.right, "person occupying prior to abandonment", "time described in notice to remove goods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s90_640 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "rental agreement", "governed by section after natural disaster", [], ["parties agree otherwise following disaster"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "tenancy", "immediately terminated for destroyed dwelling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "landlord", "return deposit and prepaid rent to tenant", [], [], "", "", "pursuant to ORS 90.300", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.exemption, "tenant", "responsible for space cleanup or dwelling removal", [], ["tenant responsible for natural disaster"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.duty, "landlord", "notify and permit tenant searching for valuables", [], [], "after abatement of emergency", "", "", [], ""⟩,
        ⟨.power, "landlord", "require tenant sign release of liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.right, "tenant", "terminate tenancy and abandon dwelling", ["park or dwelling significantly damaged"], [], "within 30 days dwelling accessible", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [⟨.duty, "tenant", "continue paying rent prorated for loss", ["dwelling not destroyed and notice not provided"], [], "from date dwelling accessible", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 8⟩, [⟨.exemption, "tenant", "owe rent while dwelling unit inaccessible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 9⟩, [⟨.definition, "accessible", "not posted unsafe or unlawful to occupy", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 8, some 9]⟩

noncomputable def c_s90_643 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "manufactured dwelling park", "converted to planned community subdivision", [], [], "", "", "pursuant to ORS 92.830 to 92.845", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.effect, "conversion", "does not require park closure or termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.effect, "manufactured dwelling park", "ceases to exist upon tentative plan approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.effect, "ORS 90.645", "applies to park closure resulting from conversion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 5⟩, [⟨.right, "tenant not buying space", "terminate tenancy and move", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "pay tenant as provided in ORS 90.645(1)", ["tenant terminates within statutory period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [⟨.effect, "continued tenancy on lot", "governed by ORS 90.100 to 90.465", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/A", some 7⟩, [⟨.effect, "ORS 90.510 (4) to (7)", "applies to agreement until declarant turnover", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "provide tenant copy of HOA bylaws", [], [], "at least 60 days before meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/B", some 8⟩, [⟨.effect, "ORS 90.530", "applies regarding pets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/C", some 9⟩, [⟨.effect, "ORS 90.545", "applies regarding fixed term extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/D", some 10⟩, [⟨.effect, "ORS 90.600 (1) to (7)", "applies to rent increase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/E", some 11⟩, [⟨.effect, "ORS 90.620", "applies to termination by tenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/F", some 12⟩, [⟨.effect, "ORS 90.630", "applies to termination by landlord", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sale of occupied lot to third party", "good cause for termination without cure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "give 180 days' written termination notice", ["lot sold to someone other than tenant"], [], "at least 180 days before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/G", some 13⟩, [⟨.effect, "ORS 90.632", "applies to termination for physical condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/H", some 14⟩, [⟨.effect, "ORS 90.634", "applies to lien for dwelling unit rent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/I", some 15⟩, [⟨.effect, "ORS 90.680", "applies to sale of manufactured dwelling", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "reject manufactured dwelling buyer as tenant", ["buyer does not buy lot also"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/J", some 16⟩, [⟨.effect, "ORS 90.710", "applies to cause of action for violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/K", some 17⟩, [⟨.effect, "ORS 90.725", "applies to landlord access to rented lot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/L", some 18⟩, [⟨.effect, "ORS 90.730 (2), (3), (4), (7)", "apply to landlord duty to maintain lot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/M", some 19⟩, [⟨.effect, "ORS 90.750", "applies to right to assemble or canvass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/N", some 20⟩, [⟨.effect, "ORS 90.755", "applies to right to speak and post signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/O", some 21⟩, [⟨.effect, "ORS 90.765", "applies to retaliatory conduct by landlord", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/P", some 22⟩, [⟨.effect, "ORS 90.771", "applies to confidentiality of department dispute info", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s90_645 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [⟨.permission, "landlord", "terminate rental agreement with 365 days notice", [], [], "at least 365 days before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x12, "1/a/B/i", some 4⟩, [⟨.duty, "landlord", "pay tenant $6,000 for single-wide dwelling", [], [], "", "$6,000", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B/ii", some 5⟩, [⟨.duty, "landlord", "pay tenant $8,000 for double-wide dwelling", [], [], "", "$8,000", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B/iii", some 6⟩, [⟨.duty, "landlord", "pay tenant $10,000 for triple-wide or larger", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 7⟩, [⟨.power, "Housing and Community Services Department", "establish rule recalculating payment amounts annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 8⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 9⟩, [⟨.permission, "landlord", "terminate agreement with 180 days notice", ["converting park to subdivision"], [], "at least 180 days before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 10⟩, [], true⟩,
    ⟨⟨x12, "2/b/A", some 11⟩, [⟨.exemption, "landlord", "payment under subsection (1)", ["tenant buys space and does not move"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/B", some 12⟩, [⟨.exemption, "landlord", "payment under subsection (1)", ["tenant sells dwelling to space buyer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 13⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 16⟩, [⟨.duty, "landlord", "state closure and conversion to different use", [], [], "", "", "notice under subsection (1) or (2)", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 17⟩, [⟨.duty, "landlord", "designate date of closure", [], [], "", "", "notice under subsection (1) or (2)", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 18⟩, [⟨.duty, "landlord", "include tax notice under ORS 90.650", [], [], "", "", "notice under subsection (1) or (2)", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 19⟩, [⟨.duty, "landlord", "pay tenant full required amount", [], ["subsections (2) and (5)"], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "pay at least half within seven days", [], [], "within 7 days after receiving notice", "", "", [], ""⟩,
        ⟨.duty, "landlord", "pay remaining amount within seven days", [], [], "within 7 days after tenant vacates", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 20⟩, [], true⟩,
    ⟨⟨x12, "5/a", some 21⟩, [⟨.exemption, "landlord", "payment to tenant", [], ["tenant gives 30 to 60 days notice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b", some 22⟩, [], true⟩,
    ⟨⟨x12, "5/b/A", some 23⟩, [⟨.power, "landlord", "condition payment on tenant waiving statutory payments", ["manufactured dwelling is abandoned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b/B", some 24⟩, [⟨.prohibition, "landlord", "charge tenant to store, sell or dispose", ["manufactured dwelling is abandoned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/a", some 26⟩, [⟨.prohibition, "landlord", "charge penalty, fee or unaccrued rent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b", some 27⟩, [⟨.permission, "landlord", "charge rent for occupied period", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "deduct unpaid moneys owed from payment amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 28⟩, [⟨.prohibition, "landlord", "increase rent after giving termination notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 29⟩, [⟨.right, "landlord", "terminate tenancy for nonpayment or cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 30⟩, [⟨.duty, "landlord", "notify tenants within 15 days", ["closure required by eminent domain or agency", "t:within 15 days of notice"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landlord", "give written notice with required content", ["closure required by eminent domain or agency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "10", some 31⟩, [⟨.power, "department", "adopt rules establishing sample notice form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s90_650 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "landlord", "notify tenant of property tax assessment appeal", ["park or portion closed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "Department of Revenue", "adopt rules establishing sample form and explanation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "Housing and Community Services Department", "adopt rules to administer section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s90_655 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "landlord", "mail termination notice copy to department", [], [], "", "", "first class mail; t:at same time", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "landlord", "mail notice copy to nontenant owner or lienholder", [], [], "", "", "first class and certified mail; t:at same time", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x14, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x14, "2", some 5⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 6⟩, [⟨.duty, "landlord", "report number of owners who moved dwellings", [], [], "within 60 days after park closes", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 7⟩, [⟨.duty, "landlord", "report number of owners who abandoned dwellings", [], [], "within 60 days after park closes", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s90_660 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "local government", "enforce park closure law enacted after dates", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "apply local law reducing park tenant rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s90_671 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.permission, "landlord", "terminate rental agreement with 365 days notice", [], [], "at least 365 days before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x16, "1/b/A", some 3⟩, [⟨.permission, "landlord", "terminate rental agreement with 180 days notice", ["acceptable space found", "moving costs paid", "t:at least 180 days before termination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/B", some 4⟩, [⟨.duty, "landlord", "pay moving costs or $3,500", ["terminating with 180 days notice"], [], "", "lesser of moving costs or $3,500", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 5⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 6⟩, [⟨.power, "landlord", "provide greater incentive for earlier termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 7⟩, [⟨.power, "landlord", "contract with tenant for move assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 8⟩, [⟨.power, "Housing and Community Services Department", "adopt rules to administer section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 10⟩, [⟨.prohibition, "landlord", "increase rent to offset required payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 11⟩, [⟨.prohibition, "landlord", "increase rent after giving termination notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 12⟩, [⟨.right, "landlord", "relocate floating home to another space", ["landlord repairs, remodels or modifies space"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 13⟩, [⟨.right, "landlord", "terminate tenancy for nonpayment or cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 14⟩, [⟨.duty, "landlord", "notify tenants within 15 days", ["closure required by eminent domain or agency", "t:within 15 days of notice"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landlord", "give written notice with required content", ["closure required by eminent domain or agency"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s90_675 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "Current market value", "cash amount expected in arm's-length transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "Dispose of the personal property", "throw away or give without consideration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "landlord", "retain property for personal use or benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "Lienholder", "lienholder of abandoned personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x17, "1/d/A", some 5⟩, [⟨.definition, "Of record", "security interest properly recorded DCBS or ODOT", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d/B", some 6⟩, [⟨.definition, "Of record", "security interest properly recorded State Marine Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 7⟩, [⟨.definition, "Personal property", "manufactured dwelling or floating home in facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 8⟩, [⟨.duty, "landlord", "store, sell, or dispose abandoned personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 9⟩, [⟨.effect, "section", "governs property abandoned upon tenancy termination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 10⟩, [⟨.effect, "section", "governs property after unexecuted court order absence", [], [], "seven days continuous absence", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 11⟩, [⟨.effect, "section", "governs property after sheriff restitution possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 12⟩, [⟨.duty, "landlord", "give written notice to tenant", [], [], "prior to storing, selling, or disposing", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 13⟩, [⟨.procedure, "landlord", "deliver notice personally to tenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 14⟩, [], true⟩,
    ⟨⟨x17, "3/b/A", some 15⟩, [⟨.procedure, "landlord", "mail notice to tenant at premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b/B", some 16⟩, [⟨.procedure, "landlord", "mail notice to tenant post-office box", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b/C", some 17⟩, [⟨.procedure, "landlord", "mail notice to tenant forwarding address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 19⟩, [], true⟩,
    ⟨⟨x17, "4/a/A", some 20⟩, [⟨.duty, "landlord", "give notice copy to any lienholder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a/B", some 21⟩, [⟨.duty, "landlord", "give notice copy to county tax collector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a/C", some 22⟩, [⟨.duty, "landlord", "give notice copy to county assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 23⟩, [⟨.procedure, "landlord", "give notice copy personally or by mail", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "serve lienholder by first class and certified", [], [], "", "", "mail service to lienholder", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 24⟩, [], true⟩,
    ⟨⟨x17, "4/c/A", some 25⟩, [⟨.procedure, "landlord", "send notice to lienholder address actually known", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c/B", some 26⟩, [⟨.procedure, "landlord", "send notice to lienholder address of record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c/C", some 27⟩, [⟨.procedure, "landlord", "send notice to lienholder address provided written", [], [], "within preceding five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 28⟩, [], true⟩,
    ⟨⟨x17, "5/a", some 29⟩, [⟨.duty, "landlord", "state personal property is considered abandoned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 30⟩, [⟨.duty, "landlord", "state tenant or lienholder must contact landlord", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/c", some 31⟩, [⟨.duty, "landlord", "state personal property is stored on space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/d", some 32⟩, [⟨.duty, "landlord", "state contact details to arrange removal", [], ["subsection (19)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/e", some 33⟩, [⟨.duty, "landlord", "state property available by appointment", [], ["subsection (19)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/f", some 34⟩, [⟨.duty, "landlord", "state storage charges required prior to release", ["abandoned under subsection (2)(a) or (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/g", some 35⟩, [⟨.duty, "landlord", "state storage charges not required before release", ["abandoned under subsection (2)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/h", some 36⟩, [⟨.duty, "landlord", "state sale or disposal terms; state value", [], [], "", "$8,000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/i", some 37⟩, [⟨.duty, "landlord", "state lienholder right to claim property", [], ["subsection (19)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 38⟩, [⟨.procedure, "landlord", "specified date at least 45 days later", [], [], "", "not less than 45 days", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 39⟩, [], true⟩,
    ⟨⟨x17, "7/a", some 40⟩, [⟨.duty, "landlord", "store abandoned personal property on rented space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 41⟩, [⟨.right, "landlord", "reasonable or actual storage charges and costs", [], [], "", "monthly space rent last payable", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 42⟩, [⟨.duty, "landlord", "make property available for removal by appointment", [], ["subsection (19)"], "30 days following response date", "", "", [], ""⟩,
        ⟨.permission, "landlord", "require payment of storage charges before removal", ["abandoned under subsection (2)(a) or (b)"], ["abandoned under subsection (2)(c)"], "", "", "", [], ""⟩,
        ⟨.effect, "payment acceptance", "does not create or reinstate tenancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 43⟩, [⟨.effect, "personal property", "conclusively presumed abandoned", ["failure to respond or remove"], ["subsections (19) to (22)"], "", "", "", [], ""⟩,
        ⟨.prohibition, "tenant and lienholder given notice", "claim or sell property; lose all rights", [], ["distribution of sale proceeds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10", some 44⟩, [], true⟩,
    ⟨⟨x17, "10/a", some 45⟩, [⟨.permission, "landlord", "sell personal property at public private sale", ["property presumed abandoned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/A", some 46⟩, [⟨.permission, "landlord", "seek transfer of ownership of record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B", some 47⟩, [], true⟩,
    ⟨⟨x17, "10/a/B/i", some 48⟩, [], true⟩,
    ⟨⟨x17, "10/a/B/i/I", some 49⟩, [⟨.duty, "landlord", "state in newspaper notice property is abandoned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/i/II", some 50⟩, [⟨.duty, "landlord", "state tenant's name in newspaper notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/i/III", some 51⟩, [⟨.duty, "landlord", "state address, space number, identification number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/i/IV", some 52⟩, [⟨.duty, "landlord", "state whether private bidding or public auction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/i/V", some 53⟩, [⟨.duty, "landlord", "state whether sealed bids accepted and deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/i/VI", some 54⟩, [⟨.duty, "landlord", "state inspection contact name and telephone number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/ii", some 55⟩, [⟨.duty, "landlord", "give newspaper notice copy tenant and lienholder", [], [], "reasonable time prior to sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/iii", some 56⟩, [⟨.duty, "landlord", "obtain newspaper affidavit of publication", [], [], "one day each of two weeks", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/a/B/iv", some 57⟩, [⟨.duty, "landlord", "obtain written proof county taxes paid authorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "10/b", some 58⟩, [⟨.permission, "landlord", "destroy or dispose of personal property", ["current market value $8,000 or less"], [], "", "$8,000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11/a", some 60⟩, [⟨.duty, "landlord", "conduct sale commercially reasonably consistent with notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "11/b", some 61⟩, [⟨.effect, "personal property", "considered worth $8,000 or less", ["no buyer at sale"], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "destroy or otherwise dispose of personal property", ["no buyer at sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "12", some 62⟩, [], false⟩,
    ⟨⟨x17, "12/a", some 63⟩, [⟨.exemption, "landlord", "not liable for condition to buyer", [], ["intentional misrepresentation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "12/b", some 64⟩, [⟨.exemption, "landlord", "not liable for condition to donee", [], ["intentional misrepresentation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "13/a", some 66⟩, [], true⟩,
    ⟨⟨x17, "13/a/A", some 67⟩, [⟨.permission, "landlord", "deduct reasonable or actual costs from proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "13/a/B", some 68⟩, [⟨.permission, "landlord", "deduct unpaid rent from proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "13/b", some 69⟩, [⟨.duty, "landlord", "remit remaining proceeds to county tax collector", [], [], "", "", "extent of unpaid taxes", [], ""⟩], true⟩,
    ⟨⟨x17, "13/c", some 70⟩, [⟨.duty, "landlord", "remit remaining proceeds to lienholder", [], [], "", "", "extent of unpaid lien balance", [], ""⟩], true⟩,
    ⟨⟨x17, "13/d", some 73⟩, [⟨.duty, "landlord", "remit remaining proceeds and accounting to tenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "13/e", some 74⟩, [⟨.duty, "landlord", "deposit remaining proceeds with county treasurer", ["tenant cannot be found"], [], "", "", "", [], ""⟩,
        ⟨.effect, "deposited proceeds", "revert to county general fund", [], [], "if not claimed within 3 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "14", some 75⟩, [⟨.duty, "tax collector and DOR", "cancel unpaid taxes and assessments", [], ["only under specified circumstances"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "14/a", some 76⟩, [⟨.effect, "tax collector and DOR", "taxes cancelled upon landlord disposal under (10)(b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "14/b", some 77⟩, [⟨.effect, "tax collector and DOR", "taxes cancelled upon no buyer disposal (11)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "14/c/A", some 79⟩, [⟨.effect, "tax collector and DOR", "taxes cancelled if buyer at sale (11)", ["value <= $8,000", "proceeds insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "14/c/B", some 80⟩, [], true⟩,
    ⟨⟨x17, "14/c/C", some 81⟩, [], true⟩,
    ⟨⟨x17, "14/d", some 82⟩, [⟨.effect, "tax collector and DOR", "taxes cancelled if landlord buys and resells", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "14/e", some 83⟩, [⟨.effect, "tax collector and DOR", "taxes cancelled if landlord acquires and resells", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/a", some 85⟩, [], true⟩,
    ⟨⟨x17, "15/a/A", some 86⟩, [⟨.procedure, "landlord", "file initial affidavit or declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/a/A/i", some 87⟩, [⟨.duty, "landlord", "state intent to sell to facility occupant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/a/A/ii", some 88⟩, [⟨.duty, "landlord", "state compliance with subsection requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/a/B", some 89⟩, [], true⟩,
    ⟨⟨x17, "15/a/B/i", some 90⟩, [⟨.duty, "landlord", "state completed arm's-length sale to occupant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/a/B/ii", some 91⟩, [⟨.duty, "landlord", "state sale price, claims, and improvement costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/a/B/iii", some 92⟩, [⟨.duty, "landlord", "state time taken to complete sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/b", some 93⟩, [⟨.duty, "county tax collector", "provide title to property to landlord", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/c", some 94⟩, [], true⟩,
    ⟨⟨x17, "15/c/A", some 95⟩, [⟨.duty, "landlord", "pay remaining proceeds up to unpaid taxes", [], [], "", "", "", [], ""⟩,
        ⟨.right, "landlord", "retain sale proceeds exceeding unpaid taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/c/B", some 96⟩, [⟨.duty, "landlord", "pay county warrant fees to tax collector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/c/C", some 97⟩, [⟨.duty, "buyer", "provide affidavit of intent to occupy facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "15/d", some 98⟩, [⟨.duty, "tax collector or DOR", "cancel unpaid taxes or tax liens", ["compliance with paragraph (c) shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "16", some 99⟩, [⟨.exemption, "landlord", "not responsible for storage loss", [], ["deliberate or negligent act"], "", "", "", [], ""⟩,
        ⟨.penalty, "landlord", "liable for twice actual damages", ["deliberate and malicious violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "17", some 100⟩, [⟨.effect, "compliance in good faith", "constitutes complete defense against loss claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "18", some 101⟩, [], true⟩,
    ⟨⟨x17, "18/a", some 102⟩, [⟨.exemption, "tenant", "relieved of property damage liability; unpaid rent", [], ["deliberate, intentional or grossly negligent"], "", "", "", [], ""⟩,
        ⟨.penalty, "landlord", "liable up to twice actual damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "18/b", some 103⟩, [⟨.right, "aggrieved lienholder", "recover actual damages from landlord", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "award attorney fees under ORS 90.255", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "18/c", some 104⟩, [⟨.right, "aggrieved county tax collector", "recover actual damages from landlord", ["noncompliance part of landlord fraud effort"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "award attorney fees under ORS 90.255", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "19", some 105⟩, [⟨.effect, "tenant provisions", "apply to lienholder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "19/a", some 106⟩, [⟨.permission, "lienholder", "sell or remove dwelling or home", ["foreclosed lien on dwelling or home"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "19/b", some 107⟩, [⟨.permission, "lienholder", "sell or remove dwelling or home", ["rights waived under subsection (24)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "19/c", some 108⟩, [⟨.permission, "lienholder", "sell or remove dwelling or home", ["notice and response periods expired"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/a", some 110⟩, [⟨.duty, "landlord", "enter into written storage agreement", [], ["subsection (21)(d) and (e)", "up to 12 months"], "", "", "", [], ""⟩,
        ⟨.right, "storage agreement", "entitles lienholder to store property; no occupancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/b", some 111⟩, [⟨.effect, "lienholder right", "arises upon failure to remove or sell", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/c", some 112⟩, [⟨.duty, "lienholder", "enter storage agreement within 60 days", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.duty, "landlord", "give copy of proposed storage agreement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "landlord", "include copy with notice of abandoned property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "lienholder", "sign and deliver or mail agreement", [], [], "within 60-day period", "", "", [], ""⟩,
        ⟨.effect, "proposed storage agreement", "conditioned on marina tenant not entering agreement", [], [], "", "", "marina tenancy", [], ""⟩], true⟩,
    ⟨⟨x17, "20/d", some 113⟩, [], true⟩,
    ⟨⟨x17, "20/d/A", some 114⟩, [⟨.duty, "lienholder", "make timely periodic payment of storage charges", [], [], "", "monthly or less frequent", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/d/B", some 115⟩, [⟨.duty, "lienholder", "pay late charge or fee", ["no greater than tenant late charges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/d/C", some 116⟩, [⟨.duty, "lienholder", "maintain property and space under rental agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/d/D", some 117⟩, [⟨.duty, "lienholder", "repair prior defects described in agreement", [], [], "within 90 days", "", "", [], ""⟩,
        ⟨.power, "landlord", "terminate agreement on 14 days written notice", ["lienholder fails to repair defects"], [], "at least 14 days notice", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["violation not corrected within notice period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/e", some 118⟩, [⟨.power, "landlord", "increase storage charge under ORS 90.600", ["facility-wide increase", "no greater than others"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/f", some 119⟩, [⟨.right, "lienholder", "remove or sell property during agreement term", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "condition occupancy approval on payment of charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/g/A", some 121⟩, [⟨.power, "landlord", "terminate agreement on 90 days written notice", [], ["paragraph (d)(D)", "at least 90 days notice"], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["violation not corrected within notice period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/g/B", some 122⟩, [⟨.power, "landlord", "terminate agreement on 30 days written notice", ["subsequent failure to pay storage charge"], [], "at least 30 days notice", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["subsequent violation not corrected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/g/C", some 123⟩, [⟨.power, "lienholder", "terminate storage agreement and remove property", ["paid all storage and other charges"], [], "at least 14 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "20/h", some 124⟩, [⟨.power, "landlord", "sell or dispose of property", [], ["parties agree", "property sold or removed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21", some 125⟩, [⟨.effect, "section", "applies to sole deceased tenant's property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/a", some 126⟩, [⟨.effect, "tenant provisions", "apply to personal representative or designated person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/b", some 127⟩, [], true⟩,
    ⟨⟨x17, "21/b/A", some 128⟩, [⟨.duty, "landlord", "send notice by first class mail", [], [], "", "", "premises", [], ""⟩], true⟩,
    ⟨⟨x17, "21/b/B", some 129⟩, [⟨.duty, "landlord", "deliver or mail notice to representative", ["actually known to landlord"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/c", some 130⟩, [⟨.duty, "landlord", "refer to representative and incorporate subsection (21)", [], [], "", "", "notice under subsection (5)", [], ""⟩], true⟩,
    ⟨⟨x17, "21/d", some 131⟩, [⟨.duty, "landlord", "enter written storage agreement with representative", [], [], "up to 90 days or probate end", "", "", [], ""⟩,
        ⟨.right, "storage agreement", "entitles storing personal property; no occupancy", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "landlord", "enter agreement with lienholder until agreement ends", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/e", some 132⟩, [⟨.effect, "subsection (20)(c)-(e), (g)(C)", "applies to representative or other person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/f", some 133⟩, [⟨.right, "representative or person", "remove or sell property during agreement term", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "condition occupancy approval on payment of charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/g", some 134⟩, [⟨.power, "landlord", "terminate agreement on 30 days written notice", ["representative violates storage agreement"], [], "at least 30 days notice", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["violation not corrected within notice period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "21/h", some 135⟩, [⟨.power, "landlord", "sell or dispose of property", [], ["parties agree", "property sold or removed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/a", some 137⟩, [⟨.duty, "landlord", "enter written storage agreement with tenant", [], ["ORS 90.545 (7) agreement", "up to 12 months", "marina"], "", "", "", [], ""⟩,
        ⟨.right, "storage agreement", "entitles tenant to store property; no occupancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/b", some 138⟩, [⟨.duty, "tenant", "enter storage agreement within 60 days", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.duty, "landlord", "give copy of proposed storage agreement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "landlord", "include copy with notice of abandoned property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "tenant", "sign and deliver or mail agreement", [], [], "within 60-day period", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/c", some 139⟩, [], true⟩,
    ⟨⟨x17, "22/c/A", some 140⟩, [⟨.duty, "tenant", "make timely periodic payment of storage charges", [], [], "", "monthly or less frequent", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/c/B", some 141⟩, [⟨.duty, "tenant", "pay late charge or fee", ["no greater than tenant late charges"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/c/C", some 142⟩, [⟨.duty, "tenant", "maintain property and space under rental agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/c/D", some 143⟩, [⟨.duty, "tenant", "repair prior defects described in agreement", [], ["float of home", "within 90 days"], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "terminate agreement on 14 days written notice", ["tenant fails to repair defects"], [], "at least 14 days notice", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["violation not corrected within notice period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/d", some 144⟩, [⟨.power, "landlord", "increase storage charge under ORS 90.600", ["facility-wide increase", "no greater than others"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/e", some 145⟩, [⟨.right, "tenant", "remove or sell property during agreement term", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "condition occupancy approval on payment of charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/f/A", some 147⟩, [⟨.power, "landlord", "terminate agreement on 90 days written notice", [], ["paragraph (c)(D)", "at least 90 days notice"], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["violation not corrected within notice period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/f/B", some 148⟩, [⟨.power, "landlord", "terminate agreement on 30 days written notice", ["subsequent failure to pay storage charge"], [], "at least 30 days notice", "", "", [], ""⟩,
        ⟨.power, "landlord", "sell or dispose of property", ["subsequent violation not corrected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/f/C", some 149⟩, [⟨.power, "tenant", "terminate storage agreement and remove property", ["paid all storage and other charges"], [], "at least 14 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "22/g", some 150⟩, [⟨.power, "landlord", "sell or dispose of property", [], ["parties otherwise agree"], "after at least 15 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "23", some 151⟩, [⟨.power, "landlord", "sell or dispose of property", ["extreme hazard requiring quick removal"], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "comply with all provisions of section", [], ["exceptions in subsection (23)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "23/a", some 152⟩, [⟨.procedure, "landlord", "contact date must be at least 15 days", [], [], "not less than 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "23/b", some 153⟩, [⟨.procedure, "landlord", "removal date must be at least 7 days", [], [], "not less than 7 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "23/c", some 154⟩, [], true⟩,
    ⟨⟨x17, "23/c/A", some 155⟩, [⟨.duty, "landlord", "dates and deadlines must match subsection (23)", [], [], "", "", "notice", [], ""⟩], true⟩,
    ⟨⟨x17, "23/c/B", some 156⟩, [⟨.duty, "landlord", "state agency determined extreme hazard requiring removal", [], [], "", "", "notice", [], ""⟩], true⟩,
    ⟨⟨x17, "23/c/C", some 157⟩, [⟨.duty, "landlord", "attach agency determination copy to notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "23/d", some 158⟩, [⟨.duty, "landlord or buyer", "promptly remove property from facility", ["property not removed within allowed time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "23/e", some 159⟩, [⟨.exemption, "landlord", "not required to enter storage agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "24/a", some 161⟩, [⟨.power, "landlord", "sell or dispose of abandoned personal property", ["written agreement entered in good faith"], [], "after or within 7 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "24/a/A", some 162⟩, [], true⟩,
    ⟨⟨x17, "24/a/B", some 163⟩, [], true⟩,
    ⟨⟨x17, "24/a/C", some 164⟩, [], true⟩,
    ⟨⟨x17, "24/b", some 165⟩, [⟨.prohibition, "landlord", "require waiver of rights under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "25", some 166⟩, [⟨.prohibition, "landlord", "possess lien under ORS 87.152", [], [], "until property conclusively presumed abandoned", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 60, some 61, some 62, some 63, some 64, some 66, some 67, some 68, some 69, some 70, some 73, some 74, some 75, some 76, some 77, some 79, some 80, some 81, some 82, some 83, some 85, some 86, some 87, some 88, some 89, some 90, some 91, some 92, some 93, some 94, some 95, some 96, some 97, some 98, some 99, some 100, some 101, some 102, some 103, some 104, some 105, some 106, some 107, some 108, some 110, some 111, some 112, some 113, some 114, some 115, some 116, some 117, some 118, some 119, some 121, some 122, some 123, some 124, some 125, some 126, some 127, some 128, some 129, some 130, some 131, some 132, some 133, some 134, some 135, some 137, some 138, some 139, some 140, some 141, some 142, some 143, some 144, some 145, some 147, some 148, some 149, some 150, some 151, some 152, some 153, some 154, some 155, some 156, some 157, some 158, some 159, some 161, some 162, some 163, some 164, some 165, some 166]⟩

noncomputable def c_s90_680 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "consignment", "agreement authorizing landlord to sell tenant's dwelling", [], [], "", "", "facility owned by landlord", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "landlord", "deny right to sell on rented space", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "landlord", "require tenant to remove dwelling solely for sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.prohibition, "landlord", "require consignment as occupancy condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x18, "4/a/A", some 5⟩, [⟨.duty, "landlord", "be licensed under ORS 446.661 to 446.756", ["selling dwelling on consignment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B", some 6⟩, [], true⟩,
    ⟨⟨x18, "4/a/B/i", some 7⟩, [⟨.duty, "landlord and tenant", "specify duration not exceeding 180 days", [], [], "duration <= 180 days", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/ii", some 8⟩, [⟨.duty, "landlord and tenant", "specify estimated dimensions, make, model and identifiers", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/iii", some 9⟩, [⟨.duty, "landlord and tenant", "specify price offered for sale", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/iv", some 10⟩, [⟨.duty, "landlord and tenant", "specify financing permission and earnest money amount", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/v", some 11⟩, [⟨.duty, "landlord and tenant", "specify whether closing through state-licensed escrow", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/vi", some 12⟩, [⟨.duty, "landlord and tenant", "specify all known liens, taxes and charges", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/vii", some 13⟩, [⟨.duty, "landlord and tenant", "specify method of marketing sale to public", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/viii", some 14⟩, [⟨.duty, "landlord and tenant", "specify form and amount of landlord compensation", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/B/ix", some 15⟩, [⟨.duty, "landlord and tenant", "specify application order of gross sale proceeds", [], [], "", "", "consignment contract", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a/C", some 16⟩, [⟨.duty, "landlord", "pay tenant proceeds and provide written accounting", [], [], "within 10 days after sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 17⟩, [⟨.prohibition, "landlord", "exact fee or retain proceeds from sale", [], ["acted as representative under written contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a", some 19⟩, [⟨.prohibition, "landlord", "deny tenant right to place for-sale sign", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord", "regulate size, placement and character of signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b", some 20⟩, [⟨.permission, "tenant", "advertise sale with sign similarly to landlord", ["landlord advertises dwelling within facility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 21⟩, [⟨.prohibition, "landlord", "knowingly make false statements regarding dwelling quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 22⟩, [⟨.permission, "landlord", "sell own dwelling at more favorable terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 23⟩, [], true⟩,
    ⟨⟨x18, "8/a", some 24⟩, [⟨.permission, "landlord", "require written notice prior to dwelling sale", [], ["termination or abandonment occurs"], "not more than 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/b", some 25⟩, [⟨.permission, "landlord", "require written occupancy application prior to sale", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "prospective purchaser", "occupy dwelling prior to acceptance as tenant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/c", some 26⟩, [⟨.permission, "landlord", "require tenant give specified notices to others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/d", some 27⟩, [⟨.permission, "landlord", "require purchaser pay tenant's owed rents/fees", [], ["sale is by lienholder", "prior to acceptance"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a", some 29⟩, [⟨.duty, "landlord", "provide application copy upon purchaser request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a/A", some 30⟩, [⟨.duty, "landlord", "give purchaser policy, agreement, rules and regulations", [], [], "when giving application", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a/B", some 31⟩, [⟨.duty, "landlord", "give purchaser copies of outstanding 90.632 notices", [], [], "when giving application", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a/C", some 32⟩, [⟨.duty, "landlord", "give purchaser list of disrepair or deterioration", [], [], "when giving application", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a/D", some 33⟩, [⟨.duty, "landlord", "give purchaser list of maintenance/compliance failures", [], [], "when giving application", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a/E", some 34⟩, [⟨.duty, "landlord", "give purchaser repair and maintenance statement", [], [], "when giving application", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/b", some 35⟩, [⟨.effect, "statement, agreement, and rules", "need not match selling tenant's terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/c", some 36⟩, [⟨.permission, "landlord", "require purchaser pay reasonable copying charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/d", some 37⟩, [⟨.permission, "landlord", "provide documents in electronic format", ["prospective purchaser agrees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10", some 38⟩, [], true⟩,
    ⟨⟨x18, "10/a", some 39⟩, [⟨.duty, "landlord", "accept or reject purchaser's application", [], [], "within seven days of receipt", "", "", [], ""⟩,
        ⟨.permission, "landlord and prospective purchaser", "agree to longer evaluation time period", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "application decision period", "extended to 10 days", ["tenant did not give 10-day notice"], [], "10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10/b", some 40⟩, [⟨.duty, "landlord", "apply substantially similar screening criteria to purchaser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10/c", some 41⟩, [⟨.prohibition, "landlord", "unreasonably reject prospective purchaser as tenant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "furnish written statement of rejection reasons", [], ["paragraph (d) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10/d", some 42⟩, [⟨.prohibition, "landlord", "disclose consumer report contents to others", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "disclose in writing rejection based on report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11", some 43⟩, [], true⟩,
    ⟨⟨x18, "11/a", some 44⟩, [⟨.effect, "landlord", "waives breach action regarding purchaser approval", ["landlord omitted application or missed deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11/b", some 45⟩, [⟨.permission, "prospective purchaser", "occupy dwelling as tenant under existing terms", ["landlord omitted application or missed deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11/c", some 46⟩, [⟨.power, "landlord", "impose inconsistent terms only with written agreement", ["prospective purchaser becomes new tenant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "12", some 47⟩, [], true⟩,
    ⟨⟨x18, "12/a", some 48⟩, [⟨.prohibition, "landlord", "reject application based on age, size, style", [], [], "", "", "existing dwelling or home on space", [], ""⟩], true⟩,
    ⟨⟨x18, "12/b", some 49⟩, [⟨.prohibition, "landlord", "require removal based on age, size, style", [], [], "", "", "existing dwelling or home on space", [], ""⟩], true⟩,
    ⟨⟨x18, "13", some 50⟩, [⟨.permission, "tenant", "sell dwelling in compliance during notice period", ["received notice under ORS 90.632"], [], "", "", "", [], ""⟩,
        ⟨.duty, "tenant", "provide purchaser copy of outstanding notice", ["prior to sale"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "prospective purchaser", "leave dwelling on space and become tenant", ["tenancy terminated or notice period expired"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "14", some 51⟩, [], true⟩,
    ⟨⟨x18, "14/a", some 52⟩, [⟨.power, "landlord", "require new tenant complete repairs and maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "14/b", some 53⟩, [⟨.power, "landlord", "terminate tenancy giving ORS 90.630/632 notice", ["new tenant fails repairs within 6 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "15", some 54⟩, [], true⟩,
    ⟨⟨x18, "15/a", some 55⟩, [⟨.prohibition, "landlord", "require dwelling interior inspection", [], [], "", "", "condition of acceptance of sale notice", [], ""⟩], true⟩,
    ⟨⟨x18, "15/b", some 56⟩, [⟨.prohibition, "landlord", "require dwelling interior inspection", [], [], "", "", "condition of approval of sale", [], ""⟩], true⟩,
    ⟨⟨x18, "15/c", some 57⟩, [⟨.prohibition, "landlord", "require dwelling interior inspection", [], [], "", "", "condition of approval of new tenancy", [], ""⟩], true⟩,
    ⟨⟨x18, "16", some 58⟩, [⟨.right, "former tenant", "sell dwelling during 90.675 period", [], ["subsection (13)", "i:pays storage and maintains dwelling"], "", "", "", [], ""⟩,
        ⟨.effect, "storage payments or maintenance", "does not create or reinstate tenancy", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "former tenant", "enter premises without landlord's written permission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "17", some 59⟩, [⟨.duty, "selling landlord or tenant", "deliver title to purchaser", [], [], "within 25 business days of sale", "", "", [], ""⟩,
        ⟨.duty, "selling landlord or tenant", "notify county purchaser responsible for property tax", ["sale contract requires future payments"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59]⟩

noncomputable def c_s90_710 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1/a", some 1⟩, [⟨.right, "aggrieved person", "cause of action for damages or $500", [], ["paragraph (b) of this subsection"], "", "damages or $500", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.right, "person", "cause of action for damages or $1,000", ["ORS 90.680 violated >= 3 times"], [], "within 24-month period", "damages or $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 4⟩, [⟨.right, "tenant", "cause of action for damages or $100", [], ["paragraphs (b) and (c)"], "", "damages or $100", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.exemption, "landlord", "no cause of action lies", ["offers compliant written agreement within 10 days"], [], "within 10 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 6⟩, [⟨.exemption, "landlord", "not subject to further tenant liability", ["offers compliant agreement within 10 days"], [], "within 10 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 7⟩, [⟨.effect, "oral rental agreement", "enforceable notwithstanding tenant's refusal to sign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/e", some 8⟩, [⟨.right, "purchaser", "cause of action for damages or $100", [], [], "", "damages or $100", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/e/A", some 9⟩, [], true⟩,
    ⟨⟨x19, "2/e/B", some 10⟩, [], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s90_720 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.right, "prevented tenant", "bring action in court of county", [], [], "", "", "county of alleged infringement", [], ""⟩,
        ⟨.duty, "court", "enjoin enforcement of infringing provision", ["upon favorable adjudication"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s90_725 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "emergency", "immediate serious harm risk or hazard tree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x21, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x21, "1/b", some 4⟩, [⟨.definition, "unreasonable time", "time conflicting with tenant's specific use plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 5⟩, [⟨.definition, "yard maintenance, servicing, grounds keeping", "servicing septics/pumps, weeding, mowing, pruning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 6⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 7⟩, [⟨.power, "landlord or agent", "enter rented space to inspect space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 8⟩, [⟨.power, "landlord or agent", "enter rented space to make repairs/improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 9⟩, [⟨.power, "landlord or agent", "enter rented space to inspect/maintain trees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 10⟩, [⟨.power, "landlord or agent", "enter rented space to supply services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/e", some 11⟩, [⟨.power, "landlord or agent", "enter rented space for agreed maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/f", some 12⟩, [⟨.power, "landlord or agent", "enter rented space to exhibit space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/g", some 13⟩, [⟨.power, "landlord or agent", "enter rented space to install/maintain utility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 14⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 15⟩, [⟨.power, "landlord or agent", "enter without notice to serve notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 16⟩, [⟨.power, "landlord or agent", "enter without consent/notice at any time", ["case of emergency"], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "give tenant actual notice of emergency entry", ["entry made in tenant's absence"], [], "within 24 hours after entry", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 17⟩, [⟨.power, "landlord or agent", "enter upon demand to make requested repairs", ["tenant requests repairs in writing"], [], "expires after 7 days", "", "", [], ""⟩,
        ⟨.duty, "repair person", "show written landlord authorization upon request", ["person entering is not landlord"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 18⟩, [], true⟩,
    ⟨⟨x21, "3/d/A", some 19⟩, [⟨.permission, "landlord and tenant", "agree to entry without notice for maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d/B", some 20⟩, [⟨.power, "tenant", "deny consent to enter for maintenance", ["unreasonable time or unreasonable frequency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/e", some 21⟩, [⟨.duty, "landlord", "give 24 hours' actual notice before entering", [], ["agreement to contrary"], "at least 24 hours prior", "", "", [], ""⟩,
        ⟨.prohibition, "landlord or agent", "enter if tenant denies consent", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "tenant", "assert denial by actual notice prior/at entry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/f", some 22⟩, [⟨.power, "landlord or agent", "enter space solely to inspect tree", ["24 hours' notice", "reasonable time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 23⟩, [⟨.prohibition, "landlord", "abuse right of access or harass tenant", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "tenant", "unreasonably withhold consent to enter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 24⟩, [], true⟩,
    ⟨⟨x21, "5/a", some 25⟩, [⟨.power, "landlord", "access rented space pursuant to court order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 26⟩, [⟨.power, "landlord", "access rented space under ORS 90.410 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/c", some 27⟩, [⟨.power, "landlord", "access rented space under ORS 90.580", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/d", some 28⟩, [⟨.power, "landlord", "access rented space when tenant abandoned premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 29⟩, [⟨.exemption, "landlord", "not liable under statute/ordinance for failed entry", ["required to enter", "good faith effort"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 30⟩, [⟨.exemption, "landlord", "not liable for hazard tree damage/injury", ["arborist report", "good faith entry effort"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 31⟩, [⟨.right, "landlord", "obtain injunctive relief or terminate rental agreement", ["tenant refuses lawful access"], [], "", "", "", [], ""⟩,
        ⟨.right, "landlord", "recover actual damages", ["tenant refuses lawful access"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 32⟩, [⟨.right, "tenant", "obtain injunctive relief or terminate rental agreement", ["unlawful/unreasonable entry or harassment"], [], "", "", "", [], ""⟩,
        ⟨.right, "tenant", "recover damages not less than one month's rent", ["unlawful/unreasonable entry or harassment"], [], "", "minimum 1 month's rent", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s90_727 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.definition, "maintaining a tree", "removing or trimming to eliminate hazard features", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x22, "1/b/A", some 3⟩, [⟨.definition, "removing a tree", "felling and removing tree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/B", some 4⟩, [⟨.definition, "removing a tree", "grinding or removing stump of tree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.duty, "landlord or tenant", "engage licensed landscape construction professional", ["maintaining tree with DBH eight inches or more"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 7⟩, [⟨.duty, "landlord", "maintain hazard tree on rented space", ["landlord knows or should know", "tree not planted by tenant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 8⟩, [⟨.permission, "landlord", "maintain tree on rented space", ["to prevent tree becoming hazard"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 9⟩, [⟨.power, "landlord", "decide whether maintenance is removal or trimming", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/d", some 10⟩, [⟨.exemption, "landlord", "maintain nonhazard tree or for aesthetic purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 11⟩, [], true⟩,
    ⟨⟨x22, "4/a", some 12⟩, [⟨.duty, "landlord", "provide reasonable notice to inspect tree", [], [], "before entering tenant's space", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 13⟩, [⟨.duty, "landlord", "provide reasonable written notice to maintain tree", [], [], "before entering tenant's space", "", "", [], ""⟩,
        ⟨.duty, "landlord", "provide reasonable opportunity for tenant maintenance", [], ["necessary to avoid imminent serious harm"], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "specify any tree intended for removal", [], [], "", "", "in written notice", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 14⟩, [⟨.duty, "tenant", "maintain trees on rented space at expense", [], ["subsection (3) of this section"], "", "", "", [], ""⟩,
        ⟨.permission, "tenant", "retain licensed certified arborist to inspect tree", [], [], "", "", "at tenant's expense", [], ""⟩], true⟩,
    ⟨⟨x22, "5/a", some 15⟩, [⟨.right, "tenant", "require landlord to maintain tree", ["arborist determines hazard", "landlord responsible under (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 16⟩, [⟨.permission, "tenant", "maintain tree at tenant's expense", ["arborist determines hazard", "reasonable written notice and report given"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 17⟩, [⟨.permission, "dwelling owner", "remove or trim tree at own expense", ["necessary to remove dwelling", "written notice to landlord"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s90_729 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "landlord", "require tenant to move floating home", [], [], "", "", "safety and convenience reasons", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x23, "2", some 4⟩, [⟨.duty, "landlord", "give written notice specifying required move details", [], [], "before requiring tenant to move", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 5⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 6⟩, [⟨.procedure, "landlord", "give notice at least 48 hours before", ["necessary to prevent serious imminent harm"], [], "at least 48 hours before move", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 7⟩, [⟨.procedure, "landlord", "give notice thirty days before move", ["in all other cases"], [], "30 days before move", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 8⟩, [], true⟩,
    ⟨⟨x23, "4/a", some 9⟩, [⟨.duty, "landlord", "move floating home to another marina space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 10⟩, [⟨.duty, "landlord", "return floating home to original space", [], [], "at end of relocation period", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 11⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 12⟩, [⟨.duty, "landlord", "pay costs to prepare home for move", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 13⟩, [⟨.duty, "landlord", "pay costs to move floating home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/c", some 14⟩, [⟨.duty, "landlord", "pay costs to prepare home for temporary location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/d", some 15⟩, [⟨.duty, "landlord", "pay actual damages for decrease in value", ["relocation lasts over 30 days"], ["weather or water conditions unsafe"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/e", some 16⟩, [⟨.duty, "landlord", "pay costs to return home to original location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/f", some 17⟩, [⟨.duty, "landlord", "pay costs to repair damage or replace property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 18⟩, [⟨.duty, "landlord", "make payments due under subsection (5)", [], [], "within 30 days cost incurred", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 19⟩, [⟨.power, "landlord", "give notice to terminate tenancy under ORS 90.630", ["tenant prohibits moving floating home"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8", some 20⟩, [⟨.right, "tenant", "damages of greater of rent or double damages", ["landlord fails to comply with section"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s90_730 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.definition, "facility common areas", "areas under landlord control for general use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "landlord", "maintain rented, vacant spaces and common areas", [], [], "at all times during tenancy", "", "", [], ""⟩,
        ⟨.exemption, "landlord", "no duty to maintain dwelling or home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [], true⟩,
    ⟨⟨x24, "3/a", some 3⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks approved sewage disposal system"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b", some 4⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks required approved drainage system"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/c", some 5⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks approved safe drinking water supply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/d", some 6⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks approved sufficient electrical supply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/e", some 7⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks approved gas supply under agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/f", some 8⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks clean, safe, vermin-free grounds"], [], "at commencement of rental agreement", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/g", some 9⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks safe dwelling-supporting surface"], ["normal settling of land"], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "maintain surface or ground to support dwelling", ["landlord knows or should know unsafe condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/h", some 10⟩, [⟨.effect, "rented space", "considered unhabitable", ["substantially lacks completed approved space improvements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 11⟩, [⟨.effect, "rented space", "considered unhabitable", ["landlord does not maintain hazard tree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 12⟩, [⟨.effect, "vacant space in facility", "considered unhabitable", ["substantially lacks fire or injury safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 13⟩, [], true⟩,
    ⟨⟨x24, "6/a", some 14⟩, [⟨.effect, "facility common area", "considered unhabitable", ["substantially lacks clean, safe, vermin-free grounds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/b", some 15⟩, [⟨.effect, "facility common area", "considered unhabitable", ["substantially lacks safety from fire hazards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/c", some 16⟩, [⟨.effect, "facility common area", "considered unhabitable", ["substantially lacks trees, shrubbery, grass safely maintained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/d", some 17⟩, [⟨.effect, "facility common area", "considered unhabitable", ["substantially lacks approved water, sewage, drainage systems"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/e", some 18⟩, [⟨.effect, "facility common area", "considered unhabitable", ["substantially lacks adequate garbage receptacles"], ["otherwise provided by ordinance or agreement"], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "provide, maintain serviceable receptacles and arrange removal", [], ["otherwise provided by ordinance or agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 19⟩, [⟨.permission, "landlord and tenant", "agree tenant performs repairs, maintenance, remodeling", ["good faith", "duties undiminished", "consideration stated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7/a", some 20⟩, [], true⟩,
    ⟨⟨x24, "7/b", some 21⟩, [], true⟩,
    ⟨⟨x24, "7/c", some 22⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s90_732 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "landlord of a facility", "register annually in writing with department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "charge registration fee of $100 or $50", [], [], "", "$100 over 20 spaces; $50 otherwise", "", [], ""⟩,
        ⟨.duty, "landlord", "file registration and pay fee for each facility", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "landlord", "registration shall consist of required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x25, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x25, "2", some 6⟩, [⟨.duty, "landlord of new facility", "register with department", [], [], "within 60 days after opening", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 7⟩, [⟨.duty, "Housing and Community Services Department", "send written reminder notice to registered landlords", [], [], "before due date for new registration", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "confirm receipt of registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 8⟩, [⟨.power, "Housing and Community Services Department", "provide for electronic registration and confirmation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 9⟩, [⟨.appropriation, "Housing and Community Services Department", "deposit registration fees in specified account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s90_734 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "managing person for facility", "complete four hours of continuing education biennially", [], [], "", "4 hours every 2 years", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "person completing continuing education", "be manager or owner living in facility", ["manager or owner lives in facility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "person completing continuing education", "be nonresident manager or facility owner", ["no manager or owner lives in facility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.permission, "manager or owner", "satisfy requirement for multiple facilities without residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 4⟩, [⟨.duty, "new facility manager or owner", "complete continuing education requirement", ["lacks certificate", "next class or within 75 days"], [], "within 75 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 5⟩, [⟨.duty, "Housing and Community Services Department", "ensure continuing education classes meet requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/a", some 6⟩, [⟨.duty, "Housing and Community Services Department", "ensure classes offered at least semiannually", [], [], "", "at least once every 6 months", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 7⟩, [⟨.duty, "Housing and Community Services Department", "ensure classes offered by approved trade association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 8⟩, [⟨.duty, "Housing and Community Services Department", "ensure at least half of instruction covers law", [], [], "", "at least one-half", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/d", some 9⟩, [⟨.duty, "Housing and Community Services Department", "ensure certificate of completion provided to attendees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/e", some 10⟩, [⟨.duty, "Housing and Community Services Department", "ensure specified attendance information is provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/e/A", some 11⟩, [], true⟩,
    ⟨⟨x26, "3/e/B", some 12⟩, [], true⟩,
    ⟨⟨x26, "3/e/C", some 13⟩, [], true⟩,
    ⟨⟨x26, "3/e/D", some 14⟩, [], true⟩,
    ⟨⟨x26, "3/e/E", some 15⟩, [], true⟩,
    ⟨⟨x26, "4", some 16⟩, [⟨.exemption, "department, trade association or instructor", "not responsible for conduct of class attendees", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "department, trade association or instructor", "=; no cause of action created", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 17⟩, [⟨.duty, "owner of a facility", "ensure compliance with continuing education requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 18⟩, [⟨.duty, "Housing and Community Services Department", "send annual written reminder notice to facility", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s90_736 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Housing and Community Services Department", "assess civil penalty against landlord or owner", ["failure to comply with 90.732 or 90.734"], [], "", "up to $1,000", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "assess civil penalty according to penalty schedule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "consider good faith efforts in assessing penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.appropriation, "Housing and Community Services Department", "deposit assessed civil penalty in specified account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.power, "Housing and Community Services Department", "file penalty order as lien against facility", ["penalty unpaid after 90 days"], [], "on or before 90 days after final", "", "", [], ""⟩,
        ⟨.effect, "recorded order", "has effect provided in ORS 205.125 and 205.126", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s90_738 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "adopt rules enforcing ORS 90.732 and 90.734", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "include rule establishing schedule of civil penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Housing and Community Services Department", "appoint advisory committee to advise and assist", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Housing and Community Services Department", "include landlord and tenant representatives on committee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s90_740 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "tenant", "install dwelling, home and accessory structures lawfully", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "tenant", "dispose waste in clean, safe, legal manner", [], ["as provided by rental agreement"], "", "", "", [], ""⟩,
        ⟨.prohibition, "tenant", "dispose infectious waste in unauthorized garbage receptacles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "tenant", "behave and require permitted guests to behave lawfully", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [], true⟩,
    ⟨⟨x29, "4/a", some 4⟩, [⟨.duty, "tenant", "use rented space and common areas reasonably", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 5⟩, [⟨.duty, "tenant", "keep rented space free from debris, vermin", [], ["as provided by rental agreement"], "", "", "", [], ""⟩,
        ⟨.duty, "tenant", "cooperate reasonably in assisting landlord remedy problem", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c", some 6⟩, [⟨.duty, "tenant", "keep dwelling, home, rented space fire safe", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/d", some 7⟩, [⟨.duty, "tenant", "install and maintain approved smoke alarm", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/e", some 8⟩, [⟨.duty, "tenant", "install, maintain and connect roof storm drains", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/f", some 9⟩, [⟨.duty, "tenant", "use and maintain utility connections reasonably", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/g", some 10⟩, [⟨.prohibition, "tenant", "destroy, deface or damage facility property", [], ["tenant's own dwelling", "rental agreement terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/h", some 11⟩, [⟨.duty, "tenant", "maintain, water, mow or prune vegetation", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/i", some 12⟩, [⟨.duty, "tenant", "maintain and water trees and remove branches", [], ["hazard trees under 90.727", "rental agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/j", some 13⟩, [⟨.duty, "tenant", "behave without disturbing neighbors' peaceful enjoyment", [], ["as provided by rental agreement"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s90_750 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.prohibition, "bylaw, rental agreement, regulation or rule", "infringe upon right to assemble peaceably", [], [], "", "", "facility common or recreational areas", [], ""⟩,
        ⟨.effect, "reasonable times", "include daily hours between 8 a.m., 10 p.m.", [], [], "", "8 a.m. to 10 p.m.", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.prohibition, "bylaw, rental agreement, regulation or rule", "infringe upon right to communicate or assemble", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord of a facility", "enforce reasonable rules regarding place and scheduling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.prohibition, "bylaw, rental agreement, regulation or rule", "prohibit space renter from canvassing other persons", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "canvassing", "door-to-door contact, requests, distributions, or announcements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.exemption, "landlord", "not required to permit solicitation of money", [], ["member collecting delinquent association dues"], "", "", "", [], ""⟩,
        ⟨.right, "tenants' association member", "personally collect delinquent dues from existing member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.exemption, "landlord", "not required to permit ignoring noncanvassing request", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s90_755 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.prohibition, "bylaw, rental agreement, regulation or rule", "infringe upon right to invite public speakers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landlord of a facility", "enforce reasonable rules regarding speakers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "landlord of a facility", "allow tenant to place political signs", [], [], "", "", "on dwelling, home or rented space", [], ""⟩,
        ⟨.power, "landlord of a facility", "regulate sign size and display duration reasonably", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s90_765 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.prohibition, "landlord", "retaliate against tenant by prohibited acts", ["tenant engaged in protected activities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x32, "2", some 5⟩, [⟨.right, "tenant", "remedies under ORS 90.710 (1)", ["landlord violates subsection (1)"], [], "", "", "", [], ""⟩,
        ⟨.right, "tenant", "defense in retaliatory action for possession", ["landlord violates subsection (1)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s90_767 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "disputing parties", "participate in mandatory mediation", ["any party initiates mediation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "landlord", "establish dispute mediation policy", [], [], "", "", "ORS 90.505 to 90.850 tenancy", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x33, "2", some 4⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 5⟩, [⟨.duty, "landlord", "include initiation process in mediation policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 6⟩, [⟨.duty, "landlord", "include mediation referral contacts in policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/c", some 7⟩, [⟨.duty, "landlord", "substantially explain mediation requirements in policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 8⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 9⟩, [⟨.permission, "landlord or tenant", "initiate mediation by contacting department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 10⟩, [⟨.prohibition, "mediator", "resolve matters except by party agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 11⟩, [⟨.duty, "mediator", "hold communications strictly confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/d", some 12⟩, [], true⟩,
    ⟨⟨x33, "3/d/A", some 13⟩, [⟨.permission, "landlord or tenant", "initiate mediation of landlord-tenant disputes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/d/B", some 14⟩, [⟨.permission, "landlord", "initiate mediation of tenant-tenant disputes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/e", some 15⟩, [⟨.duty, "mediator", "allow designated representative with binding authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/f", some 16⟩, [⟨.duty, "mediator", "comply with department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 17⟩, [⟨.duty, "parties", "schedule, attend, participate and cooperate", [], [], "schedule within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 18⟩, [], true⟩,
    ⟨⟨x33, "5/a", some 19⟩, [⟨.effect, "statute of limitations", "tolled during ongoing mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/b", some 20⟩, [⟨.prohibition, "party", "file action related to dispute", [], [], "while mediation ongoing", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/c/A", some 22⟩, [⟨.duty, "tenant", "continue paying rent to landlord", [], [], "while mediation ongoing", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/c/B", some 23⟩, [⟨.effect, "landlord receiving rent", "not acceptance under ORS 90.412 (2)", ["refunded within 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 24⟩, [], true⟩,
    ⟨⟨x33, "6/a", some 25⟩, [⟨.prohibition, "party", "initiate mediation for facility closures", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b", some 26⟩, [⟨.prohibition, "party", "initiate mediation for facility sales", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/c", some 27⟩, [⟨.prohibition, "party", "initiate mediation for rent increases", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/d", some 28⟩, [⟨.prohibition, "party", "initiate mediation for rent owed", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/e", some 29⟩, [⟨.prohibition, "party", "initiate mediation for termination notice violations", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/f", some 30⟩, [⟨.prohibition, "party", "initiate mediation for unauthorized person notices", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/g", some 31⟩, [⟨.prohibition, "party", "initiate mediation for domestic abuse disputes", [], ["initiated by victim"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/h", some 32⟩, [⟨.prohibition, "party", "initiate mediation after tenancy termination", [], ["mediation policy or all agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7", some 33⟩, [], true⟩,
    ⟨⟨x33, "7/a", some 34⟩, [⟨.exemption, "party", "need not reach agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/b", some 35⟩, [⟨.exemption, "party", "need not participate beyond one session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/c", some 36⟩, [⟨.exemption, "party", "need not waive rights or remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "8", some 37⟩, [⟨.duty, "mediator", "notify department whether dispute resolved", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "mediator", "provide department contents of resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "9", some 38⟩, [⟨.power, "landlord", "unilaterally amend agreement to comply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "10", some 39⟩, [], true⟩,
    ⟨⟨x33, "10/a", some 40⟩, [⟨.right, "party", "defense to dispute claim", ["other party mediates in bad faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "10/b", some 41⟩, [⟨.right, "party", "damages of one month's rent", ["other party mediates in bad faith"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41]⟩

noncomputable def c_s90_769 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "facility", "establish informal dispute resolution procedure", [], [], "address issue within 30 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s90_771 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "Housing and Community Services Department", "establish confidentiality procedures for dispute information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.duty, "Housing and Community Services Department", "keep identity of parties confidential", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.duty, "Housing and Community Services Department", "keep dispute information confidential", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.duty, "Housing and Community Services Department", "keep investigation information confidential", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 5⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 6⟩, [⟨.power, "Housing and Community Services Department", "disclose confidential information to state agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 7⟩, [⟨.power, "Housing and Community Services Department", "disclose information if provider consents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 8⟩, [⟨.power, "Housing and Community Services Department", "compile and disclose non-identifying dispute statistics", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s90_775 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "Housing and Community Services Department", "adopt rules to carry out ORS 90.771", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s90_800 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "encourage affordable facility living options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.purpose, "State of Oregon", "encourage tenant participation in park purchases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "strengthen private housing market through participation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s90_840 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Director of Housing and Community Services", "lend available funds for ORS 456.581 (2)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "borrower", "repay advanced funds as determined", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "Director of Housing and Community Services", "spend park account funds for personnel", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s90_842 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "facility owner", "give written notice of selling interest", [], [], "before marketing or considering offer", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.duty, "facility owner", "give notice to all tenants", [], ["tenants committee under paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.duty, "facility owner", "give notice to existing tenants committee", ["met within prior 12 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 4⟩, [⟨.duty, "facility owner", "give notice to department", [], [], "", "", "manner prescribed by rule", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 5⟩, [], true⟩,
    ⟨⟨x39, "4/a", some 6⟩, [⟨.duty, "facility owner", "include statement of considering sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/b", some 7⟩, [⟨.duty, "facility owner", "include statement of purchase opportunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/c", some 8⟩, [⟨.duty, "facility owner", "state 15-day committee formation requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/c/A", some 9⟩, [⟨.duty, "facility owner", "state notice requirement of purchase interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/c/B", some 10⟩, [⟨.duty, "facility owner", "state requirement of committee representative info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/d", some 11⟩, [⟨.duty, "facility owner", "state representative may request financial information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/e", some 12⟩, [⟨.duty, "facility owner", "state department information availability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s90_844 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "tenants", "notify owner in writing", ["tenants choose to compete", "t:within 15 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "tenants", "state interest in competing to purchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.duty, "tenants", "state formation of single tenants committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.duty, "tenants", "provide contact info of committee representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 4⟩, [⟨.right, "tenants committee representative", "request customary financial information in writing", [], [], "during 15-day period", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 5⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 6⟩, [⟨.duty, "facility owner", "provide asking price", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 7⟩, [⟨.duty, "facility owner", "provide prior calendar year total income", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/c", some 8⟩, [⟨.duty, "facility owner", "provide prior calendar year operating expenses", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/d", some 9⟩, [⟨.duty, "facility owner", "provide prior calendar year utility costs", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/e", some 10⟩, [⟨.duty, "facility owner", "provide most recent insurance costs", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/f", some 11⟩, [⟨.duty, "facility owner", "provide number of owner-owned homes", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/g", some 12⟩, [⟨.duty, "facility owner", "provide number of vacant spaces", [], [], "within 14 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 13⟩, [], true⟩,
    ⟨⟨x40, "4/a", some 14⟩, [⟨.power, "facility owner", "designate financial information as confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/b", some 15⟩, [⟨.power, "facility owner", "establish list of authorized information recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/b/A", some 16⟩, [], true⟩,
    ⟨⟨x40, "4/b/B", some 17⟩, [], true⟩,
    ⟨⟨x40, "4/b/C", some 18⟩, [], true⟩,
    ⟨⟨x40, "4/c", some 19⟩, [], true⟩,
    ⟨⟨x40, "4/c/A", some 20⟩, [⟨.power, "facility owner", "require signed confidentiality agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/c/B", some 21⟩, [⟨.power, "facility owner", "prohibit copying of confidential information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/c/C", some 22⟩, [⟨.power, "facility owner", "require return of confidential information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 23⟩, [], true⟩,
    ⟨⟨x40, "5/a", some 26⟩, [⟨.duty, "tenants committee", "form or associate with corporate entity", ["continuing competition", "t:within 45 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/b", some 27⟩, [⟨.duty, "tenants committee", "submit written purchase offer and capacity", ["continuing competition", "t:within 45 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6/a", some 29⟩, [⟨.power, "facility owner", "accept, reject or counteroffer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6/b", some 30⟩, [⟨.duty, "parties", "specify price and terms in agreement", ["agreement reached"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6/c", some 31⟩, [⟨.exemption, "facility owner", "not obligated to take further action", ["tenants default or fail agreement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 26, some 27, some 29, some 30, some 31]⟩

noncomputable def c_s90_846 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "parties", "act in commercially reasonable good faith", [], [], "", "", "ORS 90.842 to 90.850 process", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "facility owner", "give notice and comply before sale", [], ["ORS 90.848"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.effect, "minor notice or disclosure error", "does not prevent sale or liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.power, "facility owner", "negotiate with other potential purchasers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 4⟩, [], true⟩,
    ⟨⟨x41, "5/a", some 5⟩, [⟨.right, "tenants", "obtain injunction preventing transfer", ["substantial noncompliance", "no affidavit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5/b", some 6⟩, [⟨.right, "tenants", "recover 10 percent of sale price", ["owner substantial noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "6", some 7⟩, [⟨.effect, "Department of Justice", "judgment creditor for 50 percent award", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "prevailing party", "judgment creditor for 50 percent award", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Justice", "deposit net award into Parks Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "7", some 8⟩, [⟨.duty, "prevailing party", "notify Department of Justice of award", [], [], "within 7 days of judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "8", some 9⟩, [⟨.right, "facility owner", "recover actual damages for confidentiality breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "9", some 10⟩, [⟨.duty, "Housing and Community Services Department", "prepare purchasing information for tenants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s90_848 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.exemption, "intestate heirs", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.exemption, "gift or devise transfers", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.exemption, "corporate affiliate transfers", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/d", some 4⟩, [⟨.exemption, "partnership transfers", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/e", some 5⟩, [⟨.exemption, "limited liability company transfers", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/f", some 6⟩, [⟨.exemption, "financing conveyances", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/g", some 7⟩, [⟨.exemption, "foreclosure conveyances", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/h", some 8⟩, [⟨.exemption, "co-owner transfers", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/i", some 9⟩, [⟨.exemption, "like-kind exchanges", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/j", some 10⟩, [⟨.exemption, "eminent domain purchases", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/k", some 11⟩, [⟨.exemption, "charitable trust transfers", "exempt from facility transfer requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 12⟩, [⟨.definition, "affiliate", "shareholder or related controlled entity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s90_849 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.duty, "facility owner", "give notice of vacant spaces", [], [], "upon conveyance of facility", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.duty, "facility owner", "give notice of final sale price", [], [], "upon conveyance of facility", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c", some 3⟩, [⟨.duty, "facility owner", "give notice of conveyance date", [], [], "upon conveyance of facility", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d", some 4⟩, [⟨.duty, "facility owner", "give notice of new owner info", [], [], "upon conveyance of facility", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 5⟩, [⟨.power, "Housing and Community Services Department", "publish notice info and deliver copies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s90_850 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [⟨.power, "facility owner", "record compliance affidavit for sale offer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [⟨.power, "facility owner", "record compliance affidavit for received offer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c", some 3⟩, [⟨.power, "facility owner", "record affidavit denying tenant contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/d", some 4⟩, [⟨.power, "facility owner", "record affidavit of statutory exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 5⟩, [], true⟩,
    ⟨⟨x44, "2/a", some 6⟩, [⟨.right, "party acquiring interest", "rely absolutely on recorded affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/b", some 7⟩, [⟨.right, "title company or attorney", "rely absolutely on recorded affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 8⟩, [⟨.purpose, "Legislative Assembly", "preserve marketability of facility titles", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s90_860 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], true⟩,
    ⟨⟨x45, "1", some 0⟩, [⟨.definition, "Buyer", "meaning given in ORS 72.1030", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.definition, "Facility", "meaning given in ORS 90.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.definition, "Landlord", "meaning given in ORS 90.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 3⟩, [⟨.definition, "Manufactured dwelling", "meaning given in ORS 90.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "5", some 4⟩, [⟨.definition, "Purchase money security interest", "meaning given in ORS 79.1070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "6", some 5⟩, [⟨.definition, "Secured party", "meaning given in ORS 79.1050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "7", some 6⟩, [⟨.definition, "Seller", "meaning given in ORS 72.1030", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s90_865 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], true⟩,
    ⟨⟨x46, "1", some 0⟩, [⟨.duty, "manufactured dwelling seller", "provide notice under ORS 90.870", ["seller pays portion of rent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.duty, "manufactured dwelling seller", "provide notice under ORS 90.870", ["seller arranges financing paying rent"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s90_870 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.duty, "manufactured dwelling seller", "give certified mail notice of rent", [], [], "prior to delivery of dwelling", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.duty, "manufactured dwelling seller", "state amount and duration of rent", [], [], "prior to delivery of dwelling", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 3⟩, [], true⟩,
    ⟨⟨x47, "2/a", some 4⟩, [⟨.duty, "manufactured dwelling seller", "give notice to buyer", [], [], "prior to delivery of dwelling", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/b", some 5⟩, [⟨.duty, "manufactured dwelling seller", "give notice to landlord", [], [], "prior to delivery of dwelling", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/c", some 6⟩, [⟨.duty, "manufactured dwelling seller", "give notice to secured party", [], [], "prior to delivery of dwelling", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s90_875 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.right, "buyer, landlord or secured party", "recover actual damages or $200", ["lack of notice and loss"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s90_580, c_s90_582, c_s90_584, c_s90_600, c_s90_605, c_s90_610, c_s90_620, c_s90_630, c_s90_632, c_s90_634, c_s90_640, c_s90_643, c_s90_645, c_s90_650, c_s90_655, c_s90_660, c_s90_671, c_s90_675, c_s90_680, c_s90_710, c_s90_720, c_s90_725, c_s90_727, c_s90_729, c_s90_730, c_s90_732, c_s90_734, c_s90_736, c_s90_738, c_s90_740, c_s90_750, c_s90_755, c_s90_765, c_s90_767, c_s90_769, c_s90_771, c_s90_775, c_s90_800, c_s90_840, c_s90_842, c_s90_844, c_s90_846, c_s90_848, c_s90_849, c_s90_850, c_s90_860, c_s90_865, c_s90_870, c_s90_875]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s90_580, c_s90_582, c_s90_584, c_s90_600, c_s90_605, c_s90_610, c_s90_620, c_s90_630, c_s90_632, c_s90_634, c_s90_640, c_s90_643, c_s90_645, c_s90_650, c_s90_655, c_s90_660, c_s90_671, c_s90_675].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s90_680, c_s90_710, c_s90_720, c_s90_725, c_s90_727, c_s90_729, c_s90_730, c_s90_732, c_s90_734, c_s90_736, c_s90_738, c_s90_740, c_s90_750, c_s90_755, c_s90_765, c_s90_767, c_s90_769, c_s90_771, c_s90_775, c_s90_800, c_s90_840, c_s90_842, c_s90_844].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s90_846, c_s90_848, c_s90_849, c_s90_850, c_s90_860, c_s90_865, c_s90_870, c_s90_875].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T90.N1
