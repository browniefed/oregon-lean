import UsLaw.Kernel.Norm
import States.OR.Code.T741.S0

namespace States.OR.Rules.Code.T741.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T741.«s741.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T741.«s741.002»
noncomputable abbrev x2 : Sec := States.OR.Code.T741.«s741.003»
noncomputable abbrev x3 : Sec := States.OR.Code.T741.«s741.004»
noncomputable abbrev x4 : Sec := States.OR.Code.T741.«s741.008»
noncomputable abbrev x5 : Sec := States.OR.Code.T741.«s741.012»
noncomputable abbrev x6 : Sec := States.OR.Code.T741.«s741.102»
noncomputable abbrev x7 : Sec := States.OR.Code.T741.«s741.105»
noncomputable abbrev x8 : Sec := States.OR.Code.T741.«s741.220»
noncomputable abbrev x9 : Sec := States.OR.Code.T741.«s741.222»
noncomputable abbrev x10 : Sec := States.OR.Code.T741.«s741.300»
noncomputable abbrev x11 : Sec := States.OR.Code.T741.«s741.310»
noncomputable abbrev x12 : Sec := States.OR.Code.T741.«s741.340»
noncomputable abbrev x13 : Sec := States.OR.Code.T741.«s741.342»
noncomputable abbrev x14 : Sec := States.OR.Code.T741.«s741.381»
noncomputable abbrev x15 : Sec := States.OR.Code.T741.«s741.390»
noncomputable abbrev x16 : Sec := States.OR.Code.T741.«s741.400»
noncomputable abbrev x17 : Sec := States.OR.Code.T741.«s741.500»
noncomputable abbrev x18 : Sec := States.OR.Code.T741.«s741.510»
noncomputable abbrev x19 : Sec := States.OR.Code.T741.«s741.520»
noncomputable abbrev x20 : Sec := States.OR.Code.T741.«s741.540»
noncomputable abbrev x21 : Sec := States.OR.Code.T741.«s741.800»
noncomputable abbrev x22 : Sec := States.OR.Code.T741.«s741.801»
noncomputable abbrev x23 : Sec := States.OR.Code.T741.«s741.802»
noncomputable abbrev x24 : Sec := States.OR.Code.T741.«s741.900»

noncomputable def c_s741_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "health insurance exchange", "administered according to legislative goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "4", some 3⟩, [], true⟩,
    ⟨⟨x0, "5", some 4⟩, [], true⟩,
    ⟨⟨x0, "6", some 5⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 7⟩, [], true⟩,
    ⟨⟨x0, "6/c", some 8⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s741_002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "administer health insurance exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "provide health plan comparison information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x1, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x1, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x1, "1/c", some 6⟩, [⟨.duty, "Oregon Health Authority", "maintain electronic calculator for coverage costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 7⟩, [⟨.duty, "Oregon Health Authority", "operate call center for enrollment inquiries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 8⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 9⟩, [⟨.duty, "Oregon Health Authority", "screen, certify, and recertify qualified health plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 10⟩, [⟨.power, "Oregon Health Authority", "decertify or suspend certification of health plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 11⟩, [⟨.duty, "Oregon Health Authority", "certify multiple health plans to promote competition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 12⟩, [⟨.duty, "Oregon Health Authority", "assign ratings to health plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 13⟩, [⟨.duty, "Oregon Health Authority", "establish open, special, and monthly enrollment periods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/f", some 14⟩, [⟨.duty, "Oregon Health Authority", "assist individuals and groups with health enrollment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "collect and remit premiums if appropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/g", some 15⟩, [⟨.power, "Oregon Health Authority", "award navigator grants for enrollment assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/h", some 16⟩, [⟨.duty, "Oregon Health Authority", "provide employers names of terminating employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/i", some 17⟩, [⟨.duty, "Oregon Health Authority", "provide enrollee tax credit information to federal government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/j", some 18⟩, [⟨.duty, "Oregon Health Authority", "provide required compliance information to federal government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/j/A", some 19⟩, [], true⟩,
    ⟨⟨x1, "2/j/B", some 20⟩, [], true⟩,
    ⟨⟨x1, "2/k", some 21⟩, [⟨.power, "Oregon Health Authority", "take actions necessary to meet federal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/L", some 22⟩, [⟨.duty, "Oregon Health Authority", "coordinate with Oregon Health Policy Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 23⟩, [⟨.power, "Oregon Health Authority", "adopt rules to implement exchange provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 24⟩, [⟨.power, "Oregon Health Authority", "contract or enter intergovernmental agreement with federal government", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s741_003 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "health insurance exchange", "under supervision of OHA Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "OHA Director", "exercise powers necessary for exchange laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "OHA Director", "employ, supervise, terminate necessary staff", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "OHA Director", "prescribe staff duties and fix compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x2, "3/a/A", some 4⟩, [⟨.prohibition, "affiliated individuals", "administer the health insurance exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/B", some 5⟩, [⟨.prohibition, "affiliated individuals", "administer the health insurance exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/C", some 6⟩, [⟨.prohibition, "affiliated individuals", "administer the health insurance exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x2, "3/b/A", some 8⟩, [⟨.prohibition, "affiliated individuals", "administer the health insurance exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/B", some 9⟩, [⟨.prohibition, "affiliated individuals", "administer the health insurance exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 10⟩, [⟨.prohibition, "compensated health care providers", "administer the health insurance exchange", [], ["uncompensated without practice ownership interest"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s741_004 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "Health Insurance Exchange Advisory Committee", "created to advise Oregon Health Policy Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x3, "2", some 8⟩, [⟨.effect, "committee", "consists of 15 members", [], [], "", "15 members", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint 13 committee members", [], [], "", "13 members", "", [], ""⟩,
        ⟨.effect, "appointed members", "subject to Senate confirmation; serve at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "directors or designees", "serve as ex officio committee members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [⟨.duty, "appointed members", "represent specified stakeholder interests", [], [], "", "13 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x3, "3/b", some 11⟩, [], true⟩,
    ⟨⟨x3, "3/c", some 12⟩, [], true⟩,
    ⟨⟨x3, "3/d", some 13⟩, [], true⟩,
    ⟨⟨x3, "3/e", some 14⟩, [], true⟩,
    ⟨⟨x3, "3/f", some 15⟩, [], true⟩,
    ⟨⟨x3, "3/g", some 16⟩, [], true⟩,
    ⟨⟨x3, "3/h", some 17⟩, [], true⟩,
    ⟨⟨x3, "4", some 18⟩, [⟨.permission, "board or OHA Director", "solicit recommendations from committee", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "committee", "initiate recommendations on its own", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 19⟩, [⟨.permission, "committee", "provide annual reports to Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 20⟩, [], true⟩,
    ⟨⟨x3, "5/b", some 21⟩, [], true⟩,
    ⟨⟨x3, "5/c", some 22⟩, [], true⟩,
    ⟨⟨x3, "5/d", some 23⟩, [], true⟩,
    ⟨⟨x3, "5/e", some 24⟩, [], true⟩,
    ⟨⟨x3, "5/f", some 25⟩, [], true⟩,
    ⟨⟨x3, "6", some 26⟩, [⟨.duty, "Governor", "fix committee member term", [], [], "", "max 2 years", "", [], ""⟩,
        ⟨.duty, "committee members", "serve without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "committee members", "entitled to travel expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "committee", "hire experts subject to director approval", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Health Insurance Exchange Fund", "pay all expenses of committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 27⟩, [⟨.duty, "OHA exchange employees", "assist committee and furnish information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s741_008 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Oregon Health Authority", "conduct state or nationwide criminal check", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "exchange employee or applicant", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.effect, "IT service provider with system control", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.effect, "service provider accessing confidential information", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.effect, "service provider with financial functions", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [⟨.effect, "service provider with mailroom duties", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/e", some 6⟩, [⟨.effect, "service provider with auditing responsibilities", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/f", some 7⟩, [⟨.effect, "service provider with HR responsibilities", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/g", some 8⟩, [⟨.effect, "service provider accessing sensitive personal info", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/h", some 9⟩, [⟨.effect, "service provider accessing tax information", "subject to criminal records check", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s741_012 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Oregon Health Authority", "procure and administer separate IT platform", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_102 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.establishment, "Health Insurance Exchange Fund", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "credited to Health Insurance Exchange Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Health Insurance Exchange Fund", "consists of moneys received by OHA", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Health Insurance Exchange Fund", "continuously appropriated to OHA", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_105 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Oregon Health Authority", "establish administrative charge by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "impose and collect administrative charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Health Insurance Exchange Advisory Committee", "advise authority on administrative charge", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "administrative charge", "cover certified assister grants and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "participating insurers and programs", "pay charge as prescribed by authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.effect, "insurer charge", "based on certified plan enrollees", [], ["enrollees in state programs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x7, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x7, "2/b", some 5⟩, [⟨.effect, "state program charge", "based on state program enrollees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 7⟩, [⟨.effect, "administrative charge limit", "maximum five percent of monthly charge", ["enrollees at or below 175,000"], [], "", "<= 5%", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 8⟩, [⟨.effect, "administrative charge limit", "maximum four percent of monthly charge", ["enrollees between 175,001 and 300,000"], [], "", "<= 4%", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 9⟩, [⟨.effect, "administrative charge limit", "maximum three percent of monthly charge", ["enrollees above 300,000"], [], "", "<= 3%", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 10⟩, [⟨.power, "Oregon Health Authority", "use excess charges for authorized purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 11⟩, [], true⟩,
    ⟨⟨x7, "4/b", some 12⟩, [], true⟩,
    ⟨⟨x7, "4/c", some 13⟩, [], true⟩,
    ⟨⟨x7, "5", some 14⟩, [⟨.effect, "charges", "based on submitted statements and reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 15⟩, [⟨.power, "Oregon Health Authority", "impose fee covering producer commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/a", some 17⟩, [⟨.duty, "Oregon Health Authority", "establish and amend charges under APA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b", some 18⟩, [⟨.duty, "Oregon Health Authority", "send notice of increase when adjourned", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "OHA Director", "appear and explain proposed fee increase", [], [], "next interim meetings", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/c", some 19⟩, [⟨.duty, "Oregon Health Authority", "give notice and appear when in session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 20⟩, [⟨.duty, "Oregon Health Authority", "deposit charges and fees into fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s741_220 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "keep accurate accounting of exchange operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Secretary of State", "conduct annual financial audit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.duty, "Secretary of State", "conduct biennial performance audit of exchange", [], [], "every two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.duty, "OHA Director and staff", "cooperate with Secretary of State in audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 7⟩, [⟨.procedure, "Secretary of State", "conduct audits using GAAP and federal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 8⟩, [⟨.duty, "Oregon Health Authority", "pay cost of required audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 9⟩, [⟨.duty, "Secretary of State", "issue audit report to designated officials", [], [], "", "", "", [], ""⟩,
        ⟨.right, "public", "inspect audit report under established rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 10⟩, [⟨.duty, "Secretary of State and OHA", "coordinate with federal authorities on audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 11⟩, [⟨.duty, "OHA Director", "notify Secretary of State of corrective actions", [], [], "within 90 days of delivery", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "extend 90-day period for good cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s741_222 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "OHA Director", "report annually to Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x9, "2", some 5⟩, [⟨.duty, "OHA Director", "provide annual report, statement, and recommendations", [], [], "not later than April 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x9, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/c", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s741_300 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "Coordinated care organization", "meaning given in ORS 414.025", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "Essential health benefits", "meaning given in ORS 731.097", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.definition, "Health benefit plan", "meaning given in ORS 743B.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.definition, "Health care service contractor", "meaning given in ORS 750.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.definition, "Health insurance", "meaning given in ORS 731.162", [], ["disability income insurance"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.definition, "Health insurance exchange", "American Health Benefit Exchange under federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.definition, "Health plan", "health or dental only benefit plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 7⟩, [⟨.definition, "Insurance producer", "meaning given in ORS 731.104", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 8⟩, [⟨.definition, "Insurer", "insurer, contractor, managed care, or CCO", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "10", some 9⟩, [⟨.definition, "Prepaid managed care health services organization", "meaning given in ORS 414.025", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "11", some 10⟩, [⟨.definition, "Qualified health plan", "certified health benefit plan under ORS 741.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "12", some 11⟩, [⟨.definition, "Small Business Health Options Program", "health insurance exchange for small employers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "13", some 12⟩, [⟨.definition, "State program", "medical assistance, OEBB, or PEBB plan", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s741_310 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1/a", some 1⟩, [⟨.permission, "individuals and families", "purchase qualified health plans through exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x11, "1/b/A", some 3⟩, [⟨.permission, "small employers", "purchase qualified health plans through SHOP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/B", some 4⟩, [⟨.permission, "districts and eligible district employees", "purchase qualified health plans through SHOP", [], ["participation precluded by federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 6⟩, [⟨.effect, "premium tax credits and cost-sharing", "limited to exchange purchasers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 7⟩, [⟨.effect, "small employer health insurance credits", "limited to SHOP purchasers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 8⟩, [⟨.effect, "qualified health plan offering", "restricted to authorized, certified insurers", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "coordinated care organizations", "may serve only medical assistance recipients", ["lacking certificate of authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 10⟩, [⟨.duty, "Oregon Health Authority", "adopt uniform rules for plan certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 11⟩, [⟨.power, "Oregon Health Authority", "limit number of qualified health plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 12⟩, [⟨.duty, "Oregon Health Authority", "certify qualified dental only health plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 13⟩, [⟨.duty, "Oregon Health Authority", "coordinate exchange and medical assistance enrollment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 14⟩, [⟨.power, "Oregon Health Authority", "establish risk mediation programs within exchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 15⟩, [⟨.duty, "Oregon Health Authority", "establish rule certifying exchange insurance producers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 16⟩, [⟨.power, "Oregon Health Authority", "contract for performance of exchange duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/a", some 17⟩, [], true⟩,
    ⟨⟨x11, "9/b", some 18⟩, [], true⟩,
    ⟨⟨x11, "10/a", some 20⟩, [⟨.duty, "Oregon Health Authority", "consult stakeholders regarding district plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10/b", some 21⟩, [], true⟩,
    ⟨⟨x11, "10/b/A", some 22⟩, [⟨.duty, "board and authority", "adopt rules requiring single risk pool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10/b/B", some 23⟩, [⟨.duty, "board and authority", "adopt rules requiring comparable district coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11", some 24⟩, [⟨.power, "Oregon Health Authority", "apply for and accept grants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "deposit received grant moneys into fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s741_340 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "Oregon Health Authority", "discourage more comprehensive health benefit plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "approved health benefit package", "promote integrated health home model", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "approved health benefit package", "require little or no preventive cost-sharing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "approved health benefit package", "create incentives for active health participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "approved health benefit package", "require greater contribution for elective services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "approved health benefit package", "include defined affordable health care services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s741_342 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "SHOP health benefit plans", "subject to specified Insurance Code provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_381 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.exemption, "insurers working under state direction", "antitrust laws and trade restraint bans", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_390 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "any person", "file known false or misleading exchange information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_400 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.power, "Oregon Health Authority", "serve eligibility notice by mail or electronic mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.power, "Oregon Health Authority", "serve tax credit notice by mail or email", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.power, "Oregon Health Authority", "serve cost-sharing reduction notice by mail or email", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.exemption, "served notice", "ORS 40.135(1)(q) presumption does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 6⟩, [⟨.effect, "contested case notice", "becomes final order; ORS 183.470(2) inapplicable", [], ["subsection (4)"], "day after hearing request deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x16, "3/b/A", some 8⟩, [⟨.effect, "contested case notice", "becomes final order; ORS 183.470(2) inapplicable", [], ["subsection (4)"], "date order dismissing request mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b/B", some 9⟩, [⟨.effect, "contested case notice", "becomes final order; ORS 183.470(2) inapplicable", [], ["subsection (4)"], "date order dismissing request mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 10⟩, [⟨.duty, "authority", "prescribe hearing request period by rule", [], [], "", "not less than 60 days", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 11⟩, [⟨.duty, "authority", "refer hearing request to OAH on merits", ["party lacked receipt and actual knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 12⟩, [⟨.duty, "authority", "refer hearing request to OAH on notice", ["party requests hearing within prescribed period"], [], "", "", "", [], ""⟩,
        ⟨.duty, "authority", "show party had knowledge or proper mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 13⟩, [⟨.duty, "authority", "advise party of right to request hearing", ["party informs authority notice not received"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s741_500 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x17, "1/a/A", some 2⟩, [⟨.duty, "Oregon Health Authority", "adopt documented qualification info rules by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/B", some 3⟩, [⟨.duty, "Oregon Health Authority", "adopt documented tax credit qualification info rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/C", some 4⟩, [⟨.duty, "Oregon Health Authority", "adopt documented cost-sharing qualification info rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 5⟩, [], true⟩,
    ⟨⟨x17, "1/b/A", some 6⟩, [⟨.duty, "authority", "include person identity in required documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/B", some 7⟩, [⟨.duty, "authority", "include citizen/noncitizen and residency status documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/C", some 8⟩, [⟨.duty, "authority", "include income and resources documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/D", some 9⟩, [⟨.duty, "authority", "include employer and employer coverage documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 10⟩, [⟨.duty, "authority", "implement systems providing electronic access to data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 11⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 12⟩, [], true⟩,
    ⟨⟨x17, "3/a/A", some 13⟩, [⟨.permission, "authority", "exchange data with exchanges or agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/B", some 14⟩, [⟨.permission, "authority", "exchange data to establish exchange plan eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/C", some 15⟩, [⟨.permission, "authority", "exchange data for other exchange programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 16⟩, [⟨.permission, "authority", "exchange data to verify tax credits or reductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 17⟩, [⟨.permission, "authority", "exchange data to comply with federal requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 18⟩, [⟨.permission, "authority", "exchange data to improve operations and analysis", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s741_510 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "authority exchange documents and information", "remain confidential; exempt from disclosure, subpoena, discovery", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "use confidential information to carry out duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "subsection (1) documents and information", "subject to public officer privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], false⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.power, "Director of OHA", "authorize internal sharing of confidential information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.power, "Director of OHA", "authorize sharing confidential information with specified entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 5⟩, [⟨.power, "Director of OHA", "receive confidential information from specified entities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authority", "maintain confidentiality requested by sender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 6⟩, [⟨.effect, "disclosure or sharing of information", "does not waive applicable privileges or confidentiality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 7⟩, [⟨.permission, "authority", "release final adjudicated order to federal database", ["order otherwise subject to public disclosure"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s741_520 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Director of OHA", "enter information sharing and use agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "agreement", "specify duration, purpose, termination methods, other matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "agreement", "does not relieve director of legal obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.power, "director", "expend funds and supply services for agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s741_540 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "complaint regarding health plan", "confidential; not disclosed", [], ["ORS 741.510 and 741.520"], "", "", "", [], ""⟩,
        ⟨.prohibition, "authority or department", "use complaint in proceeding", [], ["investigation/prosecution of violations"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "complaint investigation data", "confidential; not disclosed; restricted use", [], ["ORS 741.510 and 741.520"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "authority and department", "make available annual statistical complaint report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s741_800 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "insurer", "notify provider coverage is qualified health plan", ["provider inquires about insured eligibility/coverage"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_801 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x22, "1/a/A", some 2⟩, [⟨.definition, "enrollee", "person enrolled in exchange qualified health plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/B", some 3⟩, [⟨.definition, "enrollee", "responsible for premium and paid at least one", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/C", some 4⟩, [⟨.definition, "enrollee", "receiving advance payment of premium tax credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 5⟩, [⟨.definition, "grace period", "three consecutive months coverage continues without premium", [], [], "", "3 consecutive months", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 6⟩, [⟨.definition, "health insurance exchange", "meaning given in ORS 741.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 7⟩, [⟨.definition, "qualified health plan", "plan certified in accordance with ORS 741.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 8⟩, [⟨.duty, "insurer", "notify provider enrollee is in grace period", ["premium unpaid", "provider requests eligibility info"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 9⟩, [⟨.duty, "insurer", "pay provider claim during grace period", ["criteria in (3)(a) through (3)(c) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x22, "3/b", some 11⟩, [], true⟩,
    ⟨⟨x22, "3/c", some 12⟩, [], true⟩,
    ⟨⟨x22, "4", some 13⟩, [⟨.prohibition, "parties", "waive section requirements by agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contract provision waiving or conflicting with section", "null and void", ["contract entered on/after January 1 2016"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s741_802 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Oregon Health Authority", "produce written consumer materials on paying premiums", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "distribute materials to health care providers", ["requested by provider"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s741_900 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Director of OHA", "impose civil penalty for ORS 741.390 violation", [], [], "", "up to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "authority", "deposit recovered penalties in Exchange Fund", [], [], "", "", "Health Insurance Exchange Fund", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s741_001, c_s741_002, c_s741_003, c_s741_004, c_s741_008, c_s741_012, c_s741_102, c_s741_105, c_s741_220, c_s741_222, c_s741_300, c_s741_310, c_s741_340, c_s741_342, c_s741_381, c_s741_390, c_s741_400, c_s741_500, c_s741_510, c_s741_520, c_s741_540, c_s741_800, c_s741_801, c_s741_802, c_s741_900]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s741_001, c_s741_002, c_s741_003, c_s741_004, c_s741_008, c_s741_012, c_s741_102, c_s741_105, c_s741_220, c_s741_222, c_s741_300, c_s741_310, c_s741_340, c_s741_342, c_s741_381, c_s741_390, c_s741_400, c_s741_500, c_s741_510, c_s741_520, c_s741_540, c_s741_800, c_s741_801, c_s741_802, c_s741_900].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T741.N0
