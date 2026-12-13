import UsLaw.Kernel.Norm
import States.OR.Code.T248.S0

namespace States.OR.Rules.Code.T248.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T248.«s248.002»
noncomputable abbrev x1 : Sec := States.OR.Code.T248.«s248.004»
noncomputable abbrev x2 : Sec := States.OR.Code.T248.«s248.005»
noncomputable abbrev x3 : Sec := States.OR.Code.T248.«s248.006»
noncomputable abbrev x4 : Sec := States.OR.Code.T248.«s248.007»
noncomputable abbrev x5 : Sec := States.OR.Code.T248.«s248.008»
noncomputable abbrev x6 : Sec := States.OR.Code.T248.«s248.009»
noncomputable abbrev x7 : Sec := States.OR.Code.T248.«s248.011»
noncomputable abbrev x8 : Sec := States.OR.Code.T248.«s248.012»
noncomputable abbrev x9 : Sec := States.OR.Code.T248.«s248.015»
noncomputable abbrev x10 : Sec := States.OR.Code.T248.«s248.017»
noncomputable abbrev x11 : Sec := States.OR.Code.T248.«s248.019»
noncomputable abbrev x12 : Sec := States.OR.Code.T248.«s248.021»
noncomputable abbrev x13 : Sec := States.OR.Code.T248.«s248.023»
noncomputable abbrev x14 : Sec := States.OR.Code.T248.«s248.024»
noncomputable abbrev x15 : Sec := States.OR.Code.T248.«s248.026»
noncomputable abbrev x16 : Sec := States.OR.Code.T248.«s248.027»
noncomputable abbrev x17 : Sec := States.OR.Code.T248.«s248.029»
noncomputable abbrev x18 : Sec := States.OR.Code.T248.«s248.031»
noncomputable abbrev x19 : Sec := States.OR.Code.T248.«s248.033»
noncomputable abbrev x20 : Sec := States.OR.Code.T248.«s248.035»
noncomputable abbrev x21 : Sec := States.OR.Code.T248.«s248.043»
noncomputable abbrev x22 : Sec := States.OR.Code.T248.«s248.045»
noncomputable abbrev x23 : Sec := States.OR.Code.T248.«s248.072»
noncomputable abbrev x24 : Sec := States.OR.Code.T248.«s248.075»
noncomputable abbrev x25 : Sec := States.OR.Code.T248.«s248.085»
noncomputable abbrev x26 : Sec := States.OR.Code.T248.«s248.315»
noncomputable abbrev x27 : Sec := States.OR.Code.T248.«s248.355»
noncomputable abbrev x28 : Sec := States.OR.Code.T248.«s248.360»
noncomputable abbrev x29 : Sec := States.OR.Code.T248.«s248.370»
noncomputable abbrev x30 : Sec := States.OR.Code.T248.«s248.380»

noncomputable def c_s248_002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Committee office", "governing office created by central committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "County clerk", "county clerk or official in elections charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Elector", "individual qualified under Or. Const. art. II, s. 2", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Member", "individual registered as affiliated with political party", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s248_004 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "political party", "all powers of nonprofit corporation under 65.077", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "political party", "treated as nonprofit corporation for liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "officers and employees of party", "treated as nonprofit officers and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.effect, "member of governing body", "treated as nonprofit directors for liability", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "central committee members", "directors of party if designated governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.prohibition, "creditors of political party", "proceed against members for party liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.other, "this section", "does not affect PAC or candidate liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s248_005 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "political party", "insure widest fairest member representation by rule", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "political party", "adopt rules assuring fair open member participation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_006 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "affiliation of electors", "becomes major political party", ["at least 10 percent electors registered", "by 275th day before primary"], [], "", "10%", "", [], ""⟩,
        ⟨.effect, "affiliation of electors", "subject to ORS 248.007", [], [], "date SOS determines requirements satisfied", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "Secretary of State", "calculate electors using preceding general election abstract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "major political party", "satisfy 10 percent requirement", [], [], "not later than 275th day before primary", "10%", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.effect, "affiliation of electors", "ceases to be major political party", ["requirements not satisfied by 275th day", "on date SOS determines"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.duty, "Secretary of State", "determine monthly whether 10 percent threshold met", ["requested by unqualifying affiliation"], [], "at least once monthly", "10%", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "determine whether major party satisfied requirements", [], [], "on 271st day before each primary", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s248_007 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "major political party", "organize and select delegates in any manner", [], ["ORS 248.005"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "major political party", "ORS 248.012 to 248.315 and committeeperson rules", ["notified SOS of non-applicability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "ORS 248.012 to 248.315", "apply to major political party", ["notified SOS of intent or failed notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "major political party", "notify SOS if electing committeepersons only", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "major political party", "elect committeepersons under 248.015 uniformly", ["notified intent to elect committeepersons only"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "major political party", "notify SOS in writing of intent", [], [], "not later than 271st day before primary", "", "", [], ""⟩,
        ⟨.duty, "major political party", "file organizational documents with SOS", ["exempting from statutes or electing committeepersons"], [], "at same time notice given", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.duty, "major political party", "file operating statement or organizational documents", [], [], "between 271st-277th day before 3rd Tuesday May", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 6⟩, [⟨.duty, "major political party", "nominate non-party office candidates at primary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s248_008 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a/A", some 2⟩, [⟨.procedure, "affiliation of electors", "file petition signed by 1.5% gubernatorial voters", [], [], "", "", "with Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/B", some 3⟩, [⟨.procedure, "petition", "contain original signatures; be filed within two years", [], [], "within 2 years of prospective petition", "", "", [], ""⟩,
        ⟨.procedure, "petition", "state intention to form party; designate name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/C", some 4⟩, [⟨.duty, "chief sponsor", "file signed prospective petition before circulating", [], [], "before circulating petition", "", "", [], ""⟩,
        ⟨.duty, "chief sponsor", "declare whether persons will be paid signatures", [], [], "", "", "with prospective petition", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/C/i", some 5⟩, [⟨.duty, "chief sponsor", "notify filing officer if pay statement changes", [], [], "within 10 days of knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/C/ii", some 6⟩, [⟨.duty, "chief sponsor", "notify filing officer if nonpay statement changes", [], [], "within 10 days of knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/D", some 7⟩, [⟨.duty, "circulator", "certify witnessing each signature and elector belief", [], [], "", "", "on each signature sheet", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/E", some 8⟩, [⟨.duty, "Secretary of State", "verify required signature count by statistical sampling", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "accept petition containing under 100% required signatures", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "reject petition unless two samplings lack signatures", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "second sampling", "contain larger signature number than first sampling", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "employ professional assistance to determine sampling technique", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Secretary of State", "adopt ORS 250.105 statistical sampling technique", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 9⟩, [], true⟩,
    ⟨⟨x5, "1/b/A", some 10⟩, [⟨.procedure, "affiliation of electors", "poll 1% votes for presidential elector", [], [], "", "at least 1% votes", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B", some 11⟩, [⟨.procedure, "affiliation of electors", "poll 1% votes for statewide office", [], [], "", "at least 1% votes", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 12⟩, [⟨.permission, "minor political party", "nominate candidates at next general election", [], [], "next general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 13⟩, [⟨.prohibition, "filing officer", "accept nomination certificate without maintained status", [], ["maintained under subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 14⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 15⟩, [⟨.procedure, "minor political party", "maintain 0.25% registered electors as members", [], [], "between primary and 90th day", "0.25% registered electors", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b/A", some 17⟩, [⟨.procedure, "minor political party", "maintain 0.1% gubernatorial vote electors registered", [], [], "between primary and 90th day", "0.1% gubernatorial votes", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b/B", some 18⟩, [], true⟩,
    ⟨⟨x5, "4/b/B/i", some 19⟩, [⟨.procedure, "party candidate", "poll 1% votes for presidential elector", [], [], "at least once in 4 years", "at least 1% votes", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b/B/ii", some 20⟩, [⟨.procedure, "party candidate", "poll 1% votes for statewide office", [], [], "at least once in 4 years", "at least 1% votes", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 21⟩, [⟨.effect, "affiliation of electors", "ceases to be minor political party", [], [], "90th day before general election", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 22⟩, [⟨.duty, "Secretary of State", "determine monthly whether registration requirements satisfied", [], [], "between primary and 90th day", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 23⟩, [⟨.effect, "electors registered under old name", "not counted as members after name change", ["minor party changes name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 24⟩, [⟨.prohibition, "minor political party", "nominate another party's nominee to satisfy 1%", [], [], "", "", "same election", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 25⟩, [⟨.definition, "subsequent general election", "general election after first general election post-qualification", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s248_009 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "minor political party", "file nomination process organizational documents", [], [], "within 30 days of adoption", "", "", [], ""⟩,
        ⟨.duty, "minor political party", "provide equal opportunity to registered party members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "minor political party", "file changes to nomination organizational documents", [], [], "within 30 days of change", "", "", [], ""⟩,
        ⟨.duty, "minor political party", "nominate candidates only pursuant to organizational documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "minor political party", "file list of officers selected", [], [], "within 10 days of selection", "", "", [], ""⟩,
        ⟨.duty, "minor political party", "file copies of officer list changes", [], [], "within 10 days of change", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "minor political party", "publish convention notice in three local newspapers", [], [], "by 10th day before convention", "", "", [], ""⟩,
        ⟨.duty, "minor political party", "publish notice in one paper and publicize", ["fewer than 3 local newspapers"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "convention notice", "state time, place, and nominated offices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s248_011 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "elections official", "enforce ORS 248.005 or party rules", [], ["expressly required by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_012 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "committee chairperson", "notify entire membership of anticipated meeting", [], [], "by 6th day before meeting", "", "", [], ""⟩,
        ⟨.effect, "untimely meeting notice", "invalidates business of meeting", [], ["county committee organizational meeting"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_015 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "precinct committeeperson", "representative of major political party in precinct", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "major political party", "elect precinct committeeperson per 250 electors", [], [], "at primary election", "", "", [], ""⟩,
        ⟨.right, "political party members", "elect at least two committeepersons per precinct", [], [], "", "not less than 2", "", [], ""⟩,
        ⟨.prohibition, "person", "hold precinct committeeperson office in multiple precincts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.permission, "major party member", "become candidate for precinct committeeperson", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "declarations for committeeperson", "exempt from ORS 249.031(1)(i)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.permission, "180-day party member", "be elected as committeeperson by write-in", [], [], "", "", "qualifying precincts", [], ""⟩,
        ⟨.duty, "member elected by write-in", "meet write-in requirements of statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.effect, "unreceived three votes", "no election and committeeperson office vacant", [], [], "", "at least 3 votes", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.effect, "term of office", "from 35th day post-primary until next 35th", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.effect, "precinct committeeperson", "not considered a public officer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s248_017 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "person turning 18", "eligible to file, run, and be elected", [], [], "", "", "precinct committeeperson", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.right, "person naturalized before deadline", "eligible to file, run, and be elected", [], [], "", "", "precinct committeeperson", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s248_019 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "person", "participate as write-in candidate by filing declaration", [], [], "by 8 p.m. on election date", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "write-in candidate", "state willingness to serve if elected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "write-in candidate", "request county elections official count write-in votes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "write-in candidate", "attest legal qualification to serve as committeeperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.duty, "county elections official", "determine whether person meets committeeperson qualifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county elections official", "record write-in votes received by qualified candidate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.effect, "no qualifying candidate", "precinct committeeperson position vacant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s248_021 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "elector", "nominate separate elector as write-in candidate", [], [], "by 8 p.m. on primary date", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [⟨.procedure, "write-in nomination", "certify same major political party membership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [⟨.procedure, "write-in nomination", "certify same county and House district residency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 4⟩, [⟨.procedure, "write-in nomination", "request official count write-in candidate votes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 5⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 6⟩, [⟨.effect, "nominated elector", "ineligible unless meeting ORS 248.015(4) qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 7⟩, [⟨.effect, "nominated elector", "ineligible unless receiving three or more votes", [], [], "", "3 or more votes", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s248_023 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "county elections official", "mail certificate of election to elected committeeperson", [], [], "by 27th day after primary", "", "", [], ""⟩,
        ⟨.duty, "county elections official", "mail Acceptance of Office form to write-in", [], [], "by 27th day after primary", "", "", [], ""⟩,
        ⟨.procedure, "Acceptance of Office form", "include signed statement of qualification to hold office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "person elected by write-in", "file signed Acceptance of Office form", [], [], "by 33rd day after primary", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "county elections official", "prepare and furnish elected committeeperson list", [], [], "by 35th day after primary", "", "", [], ""⟩,
        ⟨.duty, "county elections official", "declare other precinct committeeperson offices vacant", [], [], "by 35th day after primary", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s248_024 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "precinct committeeperson", "resign office by filing written notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "county elections official", "remove resigned committeeperson from list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "county elections official", "declare resigned office vacant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "county elections official", "notify appropriate county central committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 5⟩, [⟨.duty, "county central committee", "notify official of committeeperson change, death, nonresidency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a/A", some 6⟩, [], true⟩,
    ⟨⟨x14, "2/a/B", some 7⟩, [], true⟩,
    ⟨⟨x14, "2/a/C", some 8⟩, [], true⟩,
    ⟨⟨x14, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x14, "2/b/A", some 10⟩, [⟨.duty, "county elections official", "remove ineligible committeeperson from list", ["notification determined correct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/B", some 11⟩, [⟨.duty, "county elections official", "declare ineligible committeeperson office vacant", ["notification determined correct"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s248_026 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "county central committee", "fill committeeperson vacancy by selecting registered member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x15, "2", some 4⟩, [⟨.duty, "committee chairperson", "give written notice of selection to official", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proposed selection", "takes effect upon placement on committeeperson list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county elections official", "send written selection notice to person and committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 5⟩, [⟨.power, "county central committee", "remove selected precinct committeeperson at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.right, "selected committeeperson", "hold office for unexpired term with full powers", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 6⟩, [⟨.prohibition, "selected committeeperson", "vote on county committee officers at organizational meeting", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "selected committeeperson", "vote to fill committee office vacancy after meeting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s248_027 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.right, "precinct committeeperson", "continue on county committee through regular term", ["precinct combined, consolidated or abolished"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_029 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "ORS 249 recall provisions", "apply to precinct committeeperson recall election", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "party members", "recall committeeperson by signed petition", [], [], "", "at least 25% voting members", "", [], ""⟩,
        ⟨.procedure, "recall petition", "state recall reasons in at most 200 words", [], [], "", "at most 200 words", "", [], ""⟩,
        ⟨.effect, "committeeperson resignation", "takes effect on date of resignation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county elections official", "order special recall election", ["committeeperson does not resign within 5 days"], [], "held within 25 days of petition", "", "", [], ""⟩,
        ⟨.procedure, "special recall election", "held in precinct as previously existed", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "recall ballot", "print recall reasons and committeeperson justification", [], [], "", "at most 200 words", "", [], ""⟩,
        ⟨.duty, "precinct committeeperson", "perform duties until special election result declared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "county central committee", "pay cost of recall election", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s248_031 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.establishment, "county precinct committeepersons", "constitute county central committee of their party", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county central committee", "adopt rules or resolutions for county party government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_033 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "county central committee", "hold organizational meeting at least every 25 months", [], [], "", "every 25 months", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "retiring county central committee", "file meeting notice with county elections official", [], [], "by 40th day before meeting", "", "", [], ""⟩,
        ⟨.duty, "retiring county central committee", "send copy of notice to state central committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "county elections official", "provide committeeperson contact list without charge", ["requested by county central committee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "retiring committee chairperson", "send notice copy to each committee member", [], [], "by 10th day before meeting", "", "", [], ""⟩,
        ⟨.power, "county central committee", "notify members by other means if bylaws permit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s248_035 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "officers of retiring committee", "make available property records and funds", [], [], "", "", "at organizational meeting", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "county central committee", "elect chairperson vice chairperson and officers", [], [], "", "", "at organizational meeting", [], ""⟩,
        ⟨.exemption, "persons elected to offices", "need not be committee members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county central committee", "determine term of each office", [], [], "", "", "", [], ""⟩,
        ⟨.power, "newly elected precinct committeeperson", "vote on election of officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.duty, "elected chairperson", "send officer list to officials", [], [], "within 48 hours of election", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.power, "committeeperson or appointee", "vote to fill committee office vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chairperson", "obtain committee member list", [], [], "immediately before vacancy election meeting", "", "", [], ""⟩,
        ⟨.effect, "committee member list", "determines eligibility to vote on vacancy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s248_043 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "retiring state committee chairperson", "appoint temporary county committee chairperson", ["county committee fails to meet"], [], "", "", "", [], ""⟩,
        ⟨.duty, "temporary chairperson", "call meeting and organize committee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "temporary chairperson", "appoint members to committeeperson vacancies", ["no precinct committeeperson elected"], [], "", "", "", [], ""⟩,
        ⟨.power, "central committee", "remove appointed committeeperson at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed committeeperson", "holds office for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "temporary chairperson", "notify county elections official of appointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county elections official", "place appointee on committeepersons list", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_045 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "proxies", "participate at county committee meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "county central committee", "adopt amend or repeal party bylaws", [], [], "", "", "county central committee meeting", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "county central committee", "select executive committee and delegate powers", [], [], "", "", "by bylaw or resolution", [], ""⟩,
        ⟨.prohibition, "county central committee", "delegate power to elect committee officers", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "executive committee", "exercise power to elect committee officers", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "executive committee members", "need not be central committee members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.power, "county central committee", "grant participation voting privileges to officeholder", [], ["ORS 248.035 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.power, "county central committee", "grant privileges to primary nominee", [], ["ORS 248.035 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 5⟩, [⟨.power, "county central committee", "grant privileges to executive committee member", [], ["ORS 248.035 (3)"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s248_072 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "state central committee", "is highest party authority in state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state central committee", "adopt rules for party government", [], ["controlled by laws of state"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s248_075 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.establishment, "state central committee", "consists of delegates from county committees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county central committee", "entitled to additional delegate", ["remainder exceeds 7500"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county central committee", "select delegates and equal alternate delegates", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "alternate delegate", "attend meeting when delegate unable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "party rule", "determine organizational meeting date", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "retiring state central committee", "send meeting notice to members", [], [], "not later than sixth day", "", "", [], ""⟩,
        ⟨.power, "retiring state central committee", "notify members by other means", ["permitted by bylaws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "retiring state committee chairperson", "send meeting notice to county committees", [], [], "not later than 45th day", "", "", [], ""⟩,
        ⟨.prohibition, "state central committee", "reorganize without mailing notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.permission, "appointed temporary chairperson", "act as sole county delegate", ["county committee fails to organize"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.power, "19 county committee chairpersons", "call organizational meeting by petition", ["retiring state committee omits notice"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "state time date and place", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioners", "send petition copy to officers", [], [], "not later than sixth day", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "file petition copy with Secretary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s248_085 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.duty, "officers of retiring committee", "deliver property records and funds", [], [], "", "", "at organizational meeting", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.duty, "state central committee", "elect chairperson vice chairperson and officers", [], [], "", "", "at organizational meeting", [], ""⟩,
        ⟨.exemption, "persons elected to offices", "need not be committee members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state central committee", "determine term of each office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.duty, "state central committee", "adopt amend or repeal bylaws", [], [], "", "", "at organizational meeting", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 4⟩, [⟨.power, "state central committee", "select executive committee and delegate powers", [], [], "", "", "by bylaw or resolution", [], ""⟩,
        ⟨.exemption, "executive committee members", "need not be central committee members", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state central committee", "delegate power to fill office vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "executive committee", "exercise power to fill office vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state central committee", "provide for temporary vacancy appointments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s248_315 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "major political party", "select national convention delegates", [], [], "after presidential preference primary", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.procedure, "major political party", "select delegates pursuant to party rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.procedure, "major political party", "proportion delegates to primary votes received", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "selected delegate", "pledge continuous support for candidate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.effect, "pledge", "terminates when candidate nominated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.effect, "pledge", "terminates when votes fall below 35%", [], [], "", "35%", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 5⟩, [⟨.effect, "pledge", "terminates when candidate releases delegate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/d", some 6⟩, [⟨.effect, "pledge", "terminates after two nominating ballots", [], [], "", "2 ballots", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s248_355 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "nominating political party", "select presidential elector candidates", [], [], "", "number of Senators and Representatives", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "selected elector candidate", "sign pledge to vote for nominees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "prescribe form of candidate pledge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "political party", "certify selected candidates to Secretary", [], [], "not later than 70th day", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s248_360 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "electors of this state", "elect presidential electors at general election", [], [], "", "Senators and Representatives in Congress", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.prohibition, "county elections official", "print elector names on general ballot", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "vote for presidential candidates", "counts as vote for supporting electors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "filing officer", "state elector voting rule on ballot", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s248_370 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "presidential electors", "convene at State Capitol", [], [], "first Tuesday after second Wednesday", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "establish convening time by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "Governor and Secretary", "issue certificate of ascertainment of appointment", [], [], "not later than six days", "", "", [], ""⟩,
        ⟨.procedure, "certificate of ascertainment", "contain security features verifying authenticity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "determine security features by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "present electors", "fill elector vacancy by voice vote", [], [], "", "", "at convening", [], ""⟩,
        ⟨.duty, "Governor and Secretary", "issue amended certificate of ascertainment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.duty, "vacancy candidate", "sign pledge required under ORS 248.355", [], [], "prior to voice vote", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.duty, "electors", "take and subscribe to oath", [], [], "when all electors appeared", "", "", [], ""⟩,
        ⟨.duty, "electors", "perform federally required elector duties", [], [], "following taking of oath", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 5⟩, [⟨.duty, "Secretary of State", "preside over convening and administer duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s248_380 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.right, "attending and voting elector", "receive mileage expenses from state", [], [], "", "rate allowed to legislators", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s248_002, c_s248_004, c_s248_005, c_s248_006, c_s248_007, c_s248_008, c_s248_009, c_s248_011, c_s248_012, c_s248_015, c_s248_017, c_s248_019, c_s248_021, c_s248_023, c_s248_024, c_s248_026, c_s248_027, c_s248_029, c_s248_031, c_s248_033, c_s248_035, c_s248_043, c_s248_045, c_s248_072, c_s248_075, c_s248_085, c_s248_315, c_s248_355, c_s248_360, c_s248_370, c_s248_380]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s248_002, c_s248_004, c_s248_005, c_s248_006, c_s248_007, c_s248_008, c_s248_009, c_s248_011, c_s248_012, c_s248_015, c_s248_017, c_s248_019, c_s248_021, c_s248_023, c_s248_024, c_s248_026, c_s248_027, c_s248_029, c_s248_031, c_s248_033, c_s248_035, c_s248_043, c_s248_045, c_s248_072, c_s248_075, c_s248_085, c_s248_315, c_s248_355, c_s248_360, c_s248_370, c_s248_380].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T248.N0
