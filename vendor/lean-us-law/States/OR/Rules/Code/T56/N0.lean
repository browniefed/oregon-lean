import UsLaw.Kernel.Norm
import States.OR.Code.T56.S0

namespace States.OR.Rules.Code.T56.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T56.«s56.006»
noncomputable abbrev x1 : Sec := States.OR.Code.T56.«s56.014»
noncomputable abbrev x2 : Sec := States.OR.Code.T56.«s56.016»
noncomputable abbrev x3 : Sec := States.OR.Code.T56.«s56.018»
noncomputable abbrev x4 : Sec := States.OR.Code.T56.«s56.022»
noncomputable abbrev x5 : Sec := States.OR.Code.T56.«s56.023»
noncomputable abbrev x6 : Sec := States.OR.Code.T56.«s56.025»
noncomputable abbrev x7 : Sec := States.OR.Code.T56.«s56.035»
noncomputable abbrev x8 : Sec := States.OR.Code.T56.«s56.037»
noncomputable abbrev x9 : Sec := States.OR.Code.T56.«s56.041»
noncomputable abbrev x10 : Sec := States.OR.Code.T56.«s56.050»
noncomputable abbrev x11 : Sec := States.OR.Code.T56.«s56.060»
noncomputable abbrev x12 : Sec := States.OR.Code.T56.«s56.080»
noncomputable abbrev x13 : Sec := States.OR.Code.T56.«s56.100»
noncomputable abbrev x14 : Sec := States.OR.Code.T56.«s56.110»
noncomputable abbrev x15 : Sec := States.OR.Code.T56.«s56.140»
noncomputable abbrev x16 : Sec := States.OR.Code.T56.«s56.160»
noncomputable abbrev x17 : Sec := States.OR.Code.T56.«s56.180»
noncomputable abbrev x18 : Sec := States.OR.Code.T56.«s56.185»
noncomputable abbrev x19 : Sec := States.OR.Code.T56.«s56.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T56.«s56.203»
noncomputable abbrev x21 : Sec := States.OR.Code.T56.«s56.204»
noncomputable abbrev x22 : Sec := States.OR.Code.T56.«s56.206»
noncomputable abbrev x23 : Sec := States.OR.Code.T56.«s56.209»

noncomputable def c_s56_006 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "Office", "Office of Secretary of State", [], [], "", "", "referring to unit directed by Secretary", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_014 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "Secretary of State", "is filing officer for specified chapters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "Secretary of State duties", "apply to specified chapters and statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s56_016 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.permission, "person", "deliver document by electronic facsimile transmission", ["original document otherwise acceptable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.permission, "person", "deliver document reproduction for filing", ["original document otherwise acceptable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.exemption, "delivered document", "need not include true copy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "return acknowledgment of filing to entity", [], [], "after filing delivered document", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 6⟩, [⟨.effect, "subsection (1)", "applies only where Secretary is filing officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 8⟩, [⟨.power, "Secretary of State", "specify method for sending notice by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "permit filer to elect notice method", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "send notice by mail", [], ["filer elects specified method"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 9⟩, [⟨.power, "Secretary of State", "specify election form format and manner by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 10⟩, [⟨.prohibition, "Secretary of State", "send dissolution suspension or revocation notice non-mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 11⟩, [⟨.power, "Secretary of State", "establish fees for notices by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s56_018 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Secretary of State", "organize and reorganize Office for registry functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Secretary of State", "appoint subordinate officers prescribe duties fix compensation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "officers and employees", "reasonable and necessary travel expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s56_022 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Secretary of State", "carry out business registry functions and duties", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "promulgate rules governing document filing and retention", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_023 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "Secretary of State", "accept financial-implying name without Director approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.exemption, "Secretary of State", "prohibition on accepting financial-implying name", ["Secretary satisfied context not misleading"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s56_025 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Secretary of State", "designate clerks deputies or assistants to sign", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "signed paper or document", "same force and effect as if Secretary signed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_035 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "filer", "include written declaration under penalties of perjury", ["document required to be verified"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "filer", "notary acknowledgment not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.permission, "Secretary of State", "verify listed business addresses are physical streets", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Secretary of State", "accept CMRA address as principal office", ["principal executive offices share CMRA street"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "verify registered agent address is physical street", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "Secretary of State", "protect physical street address from public disclosure", ["address matches CMRA", "person requests protection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s56_037 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "Secretary of State", "refuse document containing unredacted personal numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "redacted", "truncated so at most last four digits accessible", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s56_041 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.establishment, "State Treasury", "Operating Account established in General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Secretary of State", "pay net registry revenues to State Treasurer", [], [], "at least monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.appropriation, "Operating Account moneys", "continuously appropriated to Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "Secretary of State", "determine monthly registry filings and fees", [], [], "end of each month", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "deposit remaining fee moneys in General Fund", [], [], "monthly after deducting expenses and reserve", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund deposits", "available for general governmental expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s56_050 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "certified copies of records", "received in evidence as original", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Secretary of State", "keep books of business registry acts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_080 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.permission, "Secretary of State", "withdraw certificate or document on original grounds", [], ["subsections (2) to (5)", "ORS chapter 647"], "within one year after filing", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "include statement of reason for withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "Secretary of State", "withdraw prematurely or mistakenly submitted document", ["submitter advises office with authority statement"], [], "within one year after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.permission, "Secretary of State", "withdraw document submitted in error", ["authorized representative submits notarized affidavit"], [], "within one year after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.permission, "Secretary of State", "withdraw certificate or document without notice", ["fee paid by NSF check"], [], "", "", "", [], ""⟩,
        ⟨.effect, "withdrawal for NSF check", "retroactive to filing date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "Secretary of State", "withdraw certificate or document", ["final order establishes violation of banking laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.right, "affected person", "seek review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.effect, "document withdrawal", "retroactive to filing date; no liability relief", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Secretary of State", "not required to refund fees for withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 7⟩, [⟨.duty, "Secretary of State", "withdraw document at written request of filer", ["filer requests before delayed effective date"], [], "", "", "", [], ""⟩,
        ⟨.effect, "withdrawn document", "has no further effect; treated as unfiled", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requesting person", "accompany request with authority statement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s56_100 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.exemption, "electronic data processing programs", "not public records under ORS 192.311-192.478", [], ["Secretary of State provides by rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "electronic media for registry documents", "not public records under ORS 192.311-192.478", [], ["Secretary of State provides by rule"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s56_110 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "section", "applies to certificates and filed registry documents", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified certificates and document copies", "prima facie evidence of facts stated", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate of compliance or facts", "prima facie evidence of facts stated", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_140 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 5⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/f", some 6⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/g", some 7⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/h", some 8⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 9⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 11⟩, [], true⟩,
    ⟨⟨x15, "3/a/A", some 12⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $275 fee", [], ["paragraph (b)"], "", "$275", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a/B", some 13⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $275 fee", [], ["paragraph (b)"], "", "$275", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a/C", some 14⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $275 fee", [], ["paragraph (b)"], "", "$275", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 15⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $100 fee", ["eligible Indian tribe entity files with certificate"], [], "", "$100", "", [], ""⟩,
        ⟨.power, "Secretary of State", "specify certificate type form and format by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 16⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $50 fee for other documents", [], ["subsections (1)-(3)", "ORS 65.787 (6)"], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 17⟩, [⟨.power, "Secretary of State", "establish copying and certification fees by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/a", some 18⟩, [], true⟩,
    ⟨⟨x15, "5/b", some 19⟩, [], true⟩,
    ⟨⟨x15, "6", some 20⟩, [⟨.duty, "Secretary of State", "collect nonrefundable $20 fee for process service", [], [], "", "$20", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 21⟩, [⟨.power, "Secretary of State", "waive business registry fee charge or interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 22⟩, [⟨.power, "Secretary of State", "establish and collect reasonable fees by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8/a", some 23⟩, [], true⟩,
    ⟨⟨x15, "8/b", some 24⟩, [], true⟩,
    ⟨⟨x15, "8/c", some 25⟩, [], true⟩,
    ⟨⟨x15, "8/d", some 26⟩, [], true⟩,
    ⟨⟨x15, "8/e", some 27⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s56_160 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Secretary of State", "establish petty cash fund up to $300", [], [], "", "up to $300", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s56_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.establishment, "Office of Secretary of State", "Business Registration Information Center established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.duty, "Center", "develop system for registration requirement information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "Center", "establish business portal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.duty, "Center", "advertise and make portal and information available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 6⟩, [⟨.duty, "Center", "maintain One Stop Shop for Oregon Business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/A", some 7⟩, [], true⟩,
    ⟨⟨x17, "3/a/B", some 8⟩, [], true⟩,
    ⟨⟨x17, "3/a/C", some 9⟩, [], true⟩,
    ⟨⟨x17, "3/a/D", some 10⟩, [], true⟩,
    ⟨⟨x17, "3/a/E", some 11⟩, [], true⟩,
    ⟨⟨x17, "3/a/F", some 12⟩, [], true⟩,
    ⟨⟨x17, "3/a/G", some 13⟩, [], true⟩,
    ⟨⟨x17, "3/a/H", some 14⟩, [], true⟩,
    ⟨⟨x17, "3/a/I", some 15⟩, [], true⟩,
    ⟨⟨x17, "3/a/J", some 16⟩, [], true⟩,
    ⟨⟨x17, "3/a/K", some 17⟩, [], true⟩,
    ⟨⟨x17, "3/a/L", some 18⟩, [], true⟩,
    ⟨⟨x17, "3/b", some 19⟩, [⟨.duty, "state and local agencies", "cooperate with and assist Center", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 20⟩, [⟨.power, "Secretary of State", "adopt rules implementing subsection (3)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s56_185 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "Local agency", "every local government district or public agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.definition, "Small business", "business with 100 or fewer Oregon employees", [], [], "", "100 or fewer employees", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.definition, "State agency", "every state office department board or commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.duty, "Secretary of State", "maintain searchable Oregon License Directory database", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "make Directory available on Internet free", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 5⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 6⟩, [⟨.duty, "local and state agencies", "report licensing fee and processing time information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 7⟩, [⟨.duty, "local and state agencies", "update reported information annually", [], [], "July 1 to September 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [⟨.power, "Secretary of State", "adopt rules implementing this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s56_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "Business", "entity organized or operating for gain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "Local government", "meaning given in ORS 174.116", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.definition, "Small business", "business with 100 or fewer Oregon employees", [], [], "", "100 or fewer employees", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.definition, "State agency", "agency of executive department under ORS 174.112", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s56_203 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.establishment, "Office of Small Business Assistance", "established within Office of Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "employ and appoint necessary personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "Office of Small Business Assistance", "assist regulatory agencies to ensure comment means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "Office of Small Business Assistance", "work with state agencies facilitating interactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x20, "2/c/A", some 5⟩, [⟨.duty, "Office of Small Business Assistance", "recommend processes for receiving small business complaints", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c/B", some 6⟩, [⟨.duty, "Office of Small Business Assistance", "recommend processes for small business study participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c/C", some 7⟩, [⟨.duty, "Office of Small Business Assistance", "recommend processes identifying delays and resource inefficiencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c/D", some 8⟩, [⟨.duty, "Office of Small Business Assistance", "recommend processes for resolving dispute recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 9⟩, [⟨.duty, "Office of Small Business Assistance", "refer small business questions to appropriate resource", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 10⟩, [⟨.duty, "Office of Small Business Assistance", "work with small businesses and local governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/f", some 11⟩, [⟨.duty, "Office of Small Business Assistance", "identify and recommend improvements to local processes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 12⟩, [⟨.duty, "all state agencies", "cooperate with Office of Small Business Assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/a", some 14⟩, [⟨.exemption, "public records of office", "confidential and exempt from public disclosure", [], ["reports required under ORS 56.206"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 15⟩, [⟨.exemption, "communications with office", "confidential and exempt from disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/c", some 16⟩, [⟨.definition, "public record", "meaning given in ORS 192.311", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 17⟩, [⟨.power, "Secretary of State", "adopt rules implementing ORS 56.200 to 56.209", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s56_204 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Office of Small Business Assistance", "notify requester whether office will work", [], [], "within 30 days after request", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "Office of Small Business Assistance", "inform requester of work status upon inquiry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "Office of Small Business Assistance", "notify requester upon completing work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [⟨.permission, "Office of Small Business Assistance", "compile statistical data or reports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s56_206 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.permission, "Office of Small Business Assistance", "review and investigate small business complaints", [], ["provided in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint if alternative remedy expected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint outside jurisdiction of office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint delayed too long", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint without sufficient personal interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/e", some 6⟩, [⟨.prohibition, "Office of Small Business Assistance", "review trivial vexatious or bad-faith complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/f", some 7⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint when office resources insufficient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/g", some 8⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint when other complaints take precedence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/h", some 9⟩, [⟨.prohibition, "Office of Small Business Assistance", "review complaint subject to pending litigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 10⟩, [⟨.duty, "Office of Small Business Assistance", "notify complainant whether reviewing complaint", [], [], "within 30 days of receiving", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 11⟩, [], true⟩,
    ⟨⟨x22, "4/a", some 12⟩, [⟨.duty, "Office of Small Business Assistance", "inform complainant of status upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 13⟩, [], true⟩,
    ⟨⟨x22, "4/b/A", some 14⟩, [⟨.duty, "Office of Small Business Assistance", "inform complainant of conclusions and recommendations", [], [], "upon conclusion of review", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b/B", some 15⟩, [⟨.duty, "Office of Small Business Assistance", "provide complainant copy of report", [], [], "upon conclusion of review", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 16⟩, [⟨.power, "Office of Small Business Assistance", "recommend resolution of complaint to agency", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Office of Small Business Assistance", "contact agency heads Governor or public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/a", some 18⟩, [⟨.duty, "Office of Small Business Assistance", "prepare report containing conclusions and recommendations", [], [], "upon completing review and investigation", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/b", some 19⟩, [⟨.duty, "Office of Small Business Assistance", "provide preliminary report to subject agency", [], [], "before finalizing report", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/c", some 20⟩, [⟨.right, "state agency", "comment on preliminary report", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/d", some 21⟩, [⟨.effect, "final report", "include section containing agency comments", ["state agency comments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/e", some 22⟩, [⟨.duty, "Office of Small Business Assistance", "provide copies of final report to Secretary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s56_209 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "any person", "penalize complainant or participant in review", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person making complaint or participating", "free from employment penalties or denial", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s56_006, c_s56_014, c_s56_016, c_s56_018, c_s56_022, c_s56_023, c_s56_025, c_s56_035, c_s56_037, c_s56_041, c_s56_050, c_s56_060, c_s56_080, c_s56_100, c_s56_110, c_s56_140, c_s56_160, c_s56_180, c_s56_185, c_s56_200, c_s56_203, c_s56_204, c_s56_206, c_s56_209]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s56_006, c_s56_014, c_s56_016, c_s56_018, c_s56_022, c_s56_023, c_s56_025, c_s56_035, c_s56_037, c_s56_041, c_s56_050, c_s56_060, c_s56_080, c_s56_100, c_s56_110, c_s56_140, c_s56_160, c_s56_180, c_s56_185, c_s56_200, c_s56_203, c_s56_204, c_s56_206, c_s56_209].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T56.N0
