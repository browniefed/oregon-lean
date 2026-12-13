import UsLaw.Kernel.Norm
import States.OR.Code.T717.S0

namespace States.OR.Rules.Code.T717.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T717.«s717.200»
noncomputable abbrev x1 : Sec := States.OR.Code.T717.«s717.205»
noncomputable abbrev x2 : Sec := States.OR.Code.T717.«s717.210»
noncomputable abbrev x3 : Sec := States.OR.Code.T717.«s717.215»
noncomputable abbrev x4 : Sec := States.OR.Code.T717.«s717.220»
noncomputable abbrev x5 : Sec := States.OR.Code.T717.«s717.225»
noncomputable abbrev x6 : Sec := States.OR.Code.T717.«s717.230»
noncomputable abbrev x7 : Sec := States.OR.Code.T717.«s717.235»
noncomputable abbrev x8 : Sec := States.OR.Code.T717.«s717.240»
noncomputable abbrev x9 : Sec := States.OR.Code.T717.«s717.245»
noncomputable abbrev x10 : Sec := States.OR.Code.T717.«s717.250»
noncomputable abbrev x11 : Sec := States.OR.Code.T717.«s717.255»
noncomputable abbrev x12 : Sec := States.OR.Code.T717.«s717.260»
noncomputable abbrev x13 : Sec := States.OR.Code.T717.«s717.265»
noncomputable abbrev x14 : Sec := States.OR.Code.T717.«s717.270»
noncomputable abbrev x15 : Sec := States.OR.Code.T717.«s717.275»
noncomputable abbrev x16 : Sec := States.OR.Code.T717.«s717.280»
noncomputable abbrev x17 : Sec := States.OR.Code.T717.«s717.285»
noncomputable abbrev x18 : Sec := States.OR.Code.T717.«s717.290»
noncomputable abbrev x19 : Sec := States.OR.Code.T717.«s717.295»
noncomputable abbrev x20 : Sec := States.OR.Code.T717.«s717.300»
noncomputable abbrev x21 : Sec := States.OR.Code.T717.«s717.305»
noncomputable abbrev x22 : Sec := States.OR.Code.T717.«s717.310»
noncomputable abbrev x23 : Sec := States.OR.Code.T717.«s717.315»
noncomputable abbrev x24 : Sec := States.OR.Code.T717.«s717.320»
noncomputable abbrev x25 : Sec := States.OR.Code.T717.«s717.900»
noncomputable abbrev x26 : Sec := States.OR.Code.T717.«s717.905»

noncomputable def c_s717_200 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Applicant", "person filing license application under listed sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Authorized delegate", "person designated by licensee to transmit money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Control", "power to direct management and policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Controlling person", "any person in control of licensee or applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Controlling shareholder", "person or acting group owning 25 percent voting stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 6⟩, [⟨.definition, "Electronic instrument", "prefunded card or tangible object storing value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 7⟩, [⟨.definition, "Electronic instrument", "excludes card redeemable in issuer's goods or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 8⟩, [⟨.definition, "Executive officer", "president, committee chair, senior officer, CFO, equivalent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 9⟩, [⟨.definition, "Licensee", "person licensed under listed sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 10⟩, [⟨.definition, "Material litigation", "litigation significant to financial health under GAAP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 11⟩, [], true⟩,
    ⟨⟨x0, "10/a", some 12⟩, [⟨.definition, "Money", "medium of exchange authorized by government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/b", some 13⟩, [⟨.definition, "Money", "substitute currency not regulated as legal tender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 14⟩, [⟨.definition, "Money transmission", "selling instruments or receiving or transmitting money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 15⟩, [⟨.definition, "Nationwide Multistate Licensing System", "multistate licensing and registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/a", some 17⟩, [⟨.definition, "Payment instrument", "check, draft, money order, or transmission instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 18⟩, [⟨.definition, "Payment instrument", "excludes credit card voucher, letter of credit, redeemables", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 19⟩, [⟨.definition, "Outstanding payment instrument", "unpaid sold instrument issued by licensee or delegate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 20⟩, [], true⟩,
    ⟨⟨x0, "15/a", some 21⟩, [⟨.definition, "Permissible investments", "cash", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 22⟩, [⟨.definition, "Permissible investments", "certificates of deposit or debt of financial institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/c", some 23⟩, [⟨.definition, "Permissible investments", "bankers' acceptances eligible for Federal Reserve purchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/d", some 24⟩, [⟨.definition, "Permissible investments", "investment securities rated in top three grades", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/e", some 25⟩, [⟨.definition, "Permissible investments", "government obligations or government-guaranteed obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/f", some 26⟩, [⟨.definition, "Permissible investments", "money market funds, exchange-traded debt or stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/g", some 27⟩, [⟨.definition, "Permissible investments", "demand borrowing agreement with exchange-listed corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/h", some 28⟩, [⟨.definition, "Permissible investments", "contract receivables due from delegates not past due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/i", some 29⟩, [⟨.definition, "Permissible investments", "other investments or security device approved by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 30⟩, [⟨.definition, "Person", "individual, partnership, association, LLC, trust, or corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 31⟩, [⟨.definition, "Remit", "pay funds directly or deposit in specified account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 32⟩, [⟨.definition, "Security device", "surety bond, letter of credit, or acceptable security", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s717_205 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "conduct money transmission business without license", [], ["exempt under ORS 717.210"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.permission, "licensee", "conduct business at multiple locations through delegates", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "licensee", "obtain multiple licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "conducting money transmission business", "does not alone constitute banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.power, "director", "exercise jurisdiction over money transmission businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "director", "administer licensing program through Nationwide Multistate System", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s717_210 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.exemption, "FDIC-insured deposit-taking company", "ORS 717.200 to 717.320, 717.900, 717.905", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.exemption, "credit unions or trust companies", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "United States Government or agencies", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.exemption, "United States Postal Service", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.exemption, "state or political subdivision", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [⟨.exemption, "government benefits electronic transfer contractor", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 7⟩, [⟨.exemption, "licensed escrow agent handling escrowed moneys", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g/A", some 8⟩, [], true⟩,
    ⟨⟨x2, "1/g/B", some 9⟩, [], true⟩,
    ⟨⟨x2, "1/g/C", some 10⟩, [], true⟩,
    ⟨⟨x2, "1/h", some 11⟩, [⟨.exemption, "authorized delegates acting under written contract", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/i", some 12⟩, [⟨.exemption, "bank holding company or financial holding company", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/j", some 13⟩, [⟨.exemption, "savings and loan holding company", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 14⟩, [⟨.power, "Director of DCBS", "modify or waive chapter application by rule", ["adequate regulation provided by other law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 15⟩, [⟨.power, "Director of DCBS", "temporarily suspend chapter application by rule", ["considering exemption or rulemaking pending"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s717_215 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "licensee", "maintain net worth of at least $100,000", [], [], "", "minimum $100,000", "", [], ""⟩,
        ⟨.duty, "licensee", "maintain additional $25,000 net worth per location", ["multiple locations or delegates"], [], "", "maximum $500,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "applicant and licensee", "remain in good standing in formation state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "licensee", "possess permissible investments equaling outstanding instruments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "waive permissible investment requirement", ["instruments do not exceed posted security device"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.effect, "permissible investments", "held in trust for instrument holders in bankruptcy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s717_220 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "license applicant", "apply in writing on prescribed form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "director", "conform licensing practices to NMLS requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.duty, "license applicant", "provide names, addresses, and record locations", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.duty, "license applicant", "provide material litigation and criminal history", [], [], "past five years", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 6⟩, [⟨.duty, "license applicant", "provide operations history and business description", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 7⟩, [⟨.duty, "license applicant", "provide list of proposed authorized delegates", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/e", some 8⟩, [⟨.duty, "license applicant", "provide sample authorized delegate contract", ["applicable"], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/f", some 9⟩, [⟨.duty, "license applicant", "provide sample payment instrument", ["applicable"], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/g", some 10⟩, [⟨.duty, "license applicant", "provide addresses of proposed business locations", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/h", some 11⟩, [⟨.duty, "license applicant", "provide clearing banks name and address", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/i", some 12⟩, [⟨.duty, "license applicant", "provide business plan", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "2/j", some 13⟩, [⟨.duty, "license applicant", "submit fingerprints for owners and supervisors", [], [], "", "", "application", [], ""⟩,
        ⟨.power, "director", "conduct criminal check via NMLS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 14⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 15⟩, [⟨.duty, "corporate applicant", "provide date and state of incorporation", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 16⟩, [⟨.duty, "corporate applicant", "provide certificate of good standing", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 17⟩, [⟨.duty, "corporate applicant", "describe corporate structure, parents, and subsidiaries", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 18⟩, [⟨.duty, "corporate applicant", "provide details and history of officers", [], [], "past five years", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e", some 19⟩, [⟨.duty, "corporate applicant", "provide details of controlling shareholders", [], [], "past five years", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/f", some 20⟩, [⟨.duty, "corporate applicant", "provide litigation and criminal convictions history", [], [], "past five years", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/g", some 21⟩, [⟨.duty, "corporate applicant", "provide audited financial statements", [], [], "", "", "application", [], ""⟩,
        ⟨.permission, "wholly owned subsidiary", "submit parent financial statements or 10-K", [], [], "", "", "application", [], ""⟩,
        ⟨.permission, "wholly owned subsidiary", "submit parent foreign regulatory documentation", ["parent outside US"], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "3/h", some 22⟩, [⟨.duty, "corporate applicant", "provide recent SEC or foreign filings", [], [], "within preceding year", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 23⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 24⟩, [⟨.duty, "noncorporate applicant", "provide principal details, statements, and history", [], [], "past five years", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 25⟩, [⟨.duty, "noncorporate applicant", "provide litigation and criminal history", [], [], "past five years", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "4/c", some 26⟩, [⟨.duty, "noncorporate applicant", "provide audited financial statements", [], [], "", "", "application", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 27⟩, [⟨.power, "director", "waive requirements or permit substituted information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s717_225 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "license applicant", "furnish security device of $25,000", [], [], "", "$25,000", "", [], ""⟩,
        ⟨.duty, "license applicant", "increase security by $5,000 per location", [], [], "", "increase $5,000; max $150,000", "multiple locations", [], ""⟩,
        ⟨.duty, "license applicant", "provide security device running to Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "security device", "aggregate liability cannot exceed principal sum", [], [], "", "", "", [], ""⟩,
        ⟨.right, "claimants or director", "sue directly on security device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.permission, "licensee", "deposit eligible securities instead of device", [], ["subject to director approval"], "", "", "", [], ""⟩,
        ⟨.effect, "deposited securities", "secure same obligations as security device", [], [], "", "", "", [], ""⟩,
        ⟨.right, "depositor", "receive interest and dividends on securities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "depositor", "substitute other securities", [], ["approval of director"], "", "", "", [], ""⟩,
        ⟨.power, "director", "require depositor to substitute other securities", ["good cause shown"], [], "", "", "", [], ""⟩,
        ⟨.definition, "securities", "specified federal or state obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "security device", "remains in effect until 30-day cancellation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "device cancellation", "does not affect accrued liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.effect, "security device", "remains in place up to five years", [], [], "after operations cease", "", "", [], ""⟩,
        ⟨.power, "director", "permit security device reduction or elimination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "permit substitution of letter of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.effect, "security device", "held in trust for instrument holders", ["licensee bankruptcy"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s717_230 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "license applicant", "pay fee of $1,000", [], [], "at application submission", "$1,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s717_235 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "director", "review complete application", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "investigate applicant's experience, character, and fitness", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "conduct on-site investigation at applicant's cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.power, "director", "disapprove application", ["applicant insolvent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.power, "director", "disapprove application", ["applicant engaged in fraudulent practices"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.power, "director", "disapprove application", ["applicant violated financial laws or orders"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.power, "director", "disapprove application", ["applicant convicted of fraud crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.power, "director", "disapprove application", ["applicant not qualified by experience"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/f", some 6⟩, [⟨.power, "director", "disapprove application", ["applicant enjoined from banking activities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/g", some 7⟩, [⟨.power, "director", "disapprove application", ["applicant penalized or removed by director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/h", some 8⟩, [⟨.power, "director", "disapprove application", ["applicant penalized or removed from company"], [], "past five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 9⟩, [⟨.power, "director", "disapprove application", ["controlling person subject to disqualification"], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "disapprove application", ["sole owner subject to disqualification"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 10⟩, [⟨.duty, "director", "issue one-year money transmission license", ["statutory requirements and fee satisfied"], [], "", "term of one year", "", [], ""⟩,
        ⟨.duty, "director", "deny application in writing stating reasons", [], ["statutory requirements met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 11⟩, [⟨.effect, "application denial order", "takes effect 20 days after notice", [], [], "at least 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 12⟩, [⟨.right, "denied applicant", "appeal denial order to state courts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s717_240 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "licensee", "pay nonrefundable annual renewal fee", [], [], "", "$500 or max $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "licensee", "provide required renewal information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.duty, "licensee", "submit annual report at fee payment", [], [], "", "", "prescribed form", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 4⟩, [⟨.duty, "licensee", "include audited annual financial statements", [], [], "", "", "annual report", [], ""⟩,
        ⟨.permission, "wholly owned subsidiary", "submit parent's consolidated audited financial statement", [], [], "", "", "annual report", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 5⟩, [⟨.duty, "licensee", "include recent quarterly payment instrument data", [], [], "", "", "annual report", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 6⟩, [⟨.duty, "licensee", "include description of unreported material changes", [], [], "", "", "annual report", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 7⟩, [⟨.duty, "licensee", "include list of permissible investments", [], [], "", "", "annual report", [], ""⟩], true⟩,
    ⟨⟨x8, "2/e", some 8⟩, [⟨.duty, "licensee", "include list of Oregon business locations", [], [], "", "", "annual report", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s717_245 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "licensee", "report listed events in writing", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "licensee", "report bankruptcy or reorganization filing", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "licensee", "report revocation or suspension proceedings", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "licensee", "report key officer or director felony indictment", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "licensee", "report key officer or director felony conviction", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.duty, "licensee", "report significant theft of payment instruments", [], [], "within 15 days", "at least 10 percent", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s717_250 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "licensee", "give written notice of control change", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "director", "waive change in control notice requirement", ["no risk to public"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s717_255 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "director", "conduct annual on-site licensee examination", ["upon reasonable notice"], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "examine any location of licensee or delegates", ["upon reasonable notice"], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "examine in conjunction with other states", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "accept external examination or audit report", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "accepted external examination report", "considered official report of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "director", "conduct on-site examination without prior notice", ["reasonable basis of violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "director", "examine persons under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "examined licensee", "pay $60 hourly plus costs", [], [], "", "$60 per hour", "", [], ""⟩,
        ⟨.power, "director", "maintain action to recover examination costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s717_260 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "licensee", "preserve specified records for three years", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "licensee", "keep record of each instrument sold", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "licensee", "keep monthly general ledger", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "licensee", "keep delegate settlement sheets", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.duty, "licensee", "keep bank statements and reconciliation records", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.duty, "licensee", "keep records of outstanding payment instruments", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.duty, "licensee", "keep records of paid payment instruments", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 7⟩, [⟨.duty, "licensee", "keep list of authorized delegates", [], [], "three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 8⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 9⟩, [⟨.permission, "licensee", "maintain records in photographic or electronic form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 10⟩, [⟨.permission, "licensee", "maintain records outside this state", ["accessible upon seven days' notice"], [], "seven days' notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s717_265 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "director", "suspend or revoke money transmission license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.power, "director", "suspend or revoke license", ["ground for initial denial exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "director", "suspend or revoke license", ["licensee net worth inadequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.power, "director", "suspend or revoke license", ["material violation of law or order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.power, "director", "suspend or revoke license", ["unsafe or unsound business conduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [⟨.power, "director", "suspend or revoke license", ["licensee is insolvent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f", some 6⟩, [⟨.power, "director", "suspend or revoke license", ["licensee defaults or admits insolvency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/g", some 7⟩, [⟨.power, "director", "suspend or revoke license", ["licensee seeks bankruptcy relief"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/h", some 8⟩, [⟨.power, "director", "suspend or revoke license", ["licensee refuses examination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/i", some 9⟩, [⟨.power, "director", "suspend or revoke license", ["licensee knowingly fails to report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/j", some 10⟩, [⟨.power, "director", "suspend or revoke license", ["security device not maintained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/k", some 11⟩, [⟨.power, "director", "suspend or revoke license", ["licensee engaged in fraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/L", some 12⟩, [⟨.power, "director", "suspend or revoke license", ["licensee submitted false information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/m", some 13⟩, [⟨.power, "director", "suspend or revoke license", ["licensee failed to terminate delegate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 14⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 15⟩, [⟨.effect, "license suspension or revocation", "does not affect prior liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 16⟩, [⟨.effect, "license suspension or revocation", "does not affect surety's liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 17⟩, [⟨.prohibition, "licensee", "receive refund of license fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 18⟩, [⟨.duty, "director", "provide opportunity for hearing before revocation", [], ["nonpayment of fees", "emergency suspension"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 19⟩, [⟨.power, "director", "suspend license without hearing", ["required to protect public interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 20⟩, [⟨.procedure, "director", "state grounds in revocation order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "suspension or revocation order", "effective 20 days after written notice", [], ["summary order under ORS 183.430(2)"], "at least 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 21⟩, [⟨.right, "licensee", "appeal revocation or suspension to courts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s717_270 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "licensee", "authorize delegates pursuant to written contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "licensee", "specify delegate's authority in contract", [], [], "", "", "delegate contract", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.prohibition, "licensee or delegate", "authorize subdelegates without director written consent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "include subdelegate ban in contract", [], [], "", "", "delegate contract", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "licensee", "state parties subject to director regulation", [], [], "", "", "delegate contract", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s717_275 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "authorized delegate", "make fraudulent or false statement or misrepresentation", [], [], "", "", "to licensee or director", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "authorized delegate", "conduct money transmission per written procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "authorized delegate", "remit all money owing per contract terms", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "authorized delegate", "three times actual damages", ["failure to remit money within time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "authorized delegate", "considered to consent to inspection of records", ["reasonable basis of noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.duty, "authorized delegate", "act only as authorized under contract", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "authorized delegate", "cancellation of contract; disciplinary action", ["delegate exceeds authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.effect, "all non-fee funds received", "constitute trust funds owned by licensee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commingled proceeds and property", "impressed with trust favoring licensee", ["funds commingled with other property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.duty, "authorized delegate", "report theft or loss of instruments", [], [], "within 24 hours of knowledge", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s717_280 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "director", "order suspending or barring authorized delegate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "terminate relationship with delegate", ["order issued under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.power, "director", "issue order under subsection (1)", ["violation of specified laws or orders"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.power, "director", "issue order under subsection (1)", ["unsafe or unsound act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.power, "director", "issue order under subsection (1)", ["false or omitted material fact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.prohibition, "director", "issue order without opportunity for hearing", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 6⟩, [⟨.power, "director", "suspend authorized delegate without hearing", ["required for public interest protection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 7⟩, [⟨.duty, "order of director", "state grounds upon which order based", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "order of director", "effective at least 20 days post-notice", [], ["summary order under ORS 183.430(2)"], "at least 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 8⟩, [⟨.right, "aggrieved person", "appeal order to courts of state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s717_285 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "licensee responsibility for transmission", "limited to transmission amount plus interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "court", "award prevailing party costs and fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s717_290 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.power, "director", "order person to cease and desist", ["violation of ORS 717.200 to 717.320"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "director", "take necessary affirmative action", ["violation of ORS 717.200 to 717.320"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.prohibition, "director", "issue order without hearing opportunity", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.power, "director", "issue order without hearing", ["immediate public interest protection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.duty, "cease and desist order", "state grounds upon which based", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cease and desist order", "effective at least 20 days post-notice", [], ["summary order under ORS 183.430(2)"], "at least 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 6⟩, [⟨.right, "aggrieved person", "appeal cease and desist order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s717_295 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "director", "initiate action in Marion County Circuit Court", ["believes violation has occurred or imminent"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "grant injunction, mandamus, receiver or conservator", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "director", "post bond", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award prevailing party attorney fees and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "director", "enter into consent orders", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "consent order", "be signed and indicate agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "consent order", "need not constitute admission or violation finding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "director", "seek or compromise penalties", [], ["consent order expressly precludes doing so"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s717_300 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "director", "administer oaths, subpoena witnesses, take evidence", [], [], "", "", "", [], ""⟩,
        ⟨.right, "subpoenaed witness", "receive statutory fees and mileage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "circuit court judge", "compel obedience by contempt proceedings", ["application of director"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s717_305 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.effect, "person engaging in transmission business", "consents to Oregon court jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.effect, "person engaging in transmission business", "appoints director lawful agent for process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.duty, "director", "transmit process copies by certified mail", [], [], "within three business days", "", "", [], ""⟩,
        ⟨.effect, "service of process", "complete three business days after mailing", [], [], "three business days after mailing", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s717_310 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "director", "adopt rules to carry out provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "director", "submit copy of proposed rule to licensees", [], [], "before adopting permanent rule", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s717_315 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "director", "pay collected moneys to State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s717_320 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "ORS 717.200 to 717.320 et al.", "cited as Oregon Money Transmitters Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s717_900 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "director", "impose civil penalty", ["violation found"], [], "", "maximum $1,000 per violation/day", "", [], ""⟩,
        ⟨.prohibition, "director", "assess penalty until written notice and cure", ["violator failed to cure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.right, "aggrieved person", "appeal penalty orders to courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.power, "director", "compromise, settle and collect civil penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s717_905 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.penalty, "violator of specified statutes", "Class A misdemeanor", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.penalty, "person filing false statement", "Class C felony", ["intent to deceive recipient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.penalty, "person transmitting money without license", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s717_200, c_s717_205, c_s717_210, c_s717_215, c_s717_220, c_s717_225, c_s717_230, c_s717_235, c_s717_240, c_s717_245, c_s717_250, c_s717_255, c_s717_260, c_s717_265, c_s717_270, c_s717_275, c_s717_280, c_s717_285, c_s717_290, c_s717_295, c_s717_300, c_s717_305, c_s717_310, c_s717_315, c_s717_320, c_s717_900, c_s717_905]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s717_200, c_s717_205, c_s717_210, c_s717_215, c_s717_220, c_s717_225, c_s717_230, c_s717_235, c_s717_240, c_s717_245, c_s717_250, c_s717_255, c_s717_260, c_s717_265, c_s717_270, c_s717_275, c_s717_280, c_s717_285, c_s717_290, c_s717_295, c_s717_300, c_s717_305, c_s717_310, c_s717_315, c_s717_320, c_s717_900, c_s717_905].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T717.N0
