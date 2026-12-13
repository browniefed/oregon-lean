import UsLaw.Kernel.Norm
import States.OR.Code.T698.S0

namespace States.OR.Rules.Code.T698.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T698.«s698.635»
noncomputable abbrev x1 : Sec := States.OR.Code.T698.«s698.640»
noncomputable abbrev x2 : Sec := States.OR.Code.T698.«s698.650»

noncomputable def c_s698_635 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Auction or auction sale", "sale to highest bidder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Auctioneer", "person selling property at auction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Auction mart", "fixed place used for multiple auctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Consignee", "person entrusted with personal property to sell", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Consignment sale", "non-auction public sale by consignee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s698_640 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.purpose, "legislature", "establish requirements for auction and consignment sales", [], ["ORS 698.650"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "violator of section", "commits unlawful trade practice", [], ["ORS 698.650"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "requirements of section", "supplement ORS 72.3280 and consignment law", [], ["ORS 698.650"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 5⟩, [⟨.duty, "advertiser", "include name of auctioneer or responsible person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 6⟩, [⟨.prohibition, "auctioneer, operator or consignee", "use undisclosed bidding or selling method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 7⟩, [⟨.prohibition, "auctioneer, operator or consignee", "use method avoiding selling offered property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 8⟩, [⟨.prohibition, "auctioneer, operator or consignee", "employ person to bid on own behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 9⟩, [], true⟩,
    ⟨⟨x1, "2/e/A", some 10⟩, [⟨.duty, "auctioneer, operator or consignee", "maintain owed moneys in separate trust account", ["moneys not paid immediately"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e/B", some 11⟩, [⟨.duty, "auctioneer, operator or consignee", "account to person for received moneys", ["moneys not paid immediately"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e/C", some 12⟩, [⟨.duty, "auctioneer, operator or consignee", "pay owed moneys to person", ["moneys not paid immediately", "unless agreed in writing"], [], "within 21 calendar days", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e/D", some 13⟩, [⟨.duty, "auctioneer, operator or consignee", "return person's unsold property", ["moneys not paid immediately", "unless agreed in writing"], [], "within 21 calendar days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s698_650 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "auction, auctioneer or auction mart", "ORS 698.640 does not apply", ["regulated under ORS chapter 599"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "sale of timber", "ORS 698.640 does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sale of timber", "sale at auction is with reserve", [], ["explicitly put up without reserve"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "transaction", "ORS 698.640 does not apply", ["described or regulated under listed statutes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.exemption, "court-ordered estate sale", "ORS 698.640 does not apply", ["ORS 698.640 conflicts with orders or ORS 113"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.exemption, "going out of business sale", "ORS 698.640 does not apply", ["regulated under ORS 646A.100 to 646A.110"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s698_635, c_s698_640, c_s698_650]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s698_635, c_s698_640, c_s698_650].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T698.N0
