"""Offline source locators. Counts refer to indexed entries, never proven coverage."""

import csv
import hashlib
import io
import json
import re
from collections import Counter
from pathlib import Path

if __package__:
    from . import (
        ada_locators,
        building_contents,
        building_sections,
        building_supplements,
        manufactured_locators,
        oesc_amendments,
        opsc_locators,
        orsc_2026_locators,
        orsc_energy_locators,
        orsc_summary_locators,
        ossc_appendix_q,
        pfc_locators,
        specialty_locators,
    )
else:
    import ada_locators
    import building_contents
    import building_sections
    import building_supplements
    import manufactured_locators
    import oesc_amendments
    import opsc_locators
    import orsc_2026_locators
    import orsc_energy_locators
    import orsc_summary_locators
    import ossc_appendix_q
    import pfc_locators
    import specialty_locators

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "audit"
CORPUS = ROOT / "Portland/Corpus"


ENERGY_TOPICS = {
    "E104.2": (
        2,
        "Check applicability, report contents and other construction documents independently.",
    ),
    "E301.1.1": (
        3,
        "Check any further modifications, alternate approvals and ventilation performance.",
    ),
    "E301.1.2": (
        3,
        "Verify the governing Oregon electrical edition and any further modifications.",
    ),
    "E301.2(a)": (
        3,
        "Verify official approval, the space classification and limited radiant heating conditions.",
    ),
    "E301.2(b)": (
        3,
        "Check conditioned building area, leakage measurement basis and testing evidence.",
    ),
    "E301.3(a)": (
        3,
        "Review section boundaries, motor inventory, operation and OMSC 404 independently. The heating and cooling qualifier is struck out.",
    ),
    "E301.3(b)": (
        3,
        "Confirm the heating rating basis, referenced tables, existing building scope and design load.",
    ),
    "E301.3(c)": (
        3,
        "Verify parent scope and the complete sequence across all operating points.",
    ),
    "E301.3(d)": (
        3,
        "The cooling ratio sentence is struck out. Verify unchanged requirements and shared system provisions separately.",
    ),
    "E301.3(e)": (
        4,
        "Verify occupied heating footprints and the selected control path independently.",
    ),
    "E301.3(f)": (
        4,
        "Verify the base door provision and its unchanged exceptions, dwelling classification, story count, access restrictions and approval.",
    ),
    "E301.3(g)": (
        4,
        "March 4, 2025 correction adopts 6.5.12. Confirm data center classification, IT load, system scope and the applicable 90.4 review.",
    ),
    "E301.3(h)": (
        4,
        "March 4, 2025 correction retains 6.6 and excludes 6.6.1. Check the selected compliance path.",
    ),
    "E301.4(a)": (
        4,
        "Confirm exclusive data center service against the complete power inventory.",
    ),
    "E301.4(b)": (4, "Review the independent installation codes for voltage drop."),
    "E301.4(c)": (
        4,
        "Verify outlet selection, timing, safety, credit allocation and commissioning.",
    ),
    "E301.4(d)": (
        4,
        "Check other exceptions and the underlying electrical monitoring design.",
    ),
    "E301.4(e)": (
        4,
        "Distinguish the excluded general alternative from the data center rule.",
    ),
    "E301.4(f)": (
        4,
        "Confirm scope of shared power and obtain a separate 90.4 determination.",
    ),
    "E301.5(a)": (
        4,
        "Verify work classification, baseline and area allowance independently. Review new spaces and changed controls separately. Exterior rules continue on page 5.",
    ),
    "E301.5(b)": (
        5,
        "Confirm dwelling scope, product data and inventory completeness. Reconcile individual floor exclusions with the entire building calculation.",
    ),
    "E301.6(a)": (
        5,
        "Excluded compressed air provision. Check the applicable installation code separately.",
    ),
    "E301.6(b)": (
        5,
        "Check other exceptions and the underlying whole-building monitoring design.",
    ),
    "E301.6(c)": (
        5,
        "Excluded renewable provision. Check independent mandates separately.",
    ),
    "E301.6(d)": (
        5,
        "Excluded on-site provision. Distinguish the separate renewable credit.",
    ),
    "E301.7(a)": (
        5,
        "Verify applicable adjustments, alternate project scopes and the excluded option.",
    ),
    "E301.7(c)": (
        5,
        "Verify project and conditioned area schedules, base credit, thermal systems and rounding. See renewableAllocation separately for the training cap.",
    ),
    "E301.7(b)": (
        5,
        "Verify the project adjustments, eligible measures and incorporated footnotes.",
    ),
}


def rows(name):
    with (AUDIT / name).open(encoding="utf8") as source:
        return list(csv.DictReader(source))


def records(book, part):
    with (CORPUS / book / f"{part}.jsonl").open(encoding="utf8") as source:
        yield from map(json.loads, source)


def locators(citation, body):
    if citation == "BCD 26oesc-table1-E":
        # The repeated Article 100 rows are different definitions.
        page = None
        for line in body.splitlines():
            line = line.strip()
            if line.startswith("Page "):
                page = int(line.split()[1])
            elif re.fullmatch(r"TIAs|100|700|\d{2,3}\.\d+(?:\(\w+\))*", line):
                yield line, page
    elif citation == "OSFM 6-2025":
        for number, page in enumerate(body.split("\f"), 1):
            for section in re.findall(r"^AMEND: (837-040-\d{4})$", page, re.MULTILINE):
                yield section, number
    elif citation.startswith(("BCD 26orsc-", "BCD 23orsc-")):
        seen = set()
        # Restrict matches to headings and amendment labels. Wrapped references
        # such as "R110 for certificate ..." are not a new section.
        pattern = (
            r"^(?:Table |Section )([RMN]\d{3,4}(?:\.\d+)*(?:\(\d+\))?)(?= |$)"
            if citation.endswith("errata")
            else r"^(?:SECTION |TABLE )?([RM]\d{3,4}(?:\.\d+)*)(?=—| [A-Z])"
        )
        for number, page in enumerate(body.split("\f"), 1):
            for identifier in re.findall(pattern, page, re.MULTILINE):
                if identifier not in seen:
                    yield identifier, number
                    seen.add(identifier)
    elif citation == "BCD 25oeesc":
        seen = set()
        for page, text in enumerate(body.split("\f"), 1):
            for section in re.findall(r"^(E\d{3}(?:\.\d+)+)\b", text, re.MULTILINE):
                if section not in seen:
                    yield section, page
                    seen.add(section)
        # Last top-level change letter for each E301 subsection, excluding nested lists.
        for section, last in [
            (2, "b"),
            (3, "h"),
            (4, "f"),
            (5, "b"),
            (6, "d"),
            (7, "c"),
        ]:
            for index in range(ord("a"), ord(last) + 1):
                yield f"E301.{section}({chr(index)})", None
    elif citation in ("BCD 25omsc-errata", "BCD 25ossc-errata"):
        for section in dict.fromkeys(
            re.findall(r"^(?:Section |Table )([A-Z]?\d+(?:\.\d+)*)", body, re.MULTILINE)
        ):
            yield section, None
    elif citation == "BCD 25ossc-ch34-amendments":
        for section in re.findall(r"^(34\d+(?:\.\d+)+)\s+", body, re.MULTILINE):
            yield section, None


def plumbing_scope(identifier):
    # OAR 918-750-0110(2)–(4). Inclusion here does not resolve amendments or applicability.
    if identifier[0].isalpha():
        if identifier[0] in "LN":
            return "local-election"
        return (
            "adopted-appendix" if identifier[0] in "ABCDEKM" else "outside-state-list"
        )
    chapter = int(identifier.split(".")[0]) // 100
    return (
        "adopted-chapter"
        if 1 <= chapter <= 11 or 13 <= chapter <= 17
        else "outside-state-list"
    )


def plumbing_crosswalk(toc, sources, index, topics):
    """Keep the UPC references, paired numbers and Oregon contents as distinct evidence."""
    raw = opsc_locators.SNAPSHOT.read_bytes()
    if (
        hashlib.sha256(raw).hexdigest()
        != "c149b0b8afa0cdf784585beb195cb4de5ab80db5bbb6728d2382496d82c1d22f"
    ):
        raise ValueError("Unexpected OPSC change-summary locator snapshot")
    name = "BCD 26opsc-change-summary"
    sources[name] = opsc_locators.URL
    headings = set()
    notes = {
        (r["identifier"], r["page"]): r["review"]
        for r in rows("opsc-2026-heading-review.csv")
    }
    unmatched = set()
    for row in csv.DictReader(io.StringIO(raw.decode("ascii"))):
        identifier = row["identifier"]
        marker = row["marker"]
        heading = marker in {"plain", "blue", "purple"}
        if heading:
            headings.add(identifier)
            if identifier not in toc:
                unmatched.add((identifier, row["page"]))
        index.append(("plumbing", name, identifier, "source-locator", int(row["page"])))
        topics[len(index) - 1] = {
            "marker": marker,
            "relatedIdentifier": row["related"] or None,
            "inContents": identifier in toc,
            "sha256": opsc_locators.PDF_SHA256,
        }
        if heading and identifier not in toc:
            topics[len(index) - 1]["review"] = notes.get((identifier, row["page"]))
    if unmatched != set(notes) or not all(notes.values()):
        raise ValueError(
            "Reconcile missing OPSC identifiers with page-specific review notes"
        )
    return {
        "matchingHeadings": len(headings & toc),
        "headingsOutsideContents": sorted(headings - toc),
        "contentsWithoutHeading": len(toc - headings),
    }


def interpretation_links(checks, sources, index, topics):
    """Match individual checks to the exact BCD decision and archived hash."""
    selected = [
        r
        for r in checks
        if r["status"] == "experimental"
        and r["provision"].startswith(
            ("BCD interpretation ", "SAM 26-02 ", "SAM 17-01 ", "SAM 07-01 ", "SAM 08-02 / 08-04 ", "SAM 24-02 ")
        )
    ]
    if not selected:
        return
    documents = {
        r["url"]: r
        for r in building_supplements.entries()
        if r["type"] in ("Code interpretation", "Alternate method") and not r["rescinded"]
    }
    groups = {}
    for r in selected:
        url, _, page = r["source"].partition("#page=")
        doc = documents.get(url)
        # The PDF headings differ from the agency index for these records.
        # Bind each discrepancy to its specific document and archived hash.
        if doc is None:
            raise ValueError(f'Reconcile agency interpretation for {r["rule"]}')
        if doc["type"] == "Code interpretation":
            expected = f'BCD interpretation {doc["number"]} '
            if doc["id"] == 58 and doc["number"] == "15-02":
                expected = "BCD interpretation 15-03 (index 15-02), "
        elif doc["id"] == 13 and doc["number"] == "07-01":
            expected = "SAM 07-01 "
        elif doc["id"] == 15 and doc["number"] == "08-02":
            expected = "SAM 08-02 / 08-04 "
        elif doc["id"] == 19 and doc["number"] == "17-01":
            expected = "SAM 17-01 "
        elif doc["id"] == 105 and doc["number"] == "24-02":
            expected = "SAM 24-02 "
        elif doc["id"] == 117 and doc["number"] == "2026-02":
            expected = "SAM 26-02 "
        else:
            raise ValueError(f'Unverified alternate method for {r["rule"]}')
        # BCD indexes SAM 17-01 under Structural / OSSC. Its subject is
        # accessibility. Preserve the agency index and verify this one mapping.
        if doc["id"] == 105:
            matches = (
                "residential" in doc["disciplines"]
                and r["discipline"] == "residential"
                and r["edition"] == "2023 ORSC"
                and page == "2"
            )
        elif doc["id"] == 15:
            matches = (
                "plumbing" in doc["disciplines"]
                and r["discipline"] == "plumbing"
                and r["edition"] == "2026 OPSC"
                and page in ("2", "3")
            )
        elif doc["id"] == 13:
            matches = (
                "plumbing" in doc["disciplines"]
                and r["discipline"] == "plumbing"
                and r["edition"] == "2026 OPSC" and page == "3"
            )
        elif doc["id"] == 19:
            matches = (
                "structural" in doc["disciplines"]
                and r["discipline"] == "accessibility"
                and r["edition"] == "2025 OSSC chapter 11"
                and page in ("1", "2")
            )
        else:
            matches = r["discipline"] in doc["disciplines"]
        if (
            not matches
            or r["sha256"] != doc.get("sha256")
            or not r["provision"].startswith(expected)
            or not page.isdigit()
            or int(page) < 1
        ):
            raise ValueError(f'Reconcile agency interpretation for {r["rule"]}')
        name = f'{doc["citation"]} (record {doc["id"]})'
        sources[name] = url
        item = (r["discipline"], name, r["provision"], "partial", int(page))
        groups.setdefault(item, []).append(r)
    for item, linked in groups.items():
        topics[len(index)] = {
            "rules": [r["rule"] for r in linked],
            "sha256": linked[0]["sha256"],
            "gap": " ".join(dict.fromkeys(r["next"] for r in linked)),
        }
        index.append(item)


def ada_chapters(checks, sources, index, topics):
    name = "DOJ 2010 ADA chapters"
    parking = "DOJ 2010 ADA parking"
    sources[name] = sources[parking] = ada_locators.URL
    links = {r["identifier"]: r for r in rows("ada-2010-parking.csv")}
    registered = {
        r["rule"]
        for r in checks
        if r["status"] == "experimental"
        and r["edition"] == "2010 ADA"
        and r["sha256"] == ada_locators.PDF_SHA256
    }
    parking_rules = {name for note in links.values() for name in note["rules"].split()}
    dimensions = {}
    for r in checks:
        if r["rule"] in registered - parking_rules and r["status"] == "experimental":
            dimensions.setdefault(r["provision"], []).append(r)
    for row in ada_locators.decode(ada_locators.SNAPSHOT.read_bytes()):
        number, kind, page = row["identifier"], row["kind"], int(row["page"])
        # Annotate only the provision, never a similarly numbered diagram or table.
        note = links.pop(number, None) if kind == "subsection" else None
        rules = note["rules"].split() if note else []
        gap = (
            note["gap"]
            if note
            else "Review the provision, related exceptions and federal applicability."
        )
        if kind == "subsection" and number in dimensions:
            matches = dimensions.pop(number)
            if note or any(
                # The clearance sentence starts on the page after the §608.2.1 heading.
                r["source"] != f"{ada_locators.URL}#page={page + (r['rule'] == 'adaTransferClearance')}"
                for r in matches
            ):
                raise ValueError(f"Reconcile the DOJ dimension reference at {number}")
            rules = [r["rule"] for r in matches]
            gap = " ".join(dict.fromkeys(r["next"] for r in matches))
        if note and (
            int(note["page"]) != page
            or int(note["printedPage"]) != page - 4
            or not gap
            or set(rules) - registered
        ):
            raise ValueError(f"Reconcile the DOJ parking reference at {number}")
        topics[len(index)] = {
            "kind": kind,
            "marker": row["marker"],
            "printedPage": str(page - 4),
            "topic": note["topic"] if note else "",
            "sha256": ada_locators.PDF_SHA256,
            "rules": rules,
            "gap": gap,
        }
        index.append(
            (
                "accessibility",
                parking if note else name,
                number,
                "partial" if rules else "review",
                page,
            )
        )
    if links or dimensions:
        raise ValueError("Unmatched DOJ references")


def manufactured_chapters(checks, sources, index, topics):
    md = manufactured_locators
    sources["BCD park scope"] = (
        "https://www.oregon.gov/bcd/codes-stand/pages/parks.aspx"
    )
    for edition, (url, *_) in md.BOOKS.items():
        sources[edition] = url
    links = {}
    for check in checks:
        if check["discipline"] == "manufactured" and check["status"] == "experimental":
            links.setdefault((check["edition"], check["provision"]), []).append(check)
    manifest = json.loads((CORPUS / "Statutes" / "manifest.json").read_text())
    for statute in records("Statutes", "027"):
        citation = statute["citation"]
        if citation not in {"ORS 446.055", "ORS 446.090", "ORS 446.095", "ORS 446.100", "ORS 446.198"}:
            continue
        url = sources[citation] = statute["source"]
        digest = manifest["sources"][url]
        active = []
        for edition, provision in list(links):
            if edition == "2025 ORS" and provision.startswith(citation[4:] + "("):
                active.extend(links.pop((edition, provision)))
        if any(c["source"] != url or c["sha256"] != digest for c in active):
            raise ValueError("Recheck manufactured park statute source")
        topics[len(index)] = {
            "rules": [c["rule"] for c in active],
            "sha256": digest,
            "gap": " ".join(dict.fromkeys(c["next"] for c in active))
            or "Review applicability, statutory exemptions and special decisions.",
        }
        index.append(("manufactured", citation, citation, "statute", None))
    for r in md.decode(md.SNAPSHOT.read_bytes()):
        edition = r["edition"]
        gap = (
            "Check installation scope, manufacturer instructions and applicable OAR amendments."
            if edition == md.INSTALL
            else "Verify park work under Division 600 and the 2005 amendments. Check separate permits."
        )
        active = (
            links.pop((edition, r["identifier"]), [])
            if r["kind"] == "subsection"
            else []
        )
        url, digest, *_ = md.BOOKS[edition]
        for check in active:
            page = r["page"]
            # The slope limits start on the page after the 10-5.4 heading.
            if (edition, r["identifier"]) == (md.PARK, "10-5.4") and check["rule"] in (
                "parkWalkRunning", "parkWalkCross",
            ):
                page = "294"
            if check["sha256"] != digest or check["source"] != url + "#page=" + page:
                raise ValueError("Recheck manufactured dwelling page or edition")
        topics[len(index)] = {
            "kind": r["kind"],
            "printedPage": r["printedPage"],
            "sha256": digest,
            "rules": [c["rule"] for c in active],
            "gap": " | ".join(c["next"] for c in active) or gap,
        }
        index.append(
            (
                "manufactured",
                edition,
                r["identifier"],
                "partial" if active else "review",
                int(r["page"]),
            )
        )
    if links:
        raise ValueError("Unmatched manufactured dwelling provision")


def ifc_examples(evidence, discipline, rule):
    """Join a registered rule to public synthetic examples without opening a model."""
    examples = {}
    for row in evidence:
        if (row["discipline"], row["rule"]) != (discipline, rule):
            continue
        for status in (
            "conditionMet",
            "conditionFailed",
            "requiresReview",
            "missingEvidence",
            "inapplicable",
        ):
            for name in row[status].split():
                # Stored variants such as electrical.high-voltage.json share
                # electrical.ifc. Generated examples have one manifest per model.
                generated = name.startswith("extra/")
                base = name.split("/", 1)[-1] if generated else name
                example = examples.setdefault(
                    name,
                    {
                        "manifest": base,
                        "model": base.split(".", 1)[0] + ".ifc",
                        "generated": generated,
                        "outcomes": [],
                    },
                )
                example["outcomes"].append(status)
    for profile in rows("building-ifc-subjects.csv"):
        if rule not in profile["rules"].split():
            continue
        name = profile["manifest"]
        if name not in examples:
            raise ValueError("IFC subject lacks a matching rule example")
        example = examples[name]
        groups = profile["manifestGroups"].split()
        if example.setdefault("manifestGroups", groups) != groups:
            raise ValueError("Conflicting IFC example manifest groups")
        subject = {
            "ifcClass": profile["ifcClass"],
            "predefinedType": profile["predefinedType"] or None,
            "propertySets": profile["propertySets"].split(),
            "quantitySets": profile["quantitySets"].split(),
        }
        profiles = example.setdefault("subjectProfiles", [])
        if subject in profiles:
            raise ValueError("Duplicate IFC example subject profile")
        profiles.append(subject)
    if any("subjectProfiles" not in item for item in examples.values()):
        raise ValueError("Missing IFC example subject profile")
    return sorted(
        examples.values(), key=lambda item: (item["generated"], item["manifest"])
    )


def ifc_outcomes(evidence):
    outcomes = {}
    for r in evidence:
        key = (r["discipline"], r["rule"])
        if key in outcomes:
            raise ValueError("Duplicate rule in IFC audit")
        outcomes[key] = (
            bool(r["conditionMet"].strip()),
            bool(r["conditionFailed"].strip()),
        )
    return outcomes


def rule_counts(area, rules, outcomes):
    met = {r for r in rules if outcomes.get((area, r), (False, False))[0]}
    failed = {r for r in rules if outcomes.get((area, r), (False, False))[1]}
    return {
        "experimentalRules": len(rules),
        "ifcDecisive": len(met | failed),
        "ifcBothOutcomes": len(met & failed),
        "withoutDecisiveExample": sorted(rules - (met | failed)),
    }


def coverage_summary(selected, editions, checks, index, evidence):
    """Count selectors separately from source locations and example outcomes."""
    outcomes = ifc_outcomes(evidence)
    result = {}
    for area in sorted(selected):
        rules = {
            r["rule"]
            for r in checks
            if r["discipline"] == area and r["status"] == "experimental"
        }
        result[area] = {
            "editionEntries": sum(r["discipline"] == area for r in editions),
            "locatorRows": sum(r[0] == area for r in index),
            **rule_counts(area, rules, outcomes),
            "unregisteredExamples": sorted(
                rule for group, rule in outcomes if group == area and rule not in rules
            ),
        }
    return result


def edition_coverage(editions, checks, evidence):
    """Preserve empty editions and distinguish disciplines sharing an edition label."""
    outcomes = ifc_outcomes(evidence)
    # A dated structural amendment belongs to the same integrated book.
    supplements = building_sections.SUPPLEMENTS
    grouped = {}
    for edition in editions:
        key = (edition["discipline"], edition["edition"])
        if key in grouped:
            raise ValueError("Duplicate building edition in this discipline")
        grouped[key] = {}
    by_source = {key: Counter() for key in grouped}
    seen = set()
    for check in checks:
        if check["status"] != "experimental":
            continue
        area, label, rule = check["discipline"], check["edition"], check["rule"]
        key = (area, supplements.get((area, label), label))
        if key not in grouped:
            raise ValueError(f"Unregistered building edition for {rule}")
        if (area, rule) in seen:
            raise ValueError(f"Duplicate experimental building check {rule}")
        seen.add((area, rule))
        grouped[key][rule] = label
        # Separate the actual decision source from the edition it concerns.
        by_source[key][check["source"].partition("#")[0]] += 1
    result = {}
    for (area, edition), by_rule in grouped.items():
        result.setdefault(area, {})[edition] = {
            **rule_counts(area, set(by_rule), outcomes),
            "checksByEditionLabel": dict(sorted(Counter(by_rule.values()).items())),
            "checksBySource": dict(sorted(by_source[area, edition].items())),
        }
    return result


# The publisher samples cover only the specified six-page excerpts.
SAMPLES = {
    "ofc-2025-sample.csv": (
        "5141", 188, "2025 OFC",
        "403dee2daceb96dd703c849c937327374764b21be26a84b591a2a53f3382688c",
    ),
    "ossc-2025-occupancy.csv": (
        "5102", 64, "2025 OSSC",
        "6501f08137a0f2bea19674e51580a8f680d33c55d350883e2ac98c691a869ac4",
    ),
}


def sample_links(filename, locators, register):
    """Reconcile all implemented claims against the specific page of the sample."""
    product, offset, edition, digest = SAMPLES[filename]
    url = f"https://shop.iccsafe.org/media/wysiwyg/material/{product}L25-Sample.pdf"
    expected = {
        rule for rule, r in register.items()
        if r["source"].partition("#")[0] == url
    }
    seen = set()
    locations = set()
    for row in locators:
        page = int(row["page"])
        key = (row["identifier"], page)
        if (
            key in locations or not row["topic"] or not row["gap"]
            or not 1 <= page <= 6 or int(row["printedPage"]) != offset + page
        ):
            raise ValueError(f"Invalid sample locator in {filename}")
        locations.add(key)
        for rule in row["rules"].split():
            if rule in seen or rule not in expected:
                raise ValueError(f"Invalid sample link for {rule}")
            r = register[rule]
            if (
                r["edition"] != edition or r["sha256"] != digest
                or r["source"] != f"{url}#page={page}"
                or r["provision"] != row["identifier"]
            ):
                raise ValueError(f"Recheck {rule} against the registered sample")
            seen.add(rule)
    if seen != expected or not seen:
        raise ValueError(f"Missing sample links in {filename}")


def inventory(request):
    editions = rows("building-editions.csv")
    discipline = request.get("discipline")
    register = rows("building-checks.csv")
    if "sectionBook" in request:
        sku = request["sectionBook"]
        if not isinstance(sku, str) or sku not in building_contents.BOOKS:
            raise ValueError("Select a publisher SKU from publisherContents.books")
        area = building_contents.BOOKS[sku].discipline
        if discipline is not None and discipline != area:
            raise ValueError("Select a publisher book in the requested discipline")
        if "rule" in request:
            raise ValueError("Select a section book or a single rule")
        discipline = area
    rule = request.get("rule")
    if "rule" in request:
        areas = {
            row["discipline"]
            for row in register
            if row["rule"] == rule
            and row["status"] == "experimental"
            and (discipline is None or row["discipline"] == discipline)
        }
        if len(areas) != 1:
            raise ValueError("Select an experimental rule in the requested discipline")
        discipline = areas.pop()
    if discipline is not None:
        editions = [e for e in editions if e["discipline"] == discipline]
        if not editions:
            raise ValueError("Unknown building discipline")
    selected = {e["discipline"] for e in editions}
    checks = [r for r in register if r["discipline"] in selected]
    sources, index, topics = {}, [], {}
    authorities = {e["authority"] for e in editions}
    if "Portland Ordinance 192231" in authorities:
        sources["Portland Ordinance 192231"] = (
            "https://www.portland.gov/council/documents/ordinance/passed/192231"
        )
    for part in ["070", "077"]:
        for r in records("OctoberRules", part):
            if r["citation"] in authorities:
                sources[r["citation"]] = r["source"]
    if "fire" in selected:
        for book, part, citation in [
            ("Statutes", "021", "ORS 368.039"),
            ("Statutes", "028", "ORS 455.610"),
            ("OctoberRules", "077", "OAR 918-480-0125"),
        ]:
            row = next(r for r in records(book, part) if r["citation"] == citation)
            sources[citation] = row["source"]
            index.append(("fire", citation, citation, "review", None))
    if "accessibility" in selected:
        sources["28 CFR 35.151 and 36.406"] = (
            "https://www.ada.gov/law-and-regs/design-standards/2010-stds/"
        )
        for r in records("Statutes", "027"):
            if re.fullmatch(r"ORS 447\.2\d\d", r["citation"]) and len(r["heading"]) > 7:
                sources[r["citation"]] = r["source"]
                linked = [
                    check for check in checks
                    if check["status"] == "experimental"
                    and check["source"] == r["source"]
                    and check["provision"].startswith(r["citation"][4:] + "(")
                ]
                if linked:
                    topics[len(index)] = {
                        "rules": [c["rule"] for c in linked],
                        "sha256": linked[0]["sha256"],
                        "gap": " ".join(dict.fromkeys(c["next"] for c in linked)),
                    }
                index.append(
                    ("accessibility", r["citation"], r["citation"], "statute", None)
                )
    if "boiler" in selected:
        statute = "ORS 480.525"
        statutes = {
            r["citation"]: r for r in records("Statutes", "032")
            if r["citation"] in (statute, "ORS 480.560")
        }
        source = statutes[statute]
        manifest = json.loads((CORPUS / "Statutes" / "manifest.json").read_text())
        digest = manifest["sources"][source["source"]]
        for citation, expected in (
            (statute, "8dc3dd9ff425eb92dd3aadeea9c8330f88980c28741f2b115a534ec5a65848ae"),
            ("ORS 480.560", "9ac6e707a591764024925cd97b4e914cd637342f5cb06b5529f387b08519963e"),
        ):
            item = statutes[citation]
            if (item["source"] != source["source"]
                    or hashlib.sha256(item["text"].encode()).hexdigest() != expected):
                raise ValueError("Recheck Oregon periodic inspection jurisdiction")
            sources[citation] = item["source"]
        topics[len(index)] = {
            "rules": [],
            "sha256": digest,
            "gap": "Confirm all statutory and rule exemptions before applying an inspection schedule.",
        }
        index.append(("boiler", "ORS 480.560", "ORS 480.560(1)", "review", None))
        topics[len(index)] = {
            "rules": [],
            "sha256": digest,
            "gap": "Confirm the nonboiler external piping boundary and installation-only inspection scope.",
        }
        index.append(("boiler", "ORS 480.560", "ORS 480.560(2)", "review", None))
        for check in checks:
            if (check["discipline"] == "boiler" and check["status"] == "experimental"
                    and check["provision"].startswith("480.525(")):
                if check["source"] != source["source"] or check["sha256"] != digest:
                    raise ValueError("Reconcile the boiler exemption statute")
                topics[len(index)] = {
                    "rules": [check["rule"]],
                    "gap": check["next"],
                    "sha256": check["sha256"],
                }
                index.append(("boiler", statute, "ORS " + check["provision"], "partial", None))
    if "manufactured" in selected:
        manufactured_chapters(checks, sources, index, topics)
    if authorities - sources.keys():
        raise ValueError("Missing building adoption record")
    books = {
        "26oesc": "electrical",
        "25omsc": "mechanical",
        "25oeesc": "energy",
        "25ossc": "structural",
        "26orsc": "residential",
        "23orsc": "residential",
        "6-2025": "fire",
    }
    specialty_locators.catalog(
        selected, records("OctoberRules", "077"), sources, index, topics, checks
    )
    if "fire" in selected:
        exhibit = "Portland 2026 Exhibit B headings"
        sources[exhibit] = pfc_locators.URL
        for row in pfc_locators.load():
            topics[len(index)] = {
                "kind": row.kind,
                "marker": row.marker,
                "status": row.status,
                "sha256": pfc_locators.PDF_SHA256,
                "rules": [],
                "gap": "Draft watermark. Verify adoption and the integrated Portland text before use.",
            }
            index.append(("fire", exhibit, row.identifier, "review", row.page))
    if "structural" in selected:
        ossc_appendix_q.catalog(sources, index, topics)
    for r in records("BuildingStandards", "000"):
        name = r["citation"]
        area = books.get(
            name.split()[1].split("-")[0] if name.startswith("BCD") else name.split()[1]
        )
        if area in selected:
            sources[name] = r["source"]
            if name == "BCD 26orsc-ch01":
                manifest = CORPUS / "BuildingStandards" / "manifest.json"
                document = "26orsc-ch01"
                digest = orsc_2026_locators.DOCUMENTS[document][0]
                if (
                    r["source"] != orsc_2026_locators.url(document)
                    or json.loads(manifest.read_text())["sources"][r["source"]]
                    != digest
                ):
                    raise ValueError(
                        "Recheck the ORSC administration snapshot against the corpus"
                    )
                chapter = [
                    x for x in orsc_2026_locators.load() if x.document == document
                ]
                headings = {
                    (x.identifier, x.page)
                    for x in chapter
                    if x.marker == "heading" and x.kind in ("section", "subsection")
                }
                if headings != set(locators(name, r["text"])):
                    raise ValueError(
                        "ORSC administration headings differ from the corpus"
                    )
                posting = [
                    item["rule"] for item in checks
                    if item["provision"] == "R109.1.7" and item["status"] == "experimental"
                    and item["edition"] == "2026 ORSC" and item["sha256"] == digest
                    and item["source"] == sources[name] + "#page=13"
                ]
                for row in chapter:
                    rules = posting if (
                        row.identifier == "R109.1.7" and row.marker == "heading" and row.page == 13
                    ) else []
                    topics[len(index)] = {
                        "kind": row.kind,
                        "marker": row.marker,
                        "marking": row.marking,
                        "sha256": digest,
                        "rules": rules,
                        "gap": (
                            "Confirm Chapter 11 selection, the measure table reference and the underlying reports."
                            if rules else
                            "Verify adoption, reserved sections and current authority. References and reprints are not independent code requirements."
                        ),
                    }
                    index.append(
                        (area, name, row.identifier, "partial" if rules else "source-locator", row.page)
                    )
                continue
            if name == "BCD 23orsc-errata":
                manifest = CORPUS / "BuildingStandards" / "manifest.json"
                orsc_hash = json.loads(manifest.read_text())["sources"][r["source"]]
                if orsc_hash != next(
                    row["sha256"] for row in checks if row["rule"] == "ductMeasures"
                ):
                    raise ValueError(
                        "Review changed ORSC errata before applying duct checks"
                    )
            if name == "BCD 25oeesc":
                manifest = CORPUS / "BuildingStandards" / "manifest.json"
                energy_hash = json.loads(manifest.read_text(encoding="utf8"))[
                    "sources"
                ][r["source"]]
            headings = list(locators(name, r["text"]))
            annotations = {}
            if name == "BCD 26oesc-table1-E":
                manifest = CORPUS / "BuildingStandards" / "manifest.json"
                digest = json.loads(manifest.read_text())["sources"][r["source"]]
                annotations = oesc_amendments.annotations(r["source"], digest, headings)
            for identifier, page in headings:
                scope = "source-locator"
                if name == "BCD 26oesc-table1-E" and identifier in (
                    "110.26(C)(3)",
                    "110.31(A)(4)",
                    "110.33(A)(3)",
                    "450.43(C)",
                    "480.10(E)",
                    "110.26(D)",
                    "110.34(D)",
                ):
                    scope = "partial"
                    lighting = identifier.endswith("(D)")
                    if lighting:
                        rules = (
                            ["panelLighting", "panelControls"]
                            if identifier == "110.26(D)"
                            else [
                                "highVoltageLighting",
                                "highVoltageControls",
                                "lightingService",
                            ]
                        )
                    else:
                        rules = [
                            "personnelOpening",
                            "personnelHardware",
                            "exitListing",
                            "exitActuator",
                            "exitForce",
                            "balancedPad",
                        ]
                        if identifier in ("110.31(A)(4)", "450.43(C)"):
                            rules.append("electricalLocks")
                    topics[len(index)] = {
                        "rules": rules,
                        "sha256": next(
                            row["sha256"] for row in checks if row["rule"] == rules[0] and "26oesc-table1-E" in row["source"]
                        ),
                        "gap": (
                            "Verify lighting outlets, remaining base requirements and field performance."
                            if lighting
                            else "Verify section scope and egress. OSSC installation checks require independent confirmation of the controlling provision."
                        ),
                    }
                elif name == "BCD 26oesc-table1-E" and identifier in (
                    "110.24(A)", "110.24(B)", "760.41(B)"
                ):
                    scope = "partial"
                    matches = [
                        row for row in checks
                        if row["rule"].startswith(("alarmCircuit", "serviceCurrent"))
                        and row["provision"] == identifier
                    ]
                    topics[len(index)] = {
                        "rules": [row["rule"] for row in matches],
                        "sha256": matches[0]["sha256"],
                        "gap": matches[0]["next"],
                    }
                elif name == "BCD 26oesc-table1-E" and identifier in (
                    "315.40", "332.30", "334.30", "348.30(A)", "350.30(A)", "362.30(A)",
                    "408.36", "440.14", "690.12", "422.5(A)", "406.26", "406.9(A)(1)(c)", "406.9(B)(1)(d)",
                ):
                    provision = {"406.26": "406.26(10)", "422.5(A)": "422.5(A)(6)"}.get(identifier, identifier)
                    matches = [
                        row for row in checks
                        if row["rule"].startswith((
                            "wiring", "panelProtection", "ductlessDisconnect", "outletProduct", "pumpProtection", "solarShutdown",
                        ))
                        and row["provision"].split()[0] == provision
                    ]
                    if not matches or any(
                        row["source"] != r["source"] + f"#page={page}"
                        or row["sha256"] != digest for row in matches
                    ):
                        raise ValueError("Recheck the electrical amendment page and hash")
                    scope = "partial"
                    topics[len(index)] = {
                        "rules": [row["rule"] for row in matches],
                        "sha256": digest,
                        "gap": matches[0]["next"],
                    }
                elif name == "BCD 26oesc-table1-E" and identifier == "394.12":
                    scope = "partial"
                    matched = [
                        row
                        for row in checks
                        if row["rule"].startswith("legacy")
                        and row["provision"].startswith("394.12 exception")
                    ]
                    topics[len(index)] = {
                        "rules": [row["rule"] for row in matched],
                        "sha256": matched[0]["sha256"],
                        "gap": "Review unchanged prohibitions and verify the referenced conductor and fuse tables independently.",
                    }
                elif name == "BCD 26oesc-table1-E" and identifier in (
                    "210.52(J)",
                    "210.52(E)(3)",
                    "210.63(A)",
                ):
                    scope = "partial"
                    matched = [
                        row
                        for row in checks
                        if row["rule"].startswith("receptacle")
                        and row["provision"].split()[0] == identifier
                    ]
                    topics[len(index)] = {
                        "rules": [row["rule"] for row in matched],
                        "sha256": matched[0]["sha256"],
                        "gap": "Check the full branch circuit requirements, applicable exceptions and any other required outlets.",
                    }
                elif name == "BCD 26oesc-table1-E" and identifier in (
                    "620.6",
                    "620.7(A)",
                    "620.51(B)",
                    "620.51(C)",
                    "620.51(C)(4)",
                ):
                    scope = "partial"
                    matched = [
                        row
                        for row in checks
                        if row["rule"].startswith(("liftDisconnect", "liftPower"))
                        and row["provision"] == identifier
                    ]
                    topics[len(index)] = {
                        "rules": [row["rule"] for row in matched],
                        "sha256": matched[0]["sha256"],
                        "gap": "Verify qualified access, working spaces, exceptions, residential installations and other elevator requirements.",
                    }
                elif name == "BCD 25oeesc" and identifier in ENERGY_TOPICS:
                    page, gap = ENERGY_TOPICS[identifier]
                    matched = [
                        r
                        for r in checks
                        if r["discipline"] == "energy"
                        and r["provision"].startswith(identifier)
                        and r["status"] == "experimental"
                    ]
                    if any(row["sha256"] != energy_hash for row in matched):
                        raise ValueError(
                            "Check OEESC source version against the rule register"
                        )
                    topics[len(index)] = {
                        "rules": [r["rule"] for r in matched],
                        "sha256": energy_hash,
                        "gap": gap,
                    }
                    if matched:
                        scope = "partial"
                elif name == "BCD 25oeesc":
                    topics[len(index)] = {"sha256": energy_hash}
                elif name == "BCD 25ossc-errata" and identifier in (
                    "918", "1604.5", "1705.2", "1705.15.4.1"
                ):
                    rules, gap = {
                        "918": (["osscErcesBackbone", "osscErcesConnection"],
                                "Only corrected protection items in 918.4. Review system listing, penetrations and design."),
                        "1604.5": (["osscAssemblyPrimary"],
                                   "Only footnote c. Verify the resulting risk category separately."),
                        "1705.2": (["osscWeldInspection"],
                                   "Only the two corrected weld rows. Check inspection exemptions and other welds."),
                        "1705.15.4.1": (["osscSfrmThickness"],
                                        "Check sampling procedures and average thickness separately."),
                    }[identifier]
                    linked = [r for r in checks if r["rule"] in rules]
                    scope, page = "partial", 2 if identifier in ("918", "1604.5") else 3
                    topics[len(index)] = {
                        "rules": rules, "sha256": linked[0]["sha256"], "gap": gap,
                    }
                elif name == "BCD 25ossc-ch34-amendments":
                    # Page numbers refer to the effective April amendment.
                    # The errata for the same section have a separate entry.
                    page = 1 if identifier.startswith("3404.") else 2
                    rules = {
                        "3404.5.2.1": ["snowRepair", "criticalRepair"],
                        "3404.5.2.1.1": ["snowRepair"],
                        "3404.5.2.1.2": ["criticalRepair"],
                        "3404.5.2.4": ["gravityRetrofit"],
                        "3405.3.3": ["gravityLoad", "alteredCapacity"],
                        "3407.6.2": ["gravityLoad", "roofLayerWeight"],
                        "3408.5.2": ["gravityLoad", "alteredCapacity"],
                    }[identifier]
                    scope = "partial"
                    topics[len(index)] = {
                        "rules": rules,
                        "sha256": next(
                            r["sha256"] for r in checks if r["rule"] == rules[0]
                        ),
                        "gap": (
                            "Verify damage classification, design loads and the new critical damage paragraph against the redline."
                            if identifier.startswith("3404.5.2.1")
                            else (
                                "Check all load paths and foundations. The snow exception continues on page two."
                                if identifier == "3404.5.2.4"
                                else "Verify snow and roof exceptions, independent design loads and the applicable alteration method."
                            )
                        ),
                    }
                elif name == "BCD 23orsc-R310-amend" and identifier == "R310.1":
                    scope = "partial"
                    topics[len(index)] = {
                        "rules": ["escapeOpenings"],
                        "gap": "October 2024 redline deletes the 36-inch width and exception 3. Verify special uses and opening eligibility independently.",
                        "sha256": next(
                            r["sha256"] for r in checks if r["rule"] == "escapeOpenings"
                        ),
                    }
                elif name == "BCD 25omsc-errata" and identifier in (
                    "507.2.11",
                    "C406.4.1",
                ):
                    scope, page = "partial", 1
                    matched = [
                        r
                        for r in checks
                        if r["discipline"] == "mechanical"
                        and r["provision"] == identifier
                        and r["status"] == "experimental"
                    ]
                    topics[len(index)] = {
                        "rules": [r["rule"] for r in matched],
                        "sha256": matched[0]["sha256"],
                        "gap": (
                            "The correction deletes the specific 904.12 reference. Verify the applicable building code independently."
                            if identifier == "507.2.11"
                            else "Verify Appendix C scope, test procedure, unresolved service pressure boundary and LP-gas alternatives."
                        ),
                    }
                elif name == "BCD 23orsc-errata" and identifier == "R324.4.1":
                    scope = "partial"
                    topics[len(index)] = {
                        "rules": ["pvRoofFraming"],
                        "sha256": orsc_hash,
                        "gap": "Apply the corrected maximum spacing and verify the framing and bracing conditions separately.",
                    }
                elif name == "BCD 23orsc-errata" and identifier == "R324.7.4":
                    scope = "partial"
                    topics[len(index)] = {
                        "rules": ["solarReadyReservation", "solarReadyLabel"],
                        "sha256": orsc_hash,
                        "gap": "Check the corrected reservation and label alongside R324.7.2 eligibility and panel approval.",
                    }
                elif name == "BCD 23orsc-errata" and identifier.startswith("N"):
                    rules = {
                        "N1101.1": ["ductMeasures"],
                        "N1101.1(2)": [
                            "ductMeasures",
                            "gasMeasure23",
                            "airMeasure23",
                            "groundMeasure23",
                        ],
                        "N1105.3": ["ductMeasures"],
                        "N1105.3.2": [
                            "ductWrap",
                            "ductSeamOverlap",
                            "ductSeamSeal",
                            "ductCrawlFloor",
                        ],
                        "N1105.3.3": [
                            "ductWrap",
                            "ductFill",
                            "ductCover",
                            "ductCrawlFloor",
                            "ductVapor",
                        ],
                    }.get(identifier, [])
                    scope = "partial" if rules else "review"
                    topics[len(index)] = {
                        "sha256": orsc_hash,
                        "rules": rules,
                        "gap": (
                            "Verify actual compliance with additional measures and project eligibility."
                            if "ductMeasures" in rules
                            else "Compare the corrected provision with the integrated residential edition."
                        ),
                    }
                elif name == "BCD 23orsc-errata" and identifier == "R310.1":
                    topics[len(index)] = {
                        "review": "Compare the May correction with the later October 2024 amendment."
                    }
                if name == "BCD 26oesc-table1-E" and identifier == "TIAs":
                    interim = oesc_amendments.interim_amendments(
                        (AUDIT / "oesc-2026-tias.csv").read_bytes()
                    )
                    oesc_amendments.link_interim(interim, checks, sources, index, topics)
                    topics[len(index)] = interim
                    if interim["rules"]:
                        scope = "partial"
                if (identifier, page) in annotations:
                    topic = topics.setdefault(len(index), {})
                    topic.update(
                        sha256=oesc_amendments.SHA256,
                        amendment=annotations[identifier, page],
                    )
                    topic.setdefault("rules", [])
                    topic.setdefault("gap", "Verify the governing date under OAR 918-305-0020 and check remaining provisions.")
                index.append((area, name, identifier, scope, page))
    if "residential" in selected:
        summary = "ORSC 2023 amendment summary"
        summary_url = orsc_summary_locators.URL
        summary_hash = orsc_summary_locators.PDF_SHA256
        sources[summary] = summary_url
        linked_summary = {}
        for check in checks:
            if check["source"].split("#")[0] != summary_url:
                continue
            if check["sha256"] != summary_hash:
                raise ValueError("Reconcile the reviewed 2023 summary sources")
            start = int(check["source"].split("#page=")[1])
            for part in check["provision"].split(" and "):
                key = (
                    part.split(",")[0].removeprefix("Table "),
                    "table" if part.startswith("Table ") else "subsection",
                    start,
                )
                # Height and sheathing continue on page 74 under the page 73 heading.
                if check["rule"] in ("pvRoofHeight", "pvRoofSheathing"):
                    if key != ("R324.4.1", "subsection", 74):
                        raise ValueError("Recheck the PV structural continuation")
                    key = ("R324.4.1", "subsection", 73)
                linked_summary.setdefault(key, []).append(check["rule"])
            # One gas/liquid connection finding serves both printed provisions.
            if check["rule"] in ("commonVentPilot", "commonVentEntry"):
                linked_summary.setdefault(("M1804.3.2.1", "subsection", 175), []).append(check["rule"])
        snapshot = orsc_summary_locators.SNAPSHOT.read_bytes()
        found = set()
        for row in orsc_summary_locators.decode(snapshot):
            identifier, kind, page = row["identifier"], row["kind"], int(row["page"])
            key = (identifier, kind, page)
            rules = linked_summary.get(key, [])
            if rules:
                found.add(key)
            gap = "Check the marked changes, later corrections and applicability against the integrated edition."
            if rules and identifier.startswith(("G24", "M1307.", "M15", "M16", "M17", "M18", "M19", "M20", "M21", "M22", "M23", "R322.", "R324.", "R330.")):
                gap = " ".join(dict.fromkeys(
                    check["next"] for check in checks if check["rule"] in rules
                ))
            elif rules and kind == "table":
                gap = "Check the heating measure footnote and water heater alternatives against the integrated text. See the errata for rating pairs."
            elif rules and identifier in ("M1305.1.2.1", "M1305.1.3.3"):
                gap = "Verify the applicable electrical code, actual switch operation and device proximity."
            elif rules:
                gap = "New construction only. Check the continuation on page 164, removal path, all service sides, electrical provisions and interpretation 08-02."
            topics[len(index)] = {
                "kind": kind,
                "marker": row["marker"],
                "related": row["related"] or None,
                "sha256": summary_hash,
                "rules": rules,
                "gap": gap,
            }
            index.append(
                (
                    "residential",
                    summary,
                    identifier,
                    "partial" if rules else "review",
                    page,
                )
            )
        if found != set(linked_summary):
            raise ValueError(
                "Check the residential summary identifier, kind and PDF page"
            )
        chapter = "ORSC 2026 Chapter 11"
        sources[chapter] = orsc_energy_locators.URL
        raw = orsc_energy_locators.SNAPSHOT.read_bytes()
        if hashlib.sha256(raw).hexdigest() != orsc_energy_locators.SNAPSHOT_SHA256:
            raise ValueError(
                "Recheck the ORSC energy locators against the reviewed chapter"
            )
        energy_links = {
            "N1104.2.1": ["insulationAttic26"],
            "N1104.2.2": ["insulationDepth26"],
            "N1104.2.5": ["insulationVent26", "insulationRecess26"],
            "N1104.2.6": ["insulationBaffle26"],
            "N1104.2.7": ["insulationBuried26"],
            "N1104.2.8": ["insulationRecess26"],
            "N1104.2.9.1": ["insulationHatch26"],
            "N1104.2": ["insulationProduct26"],
            "N1104.2.3": ["insulationBatt26"],
            "N1104.2.4": ["insulationExposure26"],
            "N1104.9.1": ["insulationVapor26"],
            "N1104.9.2": ["insulationCover26"],
            "N1104.2.9.1.1": [
                "insulationHatch26",
                "insulationDam26",
                "insulationAccess26",
            ],
            "N1104.2.9.2": ["insulationDoor26"],
            "N1104.2.9.3": ["insulationStair26"],
            "N1102.3(1)": ["envelopeAlteration26"],
            "N1104.4.1": ["envelopeLabel26", "thermalFeature26"],
            "N1104.4.2": ["envelopeSolarium26"],
            "N1104.4.4": ["envelopeAlteration26"],
            "N1104.5.1": ["envelopeHeaders26"],
            "N1104.5.2": ["envelopeHeaders26"],
            "N1104.5.3": ["envelopeBelowGrade26"],
            "N1104.6": ["envelopeCeiling26"],
            "N1104.7": ["envelopePerimeter26"],
            "N1104.7.1": ["envelopeHydronic26"],
            "N1110.1": ["simAnnual26"],
            "N1110.2": ["simAnnual26", "simEnvelope26"],
            "N1110.4": ["simPermit26", "simOccupancy26"],
            "N1110.5.1": ["simTool26"],
            "N1110.5.3": ["simInputs26"],
            "N1110.6.1": ["simTool26"],
            "N1110.6.2": ["simVendor26"],
            "N1110.6.4.1": ["simPermit26"],
            "N1110.6.4.2": ["simOccupancy26"],
            "N1105.4.1.3": ["backupLockout26", "backupEvent26"],
            "N1104.3": ["openingRate26", "openingSeal26"],
            "N1104.4.3": ["openingRate26", "openingTest26", "openingListing26"],
            "N1104.8": [
                "openingSeal26",
                "airGeneral26",
                "airCeiling26",
                "airAttic26",
                "airWalls26",
                "airKnee26",
                "airRim26",
                "airFloor26",
                "airShaft26",
                "airGarage26",
                "airLights26",
                "airBath26",
                "airBoxes26",
                "airBoots26",
            ],
            "N1104.8.1": ["airContinuity26", "airSealant26"],
            "N1104.8.2.1": ["airPlate26"],
            "N1112.1": ["thermalVolume26", "thermalSunroom26"],
            "N1115.1": ["thermalFeature26"],
            "N1114.2": ["thermalSkyShare26", "thermalSkyBuild26"],
            "N1114.1": ["thermalTesting26"],
            "N1114.2.1": ["thermalSkyDefault26", "doorDefaultRating"],
            "N1114.3": ["doorDefaultRating"],
            "N1114.3(2)": [
                "doorDefaultLite",
                "doorDefaultGap",
                "doorDefaultCoating",
                "doorDefaultBreakMaterial",
                "doorDefaultRating",
            ],
            "N1115.2.1": ["thermalWindowLabel26"],
            "N1115.3": ["thermalSkyLabel26"],
            "N1115.4": ["thermalSunLabel26"],
            "N1115.5": ["thermalSkyCalculated26"],
            "N1115.7": ["thermalDistribution26"],
            "N1115.2": ["thermalFeature26", "thermalWindowLabel26"],
            "N1115.6": ["thermalSunLabel26", "envelopeSolarium26"],
            "N1113.1": ["openingGlass26"],
            "N1116.1": ["openingSeal26"],
            "N1109.2": ["eriScore26"],
            "N1109.3": ["eriEnvelope26"],
            "N1109.4": ["eriVerification26"],
            "N1109.5.1": ["eriSoftware26"],
            "N1109.5.2.1": ["eriPermit26"],
            "N1109.5.2.2": ["eriOccupancy26"],
            "N1105.4.1": [
                "thermostat26",
                "temperatureLow26",
                "temperatureHigh26",
                "temperatureSequence26",
                "temperatureBand26",
            ],
            "N1105.4.3": ["thermostat26", "zoneControlInput"],
            "N1105.4.1.1": ["temperatureSetback26", "temperatureReset26"],
            "N1105.4.1.2": ["smartThermostat26"],
            "N1105.4.2": ["humidistat26", "humidityUpper26", "humidityLower26"],
            "N1105.8": [
                "splitOperation26",
                "splitFirstStage26",
                "splitBackup26",
                "splitException26",
            ],
            "N1106.1": ["mechanicalPipeR26"],
            "N1106.2": ["waterPipeR26", "heaterPipeR26"],
            "N1106.3": ["pipeShield26", "pipeTape26"],
            "N1107.2": ["homeInterior26", "homeNotice26"],
            "N1107.3": ["homeExterior26"],
            "N1107.4": ["homeVacancy26", "homeManual26"],
            "N1102.3(2)": [
                "gasMeasure26",
                "airMeasure26",
                "groundMeasure26",
                "combustionMeasure26",
                "gasWaterMeasure26",
                "pumpWaterMeasure26",
                "dwellingMeasureCompatibility",
                "dwellingMeasureCount",
                "dwellingMeasureDuctless",
                "dwellingMeasureUa",
                "dwellingMeasureVentilation",
                "dwellingMeasureRenewable",
            ],
            "N1105.6": ["fanEfficacy26"],
            "N1105.7": ["fanSupply26"],
            "N1102.3.1": ["ductMeasures26", "ductCooling26", "splitException26", "dwellingMeasureCount"],
            "N1102.3.2": ["ductMeasures26", "ductCooling26", "splitException26", "dwellingMeasureCount"],
            "N1104.8.2": [
                "ductBlower26",
                "openingSeal26",
                "airJoints26",
                "airBlower26",
                "airDuctTest26",
            ],
            "N1105.2": ["ductWrap26"],
            "N1105.3": ["ductOutsideLength26", "ductMeasures26"],
            "N1105.3.1": ["ductTest26", "ductReport26"],
            "N1105.3.1.1": ["ductLeakage26"],
            "N1105.3.2": [
                "ductWrap26",
                "ductFill26",
                "ductCover26",
                "ductDepthMarkers26",
                "ductVapor26",
            ],
            "N1105.3.3": [
                "ductWrap26",
                "ductCrawlFloor26",
                "ductSeamOverlap26",
                "ductSeamSeal26",
            ],
            "N1105.3.4": [
                "ductWrap26",
                "ductFill26",
                "ductCover26",
                "ductCrawlFloor26",
                "ductVapor26",
            ],
        }
        linked = {
            r["rule"]: r["next"]
            for r in checks
            if r["edition"] == "2026 ORSC"
            and r["sha256"] == orsc_energy_locators.PDF_SHA256
        }
        dependencies = {}
        for citation in rows("orsc-2026-dependencies.csv"):
            key = citation["identifier"], citation["kind"]
            dependencies.setdefault(key, []).append(
                {
                    "reference": citation["reference"],
                    "category": citation["category"],
                    "page": int(citation["page"]),
                }
            )
        for identifier, kind, page, marker in orsc_energy_locators.decode(raw):
            rules = (
                energy_links.get(identifier, [])
                if marker == "heading"
                and (
                    kind == "subsection"
                    or (
                        kind == "table"
                        and identifier
                        in ("N1105.6", "N1102.3(1)", "N1102.3(2)", "N1109.2", "N1104.8", "N1114.3(2)")
                    )
                )
                else []
            )
            unresolved = (identifier, kind, page) in orsc_energy_locators.UNRESOLVED
            gap = (
                "Verify the referenced identifier against the adopted edition."
                if unresolved
                else "Review this entry in context with its exceptions and dependencies."
            )
            topics[len(index)] = {
                "kind": kind,
                "marker": marker,
                "unresolved": unresolved,
                "dependencies": (
                    dependencies.pop((identifier, kind), [])
                    if marker == "heading"
                    else []
                ),
                "sha256": orsc_energy_locators.PDF_SHA256,
                "rules": rules,
                "gap": " | ".join(linked[k] for k in rules) or gap,
            }
            index.append(
                (
                    "residential",
                    chapter,
                    identifier,
                    "partial" if rules else "review",
                    page,
                )
            )
        if dependencies:
            raise ValueError(
                "Reconcile the energy references with the indexed headings"
            )
    if "energy" in selected:
        evidence = {
            r["source"]: r["sha256"] for r in rows("oeesc-project-evidence.csv")
        }
        for r in checks:
            if r["discipline"] != "energy" or not r["provision"].startswith("Form "):
                continue
            url, page = r["source"].split("#page=")
            if evidence.get(url) != r["sha256"]:
                raise ValueError(
                    "Reconcile the BCD form edition before using its checks"
                )
            name = "BCD " + url.split("/")[-1].removesuffix(".pdf")
            sources[name] = url
            topics[len(index)] = {
                "sha256": r["sha256"],
                "rules": [r["rule"]],
                "gap": r["next"],
            }
            index.append(("energy", name, r["provision"], "partial", int(page)))
    for area, name, filename, source_rule in [
        (
            "structural",
            "ICC 2025 Oregon Structural Specialty Code sample",
            "ossc-2025-occupancy.csv",
            "osscClaimTenantLoad",
        ),
        (
            "fire",
            "ICC 2025 Oregon Fire Code sample",
            "ofc-2025-sample.csv",
            "ofcPathCeiling",
        ),
        (
            "fire",
            "Yamhill access and supply guide April 2026",
            "yamhill-2026-guide.csv",
            "yamhillFireGrade",
        ),
        (
            "fire",
            "Yamhill fire agencies May 2026",
            "yamhill-2026-access.csv",
            "fireRoadWidth",
        ),
        (
            "fire",
            "Portland 2026 Exhibit B access",
            "pfc-2026-access.csv",
            "pdxHydrantWidth",
        ),
        (
            "residential",
            "ORSC 2023 HVAC bulletin",
            "orsc-2023-ducts.csv",
            "ductWrap",
        ),
        (
            "residential",
            "ORSC 2023 sleeping loft amendment",
            "orsc-2023-lofts.csv",
            "loftFloorArea",
        ),
        (
            "plumbing",
            "OPSC 2026 selected provisions",
            "opsc-2026-selected.csv",
            "cleanoutFront",
        ),
        (
            "electrical",
            "NFPA 70 2026 selected provisions",
            "nec-2026-working-space.csv",
            "panelDepth",
        ),
        (
            "structural",
            "Portland BOD 06-01",
            "portland-bod-06-01.csv",
            "stallHeadProjection",
        ),
        (
            "electrical",
            "Portland BOD 97-01",
            "portland-bod-97-01.csv",
            "serviceBarrierRating",
        ),
        (
            "plumbing",
            "Portland BOD 19-09",
            "portland-bod-19-09.csv",
            "commercialAAVJustification",
        ),
        (
            "mechanical",
            "Portland BOD 19-08",
            "portland-dryer-louver.csv",
            "dryerLouverPlacement",
        ),
        (
            "mechanical",
            "OMSC 2025 Oregon SAM 25-01",
            "omsc-2025-refrigerant.csv",
            "shaftRated",
        ),
        (
            "mechanical",
            "OMSC 2025 selected provisions",
            "omsc-2025-access.csv",
            "applianceDepth",
        ),
    ]:
        if area not in selected:
            continue
        register = {
            r["rule"]: r
            for r in checks
            if r["discipline"] == area and r["status"] == "experimental"
        }
        source = register[source_rule]
        sources[name] = source["source"].split("#page=")[0]
        locators_for_source = rows(filename)
        if filename in SAMPLES:
            sample_links(filename, locators_for_source, register)
        for r in locators_for_source:
            rules = r["rules"].split()
            if set(rules) - register.keys() or not r["gap"]:
                raise ValueError(f"Invalid coverage entry in {filename}")
            item = (
                area,
                name,
                r["identifier"],
                "partial" if rules else "review",
                int(r["page"]),
            )
            index.append(item)
            topics[len(index) - 1] = {
                "printedPage": r["printedPage"],
                "topic": r["topic"],
                "sha256": source["sha256"],
                "rules": rules,
                "gap": r["gap"],
            }
    interpretation_links(checks, sources, index, topics)
    if "accessibility" in selected:
        ada_chapters(checks, sources, index, topics)
    if "plumbing" in selected:
        raw = (AUDIT / "opsc-2026-identifiers.txt").read_bytes()
        if (
            hashlib.sha256(raw).hexdigest()
            != "cb9762426570494f32bd880012b2f9b09ee7df8b6f4b9e8af609a2b3b85d4846"
        ):
            raise ValueError("Unexpected OPSC identifier snapshot")
        sources["OPSC 2026 TOC"] = next(
            e["reader"] for e in editions if e["discipline"] == "plumbing"
        )
        plumbing_ids = raw.decode().splitlines()
        for identifier in plumbing_ids:
            index.append(
                (
                    "plumbing",
                    "OPSC 2026 TOC",
                    identifier,
                    plumbing_scope(identifier),
                    None,
                )
            )
        crosswalk = plumbing_crosswalk(set(plumbing_ids), sources, index, topics)
    prefix = request.get("prefix")
    evidence = rows("building-ifc.csv")
    result = {
        "editions": editions,
        "sources": sources,
        "checks": checks,
        "locatorCounts": dict(Counter(i[1] for i in index)),
        "coverageByEdition": edition_coverage(editions, checks, evidence),
        "coverageByDiscipline": coverage_summary(
            selected, editions, checks, index, evidence
        ),
        "complete": False,
        "warning": "Partial index only. A locator does not establish adoption, text verification, or implementation.",
    }
    if rule is not None:
        result["checks"] = [row for row in checks if row["rule"] == rule]
        result["ifcExamples"] = ifc_examples(evidence, discipline, rule)
    if "plumbing" in selected:
        result["plumbingCrosswalk"] = crosswalk
    if prefix is not None:
        if not isinstance(prefix, str) or not prefix.strip():
            raise ValueError("Supply a nonempty provision prefix")
        result["locators"] = [
            {
                **dict(
                    zip(("discipline", "source", "identifier", "scope", "page"), item)
                ),
                **topics.get(i, {}),
            }
            for i, item in enumerate(index)
            if item[2].startswith(prefix)
        ]
    result["publisherContents"] = building_contents.lookup(selected, prefix)
    if "sectionBook" in request:
        result["sectionReview"] = building_sections.review(
            request["sectionBook"], checks, ifc_outcomes(evidence)
        )
    return result
