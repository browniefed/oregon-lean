import UsLaw.Kernel.Norm
import States.OR.Code.T700.S0

namespace States.OR.Rules.Code.T700.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T700.«s700.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T700.«s700.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T700.«s700.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T700.«s700.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T700.«s700.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T700.«s700.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T700.«s700.053»
noncomputable abbrev x7 : Sec := States.OR.Code.T700.«s700.056»
noncomputable abbrev x8 : Sec := States.OR.Code.T700.«s700.062»
noncomputable abbrev x9 : Sec := States.OR.Code.T700.«s700.111»
noncomputable abbrev x10 : Sec := States.OR.Code.T700.«s700.210»
noncomputable abbrev x11 : Sec := States.OR.Code.T700.«s700.220»
noncomputable abbrev x12 : Sec := States.OR.Code.T700.«s700.230»
noncomputable abbrev x13 : Sec := States.OR.Code.T700.«s700.240»
noncomputable abbrev x14 : Sec := States.OR.Code.T700.«s700.995»

noncomputable def c_s700_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "legislative authority", "protect public by regulating environmental health practice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s700_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Board", "Environmental Health Registration Board in Health Licensing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Certified professional soil scientist", "person registered with ARCPACS in good standing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Environmental health", "applying science principles to improve environment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "Environmental health specialist", "qualified person performing environmental health duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "Environmental health specialist trainee", "person engaged in meeting specialist requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "Registrant", "person registered with office under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "Registration", "written authorization to perform environmental health duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "Trainee registration", "written authorization to perform trainee duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "Waste water specialist", "qualified person performing waste water duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "Waste water specialist trainee", "person engaged in meeting specialist requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s700_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person without registration", "use title indicating specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "person without registration", "perform duties of specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.prohibition, "person without registration", "append REHS or title after name", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s700_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "academic teacher or researcher", "ORS 700.020 (2) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.exemption, "engineer", "ORS 700.020 (2) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.exemption, "public health officer", "ORS 700.020 (2) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.exemption, "federal employee", "ORS 700.020 (2) does not apply", ["carrying out employment functions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.exemption, "veterinarian doctor", "ORS 700.020 (2) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.exemption, "designated inspectors and tradespersons", "ORS 700.020 (2) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 6⟩, [⟨.exemption, "Department of Environmental Quality employee", "ORS 700.020 (2) does not apply", [], ["on-site waste water disposal employee"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 7⟩, [⟨.exemption, "local government employee", "ORS 700.020 (2) does not apply", ["job did not require registration in 1997"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s700_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Health Licensing Office", "issue environmental health specialist registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "applicant", "pass board-approved examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/b/A", some 3⟩, [⟨.duty, "applicant", "submit proof of degree and supervised experience", [], [], "", "45 quarter hours; 2 years", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b/B", some 4⟩, [⟨.duty, "applicant", "submit proof of graduate degree, supervised experience", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b/C", some 5⟩, [⟨.duty, "applicant", "submit proof of recognized national active credential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 6⟩, [⟨.power, "Environmental Health Registration Board", "credit relevant military or public health schooling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 7⟩, [⟨.power, "Health Licensing Office", "require additional requirements by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s700_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Health Licensing Office", "issue trainee registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "applicant", "have bachelor's degree and science quarter hours", [], [], "", "45 quarter hours", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "applicant", "have science quarter hours and supervised experience", [], [], "", "15 quarter hours; 5 years", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.power, "Environmental Health Registration Board", "require trainee examination by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.duty, "trainee", "be supervised by registered specialist or equal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.power, "Environmental Health Registration Board", "credit relevant military or public health schooling", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s700_053 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Health Licensing Office", "issue waste water specialist registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "applicant", "pass board-approved examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/b/A", some 3⟩, [⟨.duty, "applicant", "submit proof of degree, coursework, supervised experience", [], [], "", "45 quarter hours; 2 years", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/B", some 4⟩, [⟨.duty, "applicant", "submit proof of graduate degree, supervised experience", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/C", some 5⟩, [⟨.duty, "applicant", "submit proof of graduate degree, professional certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 6⟩, [⟨.power, "Environmental Health Registration Board", "credit relevant military or public health schooling", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s700_056 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "registered waste water specialist", "perform duties of environmental health specialist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.permission, "registered waste water specialist", "evaluate soils for waste water disposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.permission, "registered waste water specialist", "determine appropriate design of soil systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.exemption, "registered environmental health specialist", "performing duties of waste water specialist", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s700_062 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Health Licensing Office", "issue waste water specialist trainee registration", ["application submitted", "fees paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "applicant", "have qualifying bachelor's degree", ["no graduate degree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "applicant", "have graduate degree in soil science", ["no qualifying bachelor's degree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.permission, "Environmental Health Registration Board", "credit military or public health schooling", [], [], "", "", "education requirements", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s700_111 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Health Licensing Office", "impose discipline under ORS 676.612", [], [], "", "", "practicing specialist or trainee", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s700_210 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.establishment, "Governor", "Environmental Health Registration Board", [], [], "", "7 members", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s700_220 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Governor", "appoint members from Oregon residents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint one public health emphasis physician", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint four experienced registered persons", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "Governor", "appoint two distinct public members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.effect, "board member", "term is four years at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancies for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board member", "hold office until successor qualified", [], [], "", "", "", [], ""⟩,
        ⟨.right, "board member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board member", "serve more than two consecutive terms", [], [], "until 4 years elapse", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.right, "board members", "compensation and expenses under ORS 292.495", [], [], "", "", "Environmental Health Registration Account", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s700_230 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Environmental Health Registration Board", "hold meeting at least annually", [], [], "at least once each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Environmental Health Registration Board", "elect chairperson annually from members", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "four board members", "constitute a quorum", [], [], "", "4 members", "", [], ""⟩,
        ⟨.prohibition, "board", "take action unless four members accord", [], [], "", "4 members", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s700_240 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.power, "Health Licensing Office", "determine applicant qualifications training education fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "Health Licensing Office", "adopt rules to conduct business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.power, "Health Licensing Office", "examine approve issue deny revoke registrations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.power, "Health Licensing Office", "provide examination and credential waivers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [⟨.power, "Health Licensing Office", "provide temporary registration requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f", some 6⟩, [⟨.power, "Health Licensing Office", "establish standards for preceding experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/g", some 7⟩, [⟨.power, "Health Licensing Office", "limit trainee registration renewals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 8⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 9⟩, [⟨.power, "Environmental Health Registration Board", "approve examinations for registrations by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 10⟩, [⟨.power, "Environmental Health Registration Board", "establish standards of practice and responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 11⟩, [⟨.power, "Environmental Health Registration Board", "adopt rules to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 12⟩, [⟨.power, "Environmental Health Registration Board", "establish supervision requirements for trainees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s700_995 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.penalty, "violator of ORS 700.020", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s700_005, c_s700_010, c_s700_020, c_s700_025, c_s700_030, c_s700_035, c_s700_053, c_s700_056, c_s700_062, c_s700_111, c_s700_210, c_s700_220, c_s700_230, c_s700_240, c_s700_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s700_005, c_s700_010, c_s700_020, c_s700_025, c_s700_030, c_s700_035, c_s700_053, c_s700_056, c_s700_062, c_s700_111, c_s700_210, c_s700_220, c_s700_230, c_s700_240, c_s700_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T700.N0
