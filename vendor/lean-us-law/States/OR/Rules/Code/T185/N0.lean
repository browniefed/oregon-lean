import UsLaw.Kernel.Norm
import States.OR.Code.T185.S0

namespace States.OR.Rules.Code.T185.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T185.«s185.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T185.«s185.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T185.«s185.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T185.«s185.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T185.«s185.110»
noncomputable abbrev x5 : Sec := States.OR.Code.T185.«s185.130»
noncomputable abbrev x6 : Sec := States.OR.Code.T185.«s185.140»
noncomputable abbrev x7 : Sec := States.OR.Code.T185.«s185.150»
noncomputable abbrev x8 : Sec := States.OR.Code.T185.«s185.155»
noncomputable abbrev x9 : Sec := States.OR.Code.T185.«s185.170»
noncomputable abbrev x10 : Sec := States.OR.Code.T185.«s185.190»
noncomputable abbrev x11 : Sec := States.OR.Code.T185.«s185.200»
noncomputable abbrev x12 : Sec := States.OR.Code.T185.«s185.225»
noncomputable abbrev x13 : Sec := States.OR.Code.T185.«s185.230»
noncomputable abbrev x14 : Sec := States.OR.Code.T185.«s185.310»
noncomputable abbrev x15 : Sec := States.OR.Code.T185.«s185.320»
noncomputable abbrev x16 : Sec := States.OR.Code.T185.«s185.330»
noncomputable abbrev x17 : Sec := States.OR.Code.T185.«s185.410»
noncomputable abbrev x18 : Sec := States.OR.Code.T185.«s185.420»
noncomputable abbrev x19 : Sec := States.OR.Code.T185.«s185.430»
noncomputable abbrev x20 : Sec := States.OR.Code.T185.«s185.510»
noncomputable abbrev x21 : Sec := States.OR.Code.T185.«s185.520»
noncomputable abbrev x22 : Sec := States.OR.Code.T185.«s185.530»
noncomputable abbrev x23 : Sec := States.OR.Code.T185.«s185.540»
noncomputable abbrev x24 : Sec := States.OR.Code.T185.«s185.550»
noncomputable abbrev x25 : Sec := States.OR.Code.T185.«s185.610»
noncomputable abbrev x26 : Sec := States.OR.Code.T185.«s185.620»
noncomputable abbrev x27 : Sec := States.OR.Code.T185.«s185.625»
noncomputable abbrev x28 : Sec := States.OR.Code.T185.«s185.650»

noncomputable def c_s185_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "Oregon Advocacy Commissions Office", "established to provide administrative support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s185_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Oregon Advocacy Commissions Office", "be staffed by executive director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive director", "perform duties, functions and powers of office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "board", "establish qualifications for and appoint executive director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.right, "executive director", "receive salary prescribed by law or board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.effect, "executive director", "is in unclassified service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.duty, "executive director", "provide administrative support to each commission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "executive director", "employ necessary persons, prescribe duties and compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s185_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "Oregon Advocacy Commissions Office", "utilize administrative assistance of BOLI", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Advocacy Commissions Office", "pay BOLI negotiated proportionate share of cost", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "Oregon Advocacy Commissions Office Account", "established in General Fund of State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "appropriated continuously to office for designated commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "office and served commissions", "accept contributions of funds and assistance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "office and served commissions", "deposit received funds in office account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s185_110 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "advocate self-help group", "organized group of individuals with disabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "consumer", "individual with disability using disability services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.definition, "individual with disability", "anyone with substantially limiting physical/mental impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.definition, "individual with disability", "anyone with record of such impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [⟨.definition, "individual with disability", "anyone regarded as having such impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.definition, "sign language interpreter", "person readily able to interpret for deaf", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s185_130 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "Oregon Disabilities Commission", "created within Department of Human Services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint 15 members for two consecutive terms", [], [], "", "15 members, max 2 terms", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Governor", "request and consider recommendations before appointments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Governor", "appoint diverse members, majority with disabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s185_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "Oregon Disabilities Commission", "advise DHS, OHA, Governor, legislature on services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "Oregon Disabilities Commission", "advise officials and managers on equity issues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.prohibition, "Oregon Disabilities Commission", "impinge upon authority of other commissions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Disabilities Commission", "act as coordinating link among organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s185_150 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "Oregon Disabilities Commission", "identify and hear concerns of disabled individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.permission, "Oregon Disabilities Commission", "publicize needs and concerns of disabled individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.permission, "Oregon Disabilities Commission", "advise DHS, Governor, legislature on service improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.permission, "Oregon Disabilities Commission", "advise local government agencies on disability matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.permission, "Oregon Disabilities Commission", "submit annual Governor and biennial legislative reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.permission, "Oregon Disabilities Commission", "study and report on agency programs/budgets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.permission, "Oregon Disabilities Commission", "inform disabled individuals on rehabilitation and employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.permission, "Oregon Disabilities Commission", "cooperate with interest groups and encourage employers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 8⟩, [⟨.permission, "Oregon Disabilities Commission", "assist local committees and foster equitable climate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 9⟩, [⟨.permission, "Oregon Disabilities Commission", "promote continuous education program to employers/public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11", some 10⟩, [⟨.permission, "Oregon Disabilities Commission", "promote continuous employment placement information program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "12", some 11⟩, [⟨.permission, "Oregon Disabilities Commission", "coordinate President's Committee programs and public recognition", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s185_155 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Oregon Disabilities Commission", "monitor barrier elimination progress of higher-ed institutions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "higher education institutions", "consult commission if access priorities significantly revised", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Disabilities Commission", "recommend revision of needs or priorities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_170 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "employer", "retaliate against commission member for legislative testimony", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_190 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Oregon Disabilities Commission", "meet at determined place, date and hour", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Disabilities Commission", "meet at call of chair or majority", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of commission members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩,
        ⟨.power, "chairperson", "exercise powers necessary for functions of office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_200 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "Oregon Disabilities Commission members", "receive compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Disabilities Commission", "compensate travel and per diem for employees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_225 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "State Board of Education", "adopt rules on school sign language interpreters", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Board of Education", "consult with advisory committee and DHS Director", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_230 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "public agency", "contract with DHS for interpreter services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Department of Human Services", "contract with certified sign language interpreters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s185_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "Commission on Hispanic Affairs equity policy declared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Commission on Hispanic Affairs", "make recommendations to Governor and report biennially", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s185_320 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Senate President and House Speaker", "each appoint one legislator to Hispanic Commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint nine confirmed resident members geographically diverse", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "gubernatorial appointees", "serve four-year terms", [], [], "", "4-year terms", "", [], ""⟩,
        ⟨.effect, "legislative members", "serve two-year terms", [], [], "", "2-year terms", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "commission members", "elect chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "majority of commission members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.duty, "appointing authorities", "ensure representation of Hispanics in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.right, "nonlegislator members", "receive compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.right, "legislator members", "receive compensation and expenses under ORS 171.072", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s185_330 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Commission on Hispanic Affairs", "monitor existing programs and legislation for Hispanics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "Commission on Hispanic Affairs", "research Hispanic community issues and recommend actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "Commission on Hispanic Affairs", "maintain liaison between Hispanic community and government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.duty, "Commission on Hispanic Affairs", "assist Governor on equity-focused initiatives as requested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.duty, "Commission on Hispanic Affairs", "encourage Hispanic representation on boards and commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 5⟩, [⟨.duty, "Commission on Hispanic Affairs", "meet annually in joint meeting with commissions", [], [], "at least annually", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s185_410 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "Commission on Black Affairs equity policy declared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Commission on Black Affairs", "make recommendations to Governor and report biennially", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s185_420 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Senate President and House Speaker", "each appoint one legislator to Black Commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint nine confirmed resident members geographically diverse", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "gubernatorial appointees", "serve four-year terms", [], [], "", "4-year terms", "", [], ""⟩,
        ⟨.effect, "legislative members", "serve two-year terms", [], [], "", "2-year terms", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "commission members", "elect chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.effect, "majority of commission members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.duty, "appointing authorities", "ensure representation of Blacks in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.right, "nonlegislator members", "receive compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 6⟩, [⟨.right, "legislator members", "receive compensation and expenses under ORS 171.072", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s185_430 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Commission on Black Affairs", "monitor existing programs and legislation for Blacks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "Commission on Black Affairs", "research Black community issues and recommend actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "Commission on Black Affairs", "assist Governor on equity-focused initiatives as requested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "Commission on Black Affairs", "maintain liaison between Black community and government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.duty, "Commission on Black Affairs", "encourage Black representation on boards and commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.duty, "Commission on Black Affairs", "meet annually in joint meeting with commissions", [], [], "at least annually", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s185_510 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "Commission for Women equity policy declared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "Commission for Women", "submit biennial report to Governor on issues", [], [], "commencement of each biennium", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s185_520 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Senate President and House Speaker", "each appoint one legislator to Women Commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint nine confirmed resident members geographically diverse", [], [], "", "9 members", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "gubernatorial appointees", "serve four-year terms", [], [], "", "4-year terms", "", [], ""⟩,
        ⟨.effect, "legislative members", "serve two-year terms", [], [], "", "2-year terms", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "commission members", "elect chairperson and vice chairperson annually", [], [], "terms of one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "commission members", "meet at call of chairperson", [], [], "at least 3 times annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.power, "Commission for Women", "receive and accept funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s185_530 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Commission for Women", "establish ad hoc study committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "chairperson of commission", "appoint ad hoc chairpersons with commission approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.exemption, "ad hoc committee membership", "not limited to commission members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "Commission for Women", "determine functioning period at committee creation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.effect, "ad hoc committee members", "designated as consultants to full commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s185_540 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "Commission for Women", "analyze status of women and men under laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "Commission for Women", "monitor implementation of women's legal rights laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "Commission for Women", "educate women about legal rights and responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 5⟩, [⟨.duty, "Commission for Women", "work for equity in employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 6⟩, [⟨.duty, "Commission for Women", "evaluate methods for fuller employment options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 7⟩, [⟨.duty, "Commission for Women", "examine methods for greater employment opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a", some 9⟩, [⟨.duty, "Commission for Women", "evaluate progress in educational opportunities equity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 10⟩, [⟨.duty, "Commission for Women", "assist efforts informing women on opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 11⟩, [⟨.duty, "Commission for Women", "promote elimination of educational barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 12⟩, [⟨.duty, "Commission for Women", "assist Governor on equity-focused initiatives", ["requested"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/a", some 14⟩, [⟨.duty, "Commission for Women", "encourage women to pursue various roles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 15⟩, [⟨.duty, "Commission for Women", "promote recognition of contributions of women", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/c", some 16⟩, [⟨.duty, "Commission for Women", "promote valuation of work within home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/d", some 17⟩, [⟨.duty, "Commission for Women", "investigate family relationships detrimental to women", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 18⟩, [⟨.duty, "Commission for Women", "encourage women to seek office or appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 19⟩, [⟨.duty, "Commission for Women", "identify and address unique women's issues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8", some 20⟩, [⟨.duty, "Commission for Women", "meet annually in joint commissions meeting", [], [], "at least annually", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s185_550 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Oregon Advocacy Commissions Office", "pay nonlegislator members compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "Legislative Assembly", "pay legislator members compensation and expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s185_610 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.establishment, "State of Oregon", "Commission on Asian and Pacific Islander Affairs", [], [], "", "11 members", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint nine commission members", [], [], "", "", "subject to Senate confirmation; statewide representation", [], ""⟩,
        ⟨.duty, "President of the Senate", "appoint one Senator to commission", [], [], "", "1 Senator", "", [], ""⟩,
        ⟨.duty, "Speaker of the House", "appoint one Representative to commission", [], [], "", "1 Representative", "", [], ""⟩,
        ⟨.duty, "commission members", "be residents of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "commission member term of office", "four years", [], [], "", "4 years", "", [], ""⟩,
        ⟨.power, "original appointing authority", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "commission", "elect chairperson and vice chairperson", [], [], "term of one year", "", "", [], ""⟩,
        ⟨.power, "commission", "determine duties of officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.effect, "majority of commission members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/a", some 5⟩, [⟨.duty, "appointing authorities", "ensure ethnic representation of Asian Americans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/b", some 6⟩, [⟨.definition, "Asian and Pacific Islander Americans", "meaning given in ORS 185.620", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 7⟩, [⟨.duty, "Oregon Advocacy Commissions Office", "pay nonlegislator members compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 8⟩, [⟨.duty, "Legislative Assembly", "pay legislator members compensation and expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s185_620 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "identify economic barriers and advise state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "establish Asian and Pacific Islander Affairs Network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "identify and examine resident needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "compile information relating to resident services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "develop and sponsor service informational programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/f", some 6⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "assess state programs and make recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/g", some 7⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "serve as liaison to boards and commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/h", some 8⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "assist Governor on equity-focused initiatives", ["requested"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/i", some 9⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "submit biennial report to Governor", [], [], "beginning of each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/j", some 10⟩, [⟨.duty, "Commission on Asian and Pacific Islander Affairs", "meet annually in joint commissions meeting", [], [], "at least annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 11⟩, [⟨.definition, "Asian and Pacific Islander American", "resident of US of Asian/Pacific Islander ancestry", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s185_625 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.purpose, "Legislative Assembly", "work for equity and assess issues", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s185_650 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.establishment, "Department of Human Services", "Office of Immigrant and Refugee Advancement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "director", "supervise and control office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Human Services", "hire director through open hiring process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.establishment, "Office of Immigrant and Refugee Advancement", "staff member focused on community partnerships", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.establishment, "Office of Immigrant and Refugee Advancement", "staff member focused on data and research", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.establishment, "Office of Immigrant and Refugee Advancement", "staff member focused on administrative support", [], [], "", "at least 1", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 5⟩, [], true⟩,
    ⟨⟨x28, "3/a", some 6⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "advocate for and partner with statewide programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 7⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "collect data on immigrant and refugee populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/c", some 8⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "protect data and prevent unauthorized disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/d", some 9⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "track impacting state legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/e", some 10⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "ensure accurate racial and ethnic impact statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/f", some 11⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "advocate for federal resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/g", some 12⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "monitor and publish state investments", [], ["prohibited by law or rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/h", some 13⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "partner with other state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/i", some 14⟩, [⟨.duty, "Office of Immigrant and Refugee Advancement", "partner with community-based organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/j", some 15⟩, [⟨.power, "Office of Immigrant and Refugee Advancement", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def all : List Coverage := [c_s185_005, c_s185_010, c_s185_020, c_s185_025, c_s185_110, c_s185_130, c_s185_140, c_s185_150, c_s185_155, c_s185_170, c_s185_190, c_s185_200, c_s185_225, c_s185_230, c_s185_310, c_s185_320, c_s185_330, c_s185_410, c_s185_420, c_s185_430, c_s185_510, c_s185_520, c_s185_530, c_s185_540, c_s185_550, c_s185_610, c_s185_620, c_s185_625, c_s185_650]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s185_005, c_s185_010, c_s185_020, c_s185_025, c_s185_110, c_s185_130, c_s185_140, c_s185_150, c_s185_155, c_s185_170, c_s185_190, c_s185_200, c_s185_225, c_s185_230, c_s185_310, c_s185_320, c_s185_330, c_s185_410, c_s185_420, c_s185_430, c_s185_510, c_s185_520, c_s185_530, c_s185_540, c_s185_550, c_s185_610, c_s185_620, c_s185_625, c_s185_650].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T185.N0
