import UsLaw.Kernel.Norm
import States.OR.Code.T744.S0

namespace States.OR.Rules.Code.T744.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T744.«s744.738»
noncomputable abbrev x1 : Sec := States.OR.Code.T744.«s744.740»
noncomputable abbrev x2 : Sec := States.OR.Code.T744.«s744.800»
noncomputable abbrev x3 : Sec := States.OR.Code.T744.«s744.802»
noncomputable abbrev x4 : Sec := States.OR.Code.T744.«s744.804»
noncomputable abbrev x5 : Sec := States.OR.Code.T744.«s744.806»
noncomputable abbrev x6 : Sec := States.OR.Code.T744.«s744.808»
noncomputable abbrev x7 : Sec := States.OR.Code.T744.«s744.810»
noncomputable abbrev x8 : Sec := States.OR.Code.T744.«s744.812»
noncomputable abbrev x9 : Sec := States.OR.Code.T744.«s744.814»
noncomputable abbrev x10 : Sec := States.OR.Code.T744.«s744.816»
noncomputable abbrev x11 : Sec := States.OR.Code.T744.«s744.818»
noncomputable abbrev x12 : Sec := States.OR.Code.T744.«s744.820»
noncomputable abbrev x13 : Sec := States.OR.Code.T744.«s744.850»
noncomputable abbrev x14 : Sec := States.OR.Code.T744.«s744.852»
noncomputable abbrev x15 : Sec := States.OR.Code.T744.«s744.854»
noncomputable abbrev x16 : Sec := States.OR.Code.T744.«s744.856»
noncomputable abbrev x17 : Sec := States.OR.Code.T744.«s744.858»
noncomputable abbrev x18 : Sec := States.OR.Code.T744.«s744.860»
noncomputable abbrev x19 : Sec := States.OR.Code.T744.«s744.862»
noncomputable abbrev x20 : Sec := States.OR.Code.T744.«s744.864»
noncomputable abbrev x21 : Sec := States.OR.Code.T744.«s744.866»
noncomputable abbrev x22 : Sec := States.OR.Code.T744.«s744.868»
noncomputable abbrev x23 : Sec := States.OR.Code.T744.«s744.870»
noncomputable abbrev x24 : Sec := States.OR.Code.T744.«s744.872»
noncomputable abbrev x25 : Sec := States.OR.Code.T744.«s744.991»
noncomputable abbrev x26 : Sec := States.OR.Code.T744.«s744.992»
noncomputable abbrev x27 : Sec := States.OR.Code.T744.«s744.994»

noncomputable def c_s744_738 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "third party administrator", "file verified annual report with Director", [], [], "on or before March 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "annual report", "include names and addresses of insurers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s744_740 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "insurer", "determine benefits rates criteria procedures and reinsurance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "insurer", "provide written rules to administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "insurer", "provide competent administration of its programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "insurer", "conduct annual review of administrator", ["administering for over 100 certificates"], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s744_800 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "reinsurance intermediary broker", "person placing reinsurance without manager authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.definition, "reinsurance intermediary manager", "person with binding or management authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.definition, "reinsurance intermediary", "reinsurance intermediary broker or manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.definition, "business entity", "meaning given in ORS 731.116", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 6⟩, [⟨.permission, "person", "act as intermediary broker", ["maintains in-state office", "licensed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 7⟩, [⟨.permission, "person", "act as intermediary broker", ["maintains out-of-state office", "licensed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 8⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 9⟩, [⟨.permission, "person", "act as manager for domestic reinsurer", ["licensed in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 10⟩, [⟨.permission, "person", "act as manager in state", ["maintains in-state office", "licensed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 11⟩, [⟨.power, "Director", "issue reinsurance intermediary license", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "license to firm or corporation", "authorizes named members, officers, employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 12⟩, [⟨.duty, "Director", "issue resident reinsurance intermediary license", ["license held under ORS 744.062"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 13⟩, [⟨.duty, "Director", "issue nonresident reinsurance intermediary license", ["qualifications in paragraphs a-d met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 14⟩, [], false⟩,
    ⟨⟨x2, "6/b", some 15⟩, [], false⟩,
    ⟨⟨x2, "6/c", some 16⟩, [], false⟩,
    ⟨⟨x2, "6/d", some 17⟩, [], false⟩,
    ⟨⟨x2, "7", some 18⟩, [⟨.power, "Director", "refuse reinsurance intermediary license", ["applicant untrustworthy or cause exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/a", some 19⟩, [], false⟩,
    ⟨⟨x2, "7/b", some 20⟩, [], false⟩,
    ⟨⟨x2, "8", some 21⟩, [⟨.duty, "resident reinsurance intermediary", "maintain errors and omissions insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s744_802 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "officer or employee of insurer", "reinsurance intermediary broker requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.exemption, "employee of reinsurer", "reinsurance intermediary manager requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.exemption, "alien reinsurer US branch manager", "reinsurance intermediary manager requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.exemption, "underwriting manager under common control", "reinsurance intermediary manager requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.exemption, "joint underwriting group manager", "reinsurance intermediary manager requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 6⟩, [⟨.exemption, "attorney-at-law rendering legal services", "reinsurance intermediary requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s744_804 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "broker and insurer", "transact without required written authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "insurer", "terminate broker's authority at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "reinsurance intermediary broker", "render accurate accounts and remit funds", [], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "reinsurance intermediary broker", "hold collected funds in fiduciary capacity", [], [], "", "", "qualified US financial institution", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.definition, "qualified United States financial institution", "institution organized or licensed under US laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.definition, "qualified United States financial institution", "institution regulated and supervised by authorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [⟨.definition, "qualified United States financial institution", "institution meeting Director financial condition standards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "consider NAIC Securities Valuation Office standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.duty, "reinsurance intermediary broker", "comply with ORS 744.806", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 7⟩, [⟨.duty, "reinsurance intermediary broker", "comply with insurer's cession retrocession standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 8⟩, [⟨.duty, "reinsurance intermediary broker", "disclose relationships with reinsurers to insurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s744_806 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "reinsurance intermediary broker", "keep complete transaction records", [], [], "5 years for first-party property", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary broker", "keep complete transaction records", [], [], "10 years for other reinsurance", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "record", "show contract type limits classes territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "record", "show coverage dates and cancellation provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "record", "show reporting and settlement requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.duty, "record", "show reinsurance premium computation rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [⟨.duty, "record", "show assuming reinsurers' names and addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/f", some 6⟩, [⟨.duty, "record", "show all reinsurance commission rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/g", some 7⟩, [⟨.duty, "record", "show related correspondence and memoranda", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/h", some 8⟩, [⟨.duty, "record", "show proof of placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/i", some 9⟩, [⟨.duty, "record", "show retrocession details and contract percentages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/j", some 10⟩, [⟨.duty, "record", "show financial records including loss accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x5, "1/k/A", some 12⟩, [⟨.duty, "record", "show written assuming reinsurer agreement", ["procured directly from assuming reinsurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/k/B", some 13⟩, [⟨.duty, "record", "show reinsurer's written delegated binding authority", ["placed through non-employee representative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 14⟩, [⟨.right, "insurer", "access, copy, and audit broker records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary broker", "maintain records in usable form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s744_808 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "insurer", "engage unlicensed reinsurance intermediary broker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "insurer", "employ intermediary broker's employee", [], ["broker and insurer commonly controlled"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "insurer", "annually obtain broker financial condition statements", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s744_810 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "reinsurance intermediary manager and reinsurer", "enter transaction only pursuant to written contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors of reinsurer", "approve contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties to contract", "file approved copy with director for approval", [], [], "not later than 30th day before", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "reinsurer", "terminate contract for cause upon written notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "reinsurer", "suspend manager authority during cause dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "reinsurance intermediary manager", "render accurate accounts detailing transactions to reinsurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary manager", "remit due funds to reinsurer", [], [], "not less than monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "reinsurance intermediary manager", "hold reinsurer funds in fiduciary capacity", [], [], "", "", "qualified US financial institution", [], ""⟩,
        ⟨.permission, "reinsurance intermediary manager", "retain up to three months estimated claims", [], [], "", "at most 3 months claims", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary manager", "maintain separate bank account per reinsurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "reinsurance intermediary manager", "keep complete record for each reinsurance contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary manager", "keep property contract records at least 5 years", [], [], "not less than 5 years", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary manager", "keep other contract records at least 10 years", [], [], "not less than 10 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 4⟩, [⟨.duty, "record", "show contract type, limits, restrictions, classes, territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 5⟩, [⟨.duty, "record", "show coverage period, cancellation terms, reserve disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 6⟩, [⟨.duty, "record", "show reporting and settlement requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/d", some 7⟩, [⟨.duty, "record", "show rate computing reinsurance premium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/e", some 8⟩, [⟨.duty, "record", "show names and addresses of reinsurers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/f", some 9⟩, [⟨.duty, "record", "show rates of commissions and retrocession commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/g", some 10⟩, [⟨.duty, "record", "show related correspondence and memoranda", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/h", some 11⟩, [⟨.duty, "record", "show proof of placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/i", some 12⟩, [⟨.duty, "record", "show retrocession details including retrocessionaires and percentages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/j", some 13⟩, [⟨.duty, "record", "show financial records including premium and loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/k", some 14⟩, [], true⟩,
    ⟨⟨x7, "4/k/A", some 15⟩, [⟨.duty, "reinsurance intermediary manager", "provide written evidence assuming reinsurer agreed to risk", ["manager places directly from assuming reinsurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/k/B", some 16⟩, [⟨.duty, "reinsurance intermediary manager", "provide written evidence delegated binding authority", ["contract placed through representative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 17⟩, [⟨.right, "reinsurer", "access and copy manager accounts and records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary manager", "maintain accounts and records in usable form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 18⟩, [⟨.prohibition, "reinsurance intermediary manager", "assign contract in whole or in part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 19⟩, [⟨.duty, "reinsurance intermediary manager", "comply with insurer written standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 20⟩, [⟨.duty, "contract", "set rates, terms and purposes of commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 21⟩, [], true⟩,
    ⟨⟨x7, "9/a", some 22⟩, [⟨.duty, "reinsurance intermediary manager", "report all claims to reinsurer timely", ["contract permits manager claim settlement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b", some 23⟩, [], true⟩,
    ⟨⟨x7, "9/b/A", some 24⟩, [⟨.duty, "reinsurance intermediary manager", "send copy of claim file to reinsurer", ["claim may exceed director or reinsurer limit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b/B", some 25⟩, [⟨.duty, "reinsurance intermediary manager", "send copy of claim file to reinsurer", ["claim involves coverage dispute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b/C", some 26⟩, [⟨.duty, "reinsurance intermediary manager", "send copy of claim file to reinsurer", ["claim may exceed manager authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b/D", some 27⟩, [⟨.duty, "reinsurance intermediary manager", "send copy of claim file to reinsurer", ["claim open more than 6 months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b/E", some 28⟩, [⟨.duty, "reinsurance intermediary manager", "send copy of claim file to reinsurer", ["claim closed by payment of specified amount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/c", some 29⟩, [⟨.effect, "claim files", "joint property of reinsurer and manager", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claim files", "sole property of reinsurer or estate", ["upon order of liquidation"], [], "", "", "", [], ""⟩,
        ⟨.right, "reinsurance intermediary manager", "reasonable access to and copy files", ["upon liquidation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/d", some 30⟩, [⟨.power, "reinsurer", "terminate settlement authority for cause", [], ["upon written notice or contract termination"], "", "", "", [], ""⟩,
        ⟨.power, "reinsurer", "suspend settlement authority during termination dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 31⟩, [⟨.prohibition, "reinsurer", "pay manager interim profits before required period", ["contract provides interim profit sharing"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "reinsurer", "pay manager interim profits before actuary reserve attestation", ["contract provides interim profit sharing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11", some 32⟩, [⟨.duty, "reinsurance intermediary manager", "annually provide statement of financial condition", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "12", some 33⟩, [⟨.duty, "reinsurer", "conduct semiannual on-site review of manager", [], [], "not less frequently than semiannually", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "13", some 34⟩, [⟨.duty, "reinsurance intermediary manager", "disclose relationship with insurer to reinsurer", [], [], "prior to ceding or assuming", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "14", some 35⟩, [⟨.effect, "acts of manager within authority", "considered acts of reinsurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s744_812 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "reinsurance intermediary manager", "cede retrocessions on behalf of reinsurer", [], ["facultative retrocessions under obligatory agreements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "reinsurance underwriting guidelines", "list reinsurers with effective automatic agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "reinsurance underwriting guidelines", "state reinsurable coverages and amounts or percentages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "reinsurance underwriting guidelines", "state commission schedules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.prohibition, "reinsurance intermediary manager", "commit reinsurer to participate in reinsurance syndicates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.duty, "reinsurance intermediary manager", "verify licensing before appointing producer, broker or manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.prohibition, "reinsurance intermediary manager", "pay claim exceeding threshold without prior approval", [], ["prior approval of reinsurer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 7⟩, [⟨.prohibition, "reinsurance intermediary manager", "collect retrocessionaire payment or commit settlement without approval", [], ["prior approval of reinsurer"], "", "", "", [], ""⟩,
        ⟨.duty, "reinsurance intermediary manager", "forward report to reinsurer promptly", ["prior approval given"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 8⟩, [⟨.prohibition, "reinsurance intermediary manager", "jointly employ individual employed by reinsurer", [], ["common control under ORS 732.517-732.596"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 9⟩, [⟨.prohibition, "reinsurance intermediary manager", "appoint reinsurance subintermediary manager", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s744_814 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "reinsurer", "engage unlicensed reinsurance intermediary manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "reinsurer", "annually obtain CPA financial statement of manager", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "reinsurer", "annually obtain actuary opinion on loss reserves", ["manager establishes loss reserves"], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "reinsurer", "vest binding authority in unaffiliated officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.duty, "reinsurer", "provide written notice of termination to director", [], [], "not later than 30th day after", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.prohibition, "reinsurer", "appoint manager personnel to board of directors", [], ["relationships governed by ORS 732.517-732.596"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s744_816 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "director", "examine reinsurance intermediary broker and manager", [], [], "", "", "", [], ""⟩,
        ⟨.right, "director", "access books, bank accounts and records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "examined broker or manager", "maintain books, accounts and records in usable form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "reinsurance intermediary manager", "may be examined as if reinsurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s744_818 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "resident reinsurance intermediary manager", "maintain certificate of errors and omissions insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "director", "suspend insurance requirement by rule", ["insurance not generally available at reasonable cost"], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "reimpose insurance requirement by rule", ["insurance becomes available once again"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s744_820 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "director", "order intermediary to reimburse incurred losses", ["violation of ORS 744.800 to 744.818"], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "take action in addition to or instead of", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s744_850 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "limited license", "license under ORS 744.852 authorizing insurance sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "rental agreement", "written agreement governing use of rented vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.definition, "rental company", "person providing vehicles to public for under 90 days", [], [], "", "period of 90 days or less", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.definition, "renter", "person obtaining vehicle for 90 days or less", [], [], "", "period of 90 days or less", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.definition, "vehicle", "enumerated noncommercial motor vehicle under 26000 pounds", [], [], "", "gross weight under 26000 pounds", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s744_852 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "director", "adopt rules specifying limited license application information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "rental company", "file limited license application with director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "director", "issue limited license to rental company", ["satisfied application is complete"], [], "", "", "", [], ""⟩,
        ⟨.effect, "limited license", "authorizes employees and agents to sell insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s744_854 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "limited license", "authorizes selling personal accident travel insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "limited license", "authorizes selling vehicle liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "limited license", "authorizes selling personal effects insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "limited license", "authorizes selling roadside and emergency sickness insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s744_856 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "rental company", "limit rental agreement to 90 days or less", [], [], "", "90 consecutive days or less", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x16, "1/b/A", some 3⟩, [⟨.duty, "rental company", "make material summarizing coverage and identifying insurer available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/B", some 4⟩, [⟨.duty, "rental company", "make material disclosing potential coverage duplication available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/C", some 5⟩, [⟨.duty, "rental company", "make material stating purchase not required available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/D", some 6⟩, [⟨.duty, "rental company", "make material describing claims filing process available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 7⟩, [⟨.duty, "rental company", "file and obtain director approval for material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 8⟩, [⟨.duty, "rental company", "separately disclose insurance price in rental agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 9⟩, [⟨.duty, "rental company", "conduct training program for employees and agents", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rental company", "file training syllabus annually for director approval", [], [], "annually", "", "", [], ""⟩,
        ⟨.duty, "rental company", "certify annually that personnel completed training", [], [], "annually", "", "", [], ""⟩,
        ⟨.duty, "rental company", "certify annually that personnel receive continuing education", [], [], "annually", "", "", [], ""⟩,
        ⟨.power, "Department of Consumer and Business Services", "audit rental company compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 10⟩, [⟨.prohibition, "rental company", "hold self, employees or agents out as insurers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 11⟩, [⟨.duty, "rental company", "offer insurance only incidental to vehicle rental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 12⟩, [⟨.duty, "rental company", "designate executive as statewide filing officer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s744_858 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "director", "revoke or suspend license or impose penalties", ["unauthorized sales or violations of 744.856"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "Insurance Code", "applies to rental companies with limited licenses", [], ["rendered inapplicable by statute or rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "director", "adopt rules implementing ORS 744.850 to 744.858", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s744_860 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "insurer", "insurer, surplus lines insurer, or insurance producer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "licensee", "owner receiving limited license under 744.860-744.870", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.definition, "occupant", "meaning given in ORS 87.685", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.definition, "owner", "meaning given in ORS 87.685", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.definition, "personal property", "movable property not affixed to land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.definition, "self-service storage facility", "meaning given in ORS 87.685", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s744_862 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1/a", some 1⟩, [⟨.prohibition, "owner", "sell insurance to occupant without limited license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.exemption, "owner", "license not required", ["displays materials without selling or benefiting"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.permission, "owner", "apply to director for limited license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "apply on form specified by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 5⟩, [⟨.duty, "owner", "disclose self-service storage facility addresses in application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "certify owner status for each disclosed facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 6⟩, [⟨.permission, "licensee", "sell insurance at additional facility", ["notifies director 30 days prior"], [], "30 days before selling", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 7⟩, [⟨.duty, "licensee", "notify director of cessation of insurance sales", [], [], "within 30 days after", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/d", some 8⟩, [⟨.power, "director", "condition license on selling only at disclosed facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/a", some 10⟩, [⟨.power, "director", "issue limited license to owner", ["satisfied with information and disclosures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 11⟩, [⟨.effect, "limited license", "authorizes selling insurance at all disclosed facilities", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "licensee", "separate limited license for each facility not needed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 10, some 11]⟩

noncomputable def c_s744_864 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.permission, "licensee", "sell insurance described in subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.permission, "licensee", "sell insurance incident to storage space rental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.permission, "licensee", "sell insurance complying with subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 4⟩, [⟨.permission, "licensee", "sell storage personal property loss insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 6⟩, [⟨.duty, "licensee", "provide director-approved written disclosure material", ["offering insurance to occupant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a/A", some 7⟩, [], true⟩,
    ⟨⟨x20, "3/a/B", some 8⟩, [], true⟩,
    ⟨⟨x20, "3/a/C", some 9⟩, [], true⟩,
    ⟨⟨x20, "3/a/D", some 10⟩, [], true⟩,
    ⟨⟨x20, "3/a/E", some 11⟩, [], true⟩,
    ⟨⟨x20, "3/b", some 12⟩, [⟨.duty, "licensee", "provide evidence of coverage on approved form", ["completing insurance sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 13⟩, [⟨.permission, "licensee", "sell only authorized insurer's insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 14⟩, [⟨.prohibition, "licensee", "represent self as licensed insurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s744_866 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "licensee", "provide employee or agent training program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "licensee", "submit training outline and materials annually", [], [], "each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "licensee", "certify annually employees completed training", [], [], "each year; before selling insurance", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.exemption, "trained employee or agent", "continuing education in covered topics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 5⟩, [⟨.power, "director", "audit licensee compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 7⟩, [⟨.power, "employee or agent", "act on licensee's behalf and supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 8⟩, [⟨.effect, "agent or employee conduct", "deemed conduct of licensee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8]⟩

noncomputable def c_s744_868 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "director", "suspend or revoke limited license", ["licensee sells unpermitted insurance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "director", "suspend or revoke limited license", ["owner sells insurance without license"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.power, "director", "suspend or revoke limited license", ["owner or licensee violates chapter"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 4⟩, [⟨.power, "director", "suspend or revoke license by facility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s744_870 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.permission, "insurer or licensee", "pay or receive commission or fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.permission, "licensee or owner", "pay bonus not depending on sales", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s744_872 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "director", "adopt rules implementing ORS 744.860-744.870", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s744_991 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.penalty, "violator of ORS 744.369", "punishable as theft or forgery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.penalty, "person convicted", "ordered to pay restitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.exemption, "owner", "penalties of this section", [], ["ORS 744.369 (8) to (16)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s744_992 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.penalty, "violator", "civil penalties and cease and desist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "director", "seek injunction and restraining orders", ["person violates specified statutes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.right, "damaged person", "bring civil action against violator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.effect, "life settlement purchase agreement", "voidable and subject to rescission", ["violation attendant to execution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.exemption, "owner", "enforcement and penalties of section", [], ["ORS 744.369 (8) to (16)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s744_994 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "adjuster", "meaning given in ORS 744.502", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.definition, "insurance consultant", "meaning given in ORS 744.602", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.definition, "licensee", "licensed adjuster, consultant or producer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.power, "director", "investigate or discipline despite license expiration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "revise or vacate suspension or revocation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s744_738, c_s744_740, c_s744_800, c_s744_802, c_s744_804, c_s744_806, c_s744_808, c_s744_810, c_s744_812, c_s744_814, c_s744_816, c_s744_818, c_s744_820, c_s744_850, c_s744_852, c_s744_854, c_s744_856, c_s744_858, c_s744_860, c_s744_862, c_s744_864, c_s744_866, c_s744_868, c_s744_870, c_s744_872, c_s744_991, c_s744_992, c_s744_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s744_738, c_s744_740, c_s744_800, c_s744_802, c_s744_804, c_s744_806, c_s744_808, c_s744_810, c_s744_812, c_s744_814, c_s744_816, c_s744_818, c_s744_820, c_s744_850, c_s744_852, c_s744_854, c_s744_856, c_s744_858, c_s744_860, c_s744_862, c_s744_864, c_s744_866, c_s744_868, c_s744_870, c_s744_872, c_s744_991, c_s744_992, c_s744_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T744.N1
