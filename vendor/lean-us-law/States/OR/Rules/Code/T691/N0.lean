import UsLaw.Kernel.Norm
import States.OR.Code.T691.S0

namespace States.OR.Rules.Code.T691.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T691.«s691.405»
noncomputable abbrev x1 : Sec := States.OR.Code.T691.«s691.415»
noncomputable abbrev x2 : Sec := States.OR.Code.T691.«s691.435»
noncomputable abbrev x3 : Sec := States.OR.Code.T691.«s691.445»
noncomputable abbrev x4 : Sec := States.OR.Code.T691.«s691.465»
noncomputable abbrev x5 : Sec := States.OR.Code.T691.«s691.475»
noncomputable abbrev x6 : Sec := States.OR.Code.T691.«s691.477»
noncomputable abbrev x7 : Sec := States.OR.Code.T691.«s691.485»

noncomputable def c_s691_405 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Dietetics practice", "integration and application of nutrition sciences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x0, "2", some 5⟩, [⟨.definition, "Licensed dietitian", "dietitian licensed under ORS 691.435", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s691_415 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "unlicensed person", "practice using L.D. or Licensed Dietitian", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s691_435 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "issue dietitian license", ["files application", "pays fees", "meets qualifications"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "issue dietitian license", ["pays fees under ORS 676.576"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.duty, "Health Licensing Office", "issue dietitian license", ["degree in human nutrition or dietetics"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.duty, "Health Licensing Office", "issue dietitian license", ["completed 900 hours dietetic experience"], [], "", "900 hours", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 5⟩, [⟨.duty, "Health Licensing Office", "issue dietitian license", ["passed examination prescribed by office"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s691_445 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Health Licensing Office", "waive examination and grant license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "grant dietitian license", ["files application", "pays fees", "credentialed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Health Licensing Office", "grant dietitian license", ["pays fees under ORS 676.576"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.duty, "Health Licensing Office", "grant dietitian license", ["current registration with approved credentialing body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.duty, "Health Licensing Office", "grant dietitian license", ["current license in other US jurisdiction"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s691_465 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "licensee", "submit completed renewal application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "licensee", "submit renewal fee under ORS 676.576", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "licensee", "submit evidence of completed continuing education", [], [], "on or before expiration date", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s691_475 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Health Licensing Office", "adopt rules to administer statutes", [], [], "", "", "in consultation with board", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Health Licensing Office", "issue, deny, revoke, suspend, renew licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Health Licensing Office", "determine qualifications, education and fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "Health Licensing Office", "determine reciprocity and equivalency requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "Health Licensing Office", "establish code of professional responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "Health Licensing Office", "develop, approve or recognize examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.power, "Health Licensing Office", "provide for waivers of examinations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s691_477 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Health Licensing Office", "impose discipline under ORS 676.612", [], [], "", "", "manner in ORS chapter 183", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s691_485 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.establishment, "Governor", "appoints Board of Licensed Dietitians", [], [], "", "7 members", "Health Licensing Office", [], ""⟩,
        ⟨.duty, "board member", "be resident of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint two public members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint one clinical nutrition physician", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "Governor", "appoint four licensed dietitians", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 4⟩, [⟨.effect, "term of office", "four years; serves at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.right, "member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person", "wait four years after two terms", [], [], "after two consecutive full terms", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancies for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "member", "hold office until successor qualifies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.right, "members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "office", "provide higher compensation rate by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [⟨.duty, "board", "meet at least once per year", [], [], "at least once per year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s691_405, c_s691_415, c_s691_435, c_s691_445, c_s691_465, c_s691_475, c_s691_477, c_s691_485]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s691_405, c_s691_415, c_s691_435, c_s691_445, c_s691_465, c_s691_475, c_s691_477, c_s691_485].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T691.N0
