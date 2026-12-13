import UsLaw.Kernel.Norm
import States.OR.Code.T20.S0

namespace States.OR.Rules.Code.T20.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T20.«s20.075»
noncomputable abbrev x1 : Sec := States.OR.Code.T20.«s20.077»
noncomputable abbrev x2 : Sec := States.OR.Code.T20.«s20.080»
noncomputable abbrev x3 : Sec := States.OR.Code.T20.«s20.082»
noncomputable abbrev x4 : Sec := States.OR.Code.T20.«s20.083»
noncomputable abbrev x5 : Sec := States.OR.Code.T20.«s20.085»
noncomputable abbrev x6 : Sec := States.OR.Code.T20.«s20.094»
noncomputable abbrev x7 : Sec := States.OR.Code.T20.«s20.096»
noncomputable abbrev x8 : Sec := States.OR.Code.T20.«s20.097»
noncomputable abbrev x9 : Sec := States.OR.Code.T20.«s20.098»
noncomputable abbrev x10 : Sec := States.OR.Code.T20.«s20.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T20.«s20.107»
noncomputable abbrev x12 : Sec := States.OR.Code.T20.«s20.115»
noncomputable abbrev x13 : Sec := States.OR.Code.T20.«s20.120»
noncomputable abbrev x14 : Sec := States.OR.Code.T20.«s20.125»
noncomputable abbrev x15 : Sec := States.OR.Code.T20.«s20.130»
noncomputable abbrev x16 : Sec := States.OR.Code.T20.«s20.140»
noncomputable abbrev x17 : Sec := States.OR.Code.T20.«s20.150»
noncomputable abbrev x18 : Sec := States.OR.Code.T20.«s20.180»
noncomputable abbrev x19 : Sec := States.OR.Code.T20.«s20.190»
noncomputable abbrev x20 : Sec := States.OR.Code.T20.«s20.220»
noncomputable abbrev x21 : Sec := States.OR.Code.T20.«s20.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T20.«s20.320»
noncomputable abbrev x23 : Sec := States.OR.Code.T20.«s20.330»
noncomputable abbrev x24 : Sec := States.OR.Code.T20.«s20.340»

noncomputable def c_s20_075 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "court", "consider conduct of parties in litigation", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "court", "consider objective reasonableness of claims and defenses", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "court", "consider deterrence of good faith claims or defenses", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.duty, "court", "consider deterrence of meritless claims and defenses", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.duty, "court", "consider reasonableness and diligence during proceedings", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.duty, "court", "consider reasonableness and diligence in pursuing settlement", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [⟨.duty, "court", "consider amount awarded under ORS 20.190", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 8⟩, [⟨.duty, "court", "consider other appropriate factors under circumstances", ["statute authorizes fee award", "fee discretionary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 9⟩, [⟨.duty, "court", "consider subsection (1) factors for amount", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 10⟩, [⟨.duty, "court", "consider time, novelty, difficulty and skill needed", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 11⟩, [⟨.duty, "court", "consider likelihood of precluding other employment", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 12⟩, [⟨.duty, "court", "consider customary fee charged in locality", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 13⟩, [⟨.duty, "court", "consider amount involved and results obtained", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 14⟩, [⟨.duty, "court", "consider time limitations imposed", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/f", some 15⟩, [⟨.duty, "court", "consider professional relationship with client", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/g", some 16⟩, [⟨.duty, "court", "consider experience, reputation and ability of attorney", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/h", some 17⟩, [⟨.duty, "court", "consider whether fee is fixed or contingent", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/i", some 18⟩, [⟨.duty, "court", "consider pro bono basis or access promotion", ["fee authorized or required by statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 19⟩, [⟨.prohibition, "reviewing court", "modify award or denial decision", [], ["finding of abuse of discretion"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 20⟩, [⟨.other, "this section", "does not authorize unreasonable attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 21⟩, [⟨.definition, "attorney", "includes associate licensee practicing within scope", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s20_077 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.procedure, "court or arbitrator", "determine prevailing party under this section", [], [], "", "", "actions with fee claims", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "prevailing party", "party receiving favorable judgment or arbitration award", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.duty, "court or arbitrator", "identify party prevailing on fee claim", ["more than one claim made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.duty, "court or arbitrator", "decide fee award and amount on claims", ["authorized to award fees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.duty, "court or arbitrator", "decide amount of required fee award", ["required to award fees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [⟨.duty, "court or arbitrator", "enter judgment complying with ORS requirements", ["more than one claim made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.power, "appellate court", "designate party obtaining substantial modification prevailing", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.other, "this section", "creates no independent attorney fee claim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s20_080 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.right, "prevailing plaintiff", "reasonable attorney fees fixed by court", ["pleaded damage $10,000 or less", "written demand made", "u:tender not less than awarded damages"], [], "demand >= 30 days before", "<= $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.right, "prevailing defendant", "reasonable attorney fees for counterclaim", ["counterclaim not exceeding $10,000"], [], "", "<= $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.duty, "plaintiff", "include medical records and bills with demand", ["injury to person", "records reasonably available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.duty, "plaintiff", "include repair documentation or estimates with demand", ["property damage", "documentation reasonably available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.duty, "plaintiff", "provide additional information as soon as possible", [], [], "before commencing action", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.prohibition, "plaintiff", "recover attorney fees under this section", ["noncompliance with subsections (3) and (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 7⟩, [⟨.exemption, "contract action", "provisions of this section do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s20_082 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "contract", "includes express contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.definition, "contract", "includes implied contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.definition, "contract", "includes instruments or documents evidencing debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.duty, "court", "allow reasonable attorney fees to prevailing party", ["contract claim <= $10,000", "no fee clause", "u:otherwise provided in this section"], [], "", "<= $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x3, "3", some 7⟩, [⟨.prohibition, "court", "award attorney fees to plaintiff", [], ["written demand made timely"], ">= 20 days before", "", "", [], ""⟩,
        ⟨.other, "plaintiff's failure of notice", "does not affect defendant's fee claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 8⟩, [⟨.prohibition, "court", "award attorney fees to plaintiff", ["defendant tendered amount awarded"], [], "prior to action or transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 9⟩, [], true⟩,
    ⟨⟨x3, "5/a", some 10⟩, [⟨.exemption, "insurance contract", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 11⟩, [⟨.exemption, "contracts with other statutory fee authorization", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c", some 12⟩, [⟨.exemption, "warranty breach action subject to ORS 20.098", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/d", some 13⟩, [⟨.exemption, "dishonored check action under ORS 30.701", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s20_083 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.right, "prevailing party", "attorney fees authorized by contract or statute", ["prevails asserting contract void, unenforceable or nonparty"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_085 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "prevailing owner or interest claimant", "costs, disbursements and reasonable attorney fees", [], [], "", "", "inverse condemnation under Oregon Constitution", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_094 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "court", "award reasonable attorney fee to prevailing party", [], [], "", "", "debt action where bankruptcy discharge asserted", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_096 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "prevailing party", "reasonable attorney fees, costs and disbursements", ["contract specifies fees for one party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "parties", "waive contractual attorney fees", [], [], "contract entered after September 9, 1971", "", "", [], ""⟩,
        ⟨.effect, "contract waiver of attorney fees", "void", [], [], "contract entered after September 9, 1971", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.definition, "contract", "includes instrument or document evidencing debt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s20_097 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "contract maker and assignee plaintiff", "severally liable for defendant's fees and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "maker", "original party predecessor in interest of plaintiff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "maker", "liable only if defense existed at assignment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s20_098 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "prevailing plaintiff", "reasonable attorney fees and expert witness compensation", ["warranty claim <= $2,500", "timely demand", "inspection opportunity", "u:tender not less than damages"], [], "demand >= 30 days before", "<= $2,500", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "court", "allow attorney fees and expert witness compensation", ["defendant prevails", "action was frivolous"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s20_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "court", "award reasonable attorney fees to prevailing party", ["willful disobedience or no objectively reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.procedure, "state agency", "deposit fees to appropriation or cash account", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state agency", "deposit fees in General Fund", ["Emergency Board allocation paid costs"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s20_107 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "court", "award attorney and expert fees to plaintiff", ["plaintiff prevails on discrimination claim"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award fees to prevailing defendant", ["claim or appeal lacked objectively reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "court", "calculate fees by hourly rate times hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "state agency", "pay award directly from available funds", ["award against state agency or employee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.definition, "unlawful discrimination", "discrimination based upon personal characteristics", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s20_115 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.right, "person entitled to costs", "recover amount paid to sheriff under ORS 21.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.right, "person entitled to costs", "recover amount paid to non-sheriff server", [], ["amount exceeds maximum payable under ORS 21.300"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 4⟩, [⟨.right, "person entitled to costs", "recover reasonable cost of service outside state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 5⟩, [⟨.right, "person entitled to costs", "recover reasonable rate for mileage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 6⟩, [⟨.right, "person entitled to costs", "recover reasonable cost of locating and serving", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 7⟩, [⟨.right, "person entitled to costs", "recover reasonable cost of expedited service", ["expedited service necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 8⟩, [⟨.right, "person entitled to costs", "recover amounts paid for good faith attempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 11⟩, [⟨.other, "this section", "does not limit contractual service cost recovery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 11]⟩

noncomputable def c_s20_120 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "review of inferior tribunal decision", "deemed appeal upon errors in law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_125 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "court", "assess costs, disbursements and fees against attorney", ["mistrial caused by attorney's deliberate misconduct"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_130 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "state or public corporation", "liable for and may recover costs", [], [], "", "", "actions in name of public entity", [], ""⟩,
        ⟨.effect, "joined natural person", "liable in first instance for defendant costs", [], [], "", "", "actions with state and natural person", [], ""⟩,
        ⟨.prohibition, "defendant", "recover costs from state before execution unsatisfied", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_140 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.exemption, "state, local entity or representative official", "pay taxable fees in advance", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state, local entity or representative official", "include unadvanced fees in costs statement", ["entitled to recover costs"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state, local entity or representative official", "pay recovered unadvanced fees to officer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state, local entity or representative official", "employ reasonable effort to recover fee amount", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_150 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "representative proceeding", "costs chargeable only to estate, trust or represented", [], ["court orders personal recovery for bad faith"], "", "", "", [], ""⟩,
        ⟨.power, "court", "order representative personally liable for costs", ["mismanagement or bad faith"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_180 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "plaintiff", "recover costs from defendant", ["allegation of tender true", "recovery not greater"], [], "", "", "", [], ""⟩,
        ⟨.right, "defendant", "recover costs from plaintiff", ["allegation of tender true", "recovery not greater"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_190 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.right, "prevailing party", "recover additional $100 prevailing party fee", [], [], "", "$100", "appellate courts", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [⟨.right, "prevailing party", "recover additional $85 prevailing party fee", [], [], "", "$85", "circuit court; without trial", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [⟨.right, "prevailing party", "recover additional $105 prevailing party fee", [], [], "", "$105", "circuit court; after trial", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x19, "1/c/A", some 6⟩, [⟨.right, "prevailing party", "recover additional $50 prevailing party fee", [], [], "", "$50", "small claims, county, justice; without trial", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c/B", some 7⟩, [⟨.right, "prevailing party", "recover additional $60 prevailing party fee", [], [], "", "$60", "small claims, county, justice; after trial", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 8⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 9⟩, [], true⟩,
    ⟨⟨x19, "2/a/A", some 10⟩, [⟨.right, "prevailing party in damages action", "recover $345 prevailing party fee", [], [], "", "$345", "circuit court; without trial", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a/B", some 11⟩, [⟨.right, "prevailing party in damages action", "recover $640 prevailing party fee", [], [], "", "$640", "circuit court; after trial", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 12⟩, [], true⟩,
    ⟨⟨x19, "2/b/A", some 13⟩, [⟨.right, "prevailing party in damages action", "recover $117 prevailing party fee", [], [], "", "$117", "small claims, county, justice; without trial", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b/B", some 14⟩, [⟨.right, "prevailing party in damages action", "recover $135 prevailing party fee", [], [], "", "$135", "small claims, county, justice; after trial", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 15⟩, [⟨.power, "circuit court", "award up to $5,000 additional fee", [], [], "", "up to $5,000", "damages action", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 16⟩, [⟨.duty, "circuit court", "consider conduct of parties in dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 17⟩, [⟨.duty, "circuit court", "consider objective reasonableness of claims/defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 18⟩, [⟨.duty, "circuit court", "consider deterrence of good faith claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/d", some 19⟩, [⟨.duty, "circuit court", "consider deterrence of meritless claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/e", some 20⟩, [⟨.duty, "circuit court", "consider reasonableness/diligence during proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/f", some 21⟩, [⟨.duty, "circuit court", "consider reasonableness/diligence in settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/g", some 22⟩, [⟨.duty, "circuit court", "consider any attorney fees awarded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/h", some 23⟩, [⟨.power, "circuit court", "consider other appropriate factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 24⟩, [⟨.effect, "nonprevailing parties", "jointly liable for prevailing party fees", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "award multiple fees to or against party", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "prevailing party", "seek additional recovery after being paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 25⟩, [⟨.prohibition, "reviewing court", "modify fee award/denial absent abuse", [], ["finding of abuse of discretion"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 26⟩, [], true⟩,
    ⟨⟨x19, "6/a", some 27⟩, [], true⟩,
    ⟨⟨x19, "6/a/A", some 28⟩, [⟨.prohibition, "court", "award prevailing party fee", [], [], "", "", "class actions", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a/B", some 29⟩, [⟨.prohibition, "court", "award prevailing party fee", [], [], "", "", "condemnation proceedings", [], ""⟩], true⟩,
    ⟨⟨x19, "6/a/C", some 30⟩, [⟨.prohibition, "court", "award prevailing party fee", [], [], "", "", "specified family law proceedings", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b", some 31⟩, [⟨.prohibition, "court", "award prevailing party fee to respondent", [], ["petitioner acted with malicious intent"], "", "", "stalking protective proceedings", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 32⟩, [⟨.effect, "mandatory arbitration", "not a trial of law or fact", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s20_220 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.right, "party", "appeal fee or cost judgment", [], [], "", "", "questions of law only", [], ""⟩,
        ⟨.effect, "fee/cost statement, objections, judgment", "constitute trial court file on appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.procedure, "appellate court", "modify premature appeal pursuant to rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.effect, "reversed judgment", "deems fee or cost award reversed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.right, "party against whom fees awarded", "move for relief under ORCP 71", ["judgment modified removing fee entitlement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s20_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Supreme Court or Court Appeals", "allow costs/disbursements to prevailing party", [], ["statute or court directs otherwise"], "", "", "", [], ""⟩,
        ⟨.right, "party entitled to costs", "recover disbursements", [], [], "", "", "", [], ""⟩,
        ⟨.right, "respondent on review", "recover costs reasonably incurred", ["Supreme Court denies review petition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "costs and disbursements on appeal", "specified filing, bond, printing, transcript expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s20_320 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "Supreme Court or Court Appeals", "allow costs without certified statement filed", [], ["filing/appearance and statutory prevailing fees"], "", "", "", [], ""⟩,
        ⟨.procedure, "party claiming costs", "serve statement and file proof", [], [], "within 21 days from decision", "", "", [], ""⟩,
        ⟨.duty, "administrator", "enter total claimed costs in judgment", [], ["illegal items", "adverse party timely objects"], "after 14 days from service", "", "", [], ""⟩,
        ⟨.duty, "court", "award filing and standard prevailing fees", [], ["without filing statement of costs"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_330 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.right, "litigants in Supreme Court", "recover costs in original jurisdiction cases", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20_340 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "attorney", "write contingent fee agreement plainly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "attorney", "explain agreement terms using Bar model", [], [], "reasonable time before signing", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "attorney", "include 24-hour rescission provision in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.effect, "noncompliant contingent fee agreement", "voidable", ["entered on or after September 26 1987"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s20_075, c_s20_077, c_s20_080, c_s20_082, c_s20_083, c_s20_085, c_s20_094, c_s20_096, c_s20_097, c_s20_098, c_s20_105, c_s20_107, c_s20_115, c_s20_120, c_s20_125, c_s20_130, c_s20_140, c_s20_150, c_s20_180, c_s20_190, c_s20_220, c_s20_310, c_s20_320, c_s20_330, c_s20_340]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s20_075, c_s20_077, c_s20_080, c_s20_082, c_s20_083, c_s20_085, c_s20_094, c_s20_096, c_s20_097, c_s20_098, c_s20_105, c_s20_107, c_s20_115, c_s20_120, c_s20_125, c_s20_130, c_s20_140, c_s20_150, c_s20_180, c_s20_190, c_s20_220, c_s20_310, c_s20_320, c_s20_330, c_s20_340].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T20.N0
