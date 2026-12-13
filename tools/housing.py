"""GPO 2025 Title 24, section-level XML. Keep reserved identifiers separate."""

import re

from fetch import get
from generate import BOOKS, SOURCES, clean, generate, record
from lxml import etree
from pdftext import digest


def sections():
    for volume in range(1, 6):
        url = f"https://www.govinfo.gov/bulkdata/CFR/2025/title-24/CFR-2025-title24-vol{volume}.xml"
        p = get((f"next/hud{volume}.xml", url))
        SOURCES[url] = digest(p)
        xml = etree.parse(str(p), etree.XMLParser(no_network=True, resolve_entities=False))
        for section in xml.xpath("//SECTION[not(ancestor::SECTION)]"):
            num = section.findtext("SECTNO").lstrip("§").strip()
            assert re.fullmatch("[A-Za-z0-9.-]+", num)
            key = "24 CFR " + num
            title = section.find("SUBJECT")
            reserved = section.find("RESERVED") is not None
            label = clean("".join(title.itertext())) if title is not None else key
            body = "\n".join(clean("".join(c.itertext())) for c in section)
            yield record(key, label, url, body, "history" if reserved else "federal_rule")


if __name__ == "__main__":
    BOOKS["FederalHousingRules"] = sections
    generate("FederalHousingRules")
