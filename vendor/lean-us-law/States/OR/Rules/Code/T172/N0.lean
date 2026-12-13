import UsLaw.Kernel.Norm
import States.OR.Code.T172.S0

namespace States.OR.Rules.Code.T172.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T172.«s172.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T172.«s172.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T172.«s172.100»
noncomputable abbrev x3 : Sec := States.OR.Code.T172.«s172.110»
noncomputable abbrev x4 : Sec := States.OR.Code.T172.«s172.120»
noncomputable abbrev x5 : Sec := States.OR.Code.T172.«s172.130»
noncomputable abbrev x6 : Sec := States.OR.Code.T172.«s172.140»

noncomputable def c_s172_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "Commission on Uniform State Laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.power, "Governor", "appoint three bar licensee commissioners", [], [], "terms of four years", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "resident ULC life member", "is member of Commission on Uniform State Laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.duty, "commissioners", "meet at least once in two years", [], [], "", "once in two years", "", [], ""⟩,
        ⟨.duty, "commissioners", "elect chairperson and secretary for two years", [], [], "two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.duty, "Governor", "appoint commissioner to fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 5⟩, [⟨.right, "member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s172_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "each commissioner", "attend ULC meetings and promote uniformity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commission on Uniform State Laws", "report transactions and recommendations to legislature", [], [], "at odd-numbered year regular session", "", "", [], ""⟩,
        ⟨.duty, "Commission on Uniform State Laws", "bring about uniform judicial interpretation of laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s172_100 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "policy to establish Commission on Indian Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "Commission on Indian Services", "abrogate or supersede tribal negotiations or relations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s172_110 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "Commission on Indian Services of 13 members", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Senate President, House Speaker", "jointly appoint 13 commission members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.effect, "Senate President, House Speaker", "must appoint two bipartisan Senate members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "Senate President, House Speaker", "must appoint two bipartisan House members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Warm Springs Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Umatilla Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Burns-Paiute Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Siletz Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Grand Ronde Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Cow Creek Band", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Coos, Umpqua, Siuslaw", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/j", some 10⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Klamath Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/k", some 11⟩, [⟨.effect, "Senate President, House Speaker", "must appoint member from Coquille Tribe", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 12⟩, [⟨.power, "Speaker or Senate President", "designate alternate from same house", [], ["alternate cannot preside as chair"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 13⟩, [⟨.power, "commission", "appoint nonvoting member associated with Title V", [], [], "", "1 nonvoting member", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 14⟩, [⟨.effect, "commission member", "term of office is two years", [], [], "", "2 years", "", [], ""⟩,
        ⟨.duty, "appointing authority", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 15⟩, [⟨.power, "tribal governing bodies", "select members appointed under subsection (1)(c)-(k)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 16⟩, [⟨.prohibition, "appointing authority", "consider individual nontribal groups for membership", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "serve as forum for all American Indians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 17⟩, [⟨.duty, "commission", "elect chairperson and vice chairperson", [], [], "term of one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 18⟩, [⟨.definition, "quorum", "majority of members of commission", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "final decision", "requires affirmative vote of majority of members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 19⟩, [⟨.exemption, "non-legislator majority", "does not constitute quorum", ["attending federal or tribal events"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "10", some 20⟩, [⟨.appropriation, "commission", "pay compensation and expenses under ORS 292.495", [], [], "", "", "non-legislator members", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "pay compensation and expenses under ORS 171.072", [], [], "", "", "legislator members", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s172_120 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Commission on Indian Services", "compile information relating to services for Indians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Commission on Indian Services", "develop and sponsor informational programs for Indians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Commission on Indian Services", "develop programs highlighting Indian needs; support agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.duty, "Commission on Indian Services", "assess state agency programs and recommend improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "Commission on Indian Services", "report biennially to Governor and Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s172_130 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Commission on Indian Services", "employ Executive Officer and necessary staff", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s172_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Commission on Indian Services", "accept contributions and assistance", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund separate account", "continuously appropriated for commission functions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s172_010, c_s172_020, c_s172_100, c_s172_110, c_s172_120, c_s172_130, c_s172_140]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s172_010, c_s172_020, c_s172_100, c_s172_110, c_s172_120, c_s172_130, c_s172_140].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T172.N0
