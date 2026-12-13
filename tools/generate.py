"""Normalize official publications into JSON Lines and importable Lean books."""

import json
import re
import sys
from collections import Counter
from pathlib import Path

from fetch import CACHE, CITY, FORMER, LEG, SOS, chapters, ors_url
from lxml import html
from pdftext import digest, extract

OUT = Path("Portland/Corpus")
SOURCES = {}


def clean(s):
    return " ".join(s.replace("\u200b", "").replace("\xad", "").replace("\ufeff", "").split())


# Some city HTML contains control characters accepted by the HTML reader
# but forbidden when assigning to lxml text nodes.
CONTROL = re.compile(r"[\x00-\x08\x0b\x0c\x0e-\x1f\ufffe\uffff]")


def blocks(node):
    # Insert paragraph separators without inserting spaces in the middle of inline spans.
    for el in node.xpath(".//br|.//p|.//li|.//tr|.//h2|.//h3|.//div|.//td"):
        marker = " " if el.tag == "td" else "\u2029"
        el.tail = marker + CONTROL.sub(" ", el.tail or "")
        if el.tag in {"li", "p", "tr", "h2", "h3"}:
            el.text = marker + CONTROL.sub(" ", el.text or "")
    return "\n".join(s for s in map(clean, node.text_content().split("\u2029")) if s)


def load(path, url):
    path = CACHE / path
    SOURCES[url] = digest(path)
    if path.suffix == ".pdf":
        return extract(path).read_text(encoding="utf-8")
    return html.parse(str(path))


def record(citation, heading, source, text, kind="text"):
    if not citation or not text.strip() or not source.startswith("https://"):
        raise ValueError((citation, heading, source))
    return dict(
        citation=citation, heading=clean(heading), source=source, text=text.strip(), kind=kind
    )


def municipal(charter=False):
    root, folder, prefix, suffix = (
        ("charter", "articles", "Charter", "all-articles")
        if charter
        else ("code", "code", "PCC", "all")
    )
    index = load(root + ".index", CITY + "/" + root)
    ids = [
        u.split("/")[-1]
        for u in index.xpath("//main//a/@href")
        if re.fullmatch("/" + root + r"/\d+", u)
    ]
    assert len(ids) == (15 if charter else 34)
    for i in ids:
        if not charter and i == "33":
            continue
        doc = load(f"{folder}/{i}", f"{CITY}/{root}/{i}/{suffix}")
        for a in doc.xpath('//main//h3/a[@rel="bookmark"]'):
            heading = clean(a.text_content())
            ident = heading.removeprefix("Section ").split()[0].rstrip(".")
            body = blocks(a.getparent().getparent())
            kind = (
                "history"
                if re.search(
                    r"^\S+ (?:Reserve[d]?\.|Repealed\b)|\(Repealed by Ordinance", body, re.I
                )
                and len(body) < 300
                else "text"
            )
            yield record(prefix + " " + ident, heading, CITY + a.get("href"), body, kind)
        # Preserve article, chapter and title notes, including headings without children.
        for a in doc.xpath('//main//h2/a[@rel="bookmark"]'):
            par = a.getparent().getparent()
            heading = clean(a.text_content())
            parts = [
                blocks(div)
                for div in par.xpath('./div[not(contains(@class,"views-element-container"))]')
            ]
            yield record(
                prefix
                + " "
                + heading.split()[0]
                + " "
                + a.get("href").split("/")[-2]
                + ("." if not charter else "-")
                + a.get("href").split("/")[-1],
                heading,
                CITY + a.get("href"),
                "\n".join([heading] + parts),
                "heading",
            )
        main = doc.xpath("//main")[0]
        for el in main.xpath(
            './/div[contains(@class,"node--embedded")]|.//form|.//script|.//style'
        ):
            el.drop_tree()
        title = clean(doc.xpath("//title")[0].text_content().split("|")[0])
        yield record(
            prefix + (" Chapter " if charter else " Title ") + i,
            title,
            f"{CITY}/{root}/{i}/{suffix}",
            blocks(main),
            "heading",
        )


def zoning():
    index = load("code/33", CITY + "/code/33")
    pages = [index] + [
        load("zoning_html/" + p.name, CITY + "/code/33/" + p.name)
        for p in sorted((CACHE / "zoning_html").glob("*s"))
    ]
    assert len(pages) == 10
    for d in pages:
        for a in d.xpath('//main//a[contains(@href,".pdf")]'):
            label = clean(a.text_content())
            if not label.startswith("33."):
                continue
            u = a.get("href")
            text = load("zoning_pdf/" + u.split("/")[-1], CITY + u)
            yield record("PCC " + label.split()[0], label, CITY + u, text, "pdf")


def statutes(chs=None):
    index = load("ors", LEG + "/Pages/ORS.aspx")
    if chs is None:
        chs = chapters() + FORMER
    assert len(set(chs)) == 689
    volumes = 0
    for n in index.xpath('//*[@id="WebPartWPQ7"]//tbody[@groupstring]'):
        if n.get("id").count("_") != 1:
            continue
        volumes += 1
        a, b, count = map(
            int, re.search(r"Chapters (\d+)-(\d+).*\((\d+)\)", n.text_content()).groups()
        )
        assert sum(a <= int(re.match(r"\d+", c).group()) <= b for c in chs) == count, (a, b)
    if volumes != 19:
        raise ValueError(f"Expected 19 ORS volumes, found {volumes}")
    for ch in chs:
        yield from statute_chapter(ch)


def statute_chapter(ch):
    source = ors_url(ch)
    doc = load(("extra/" if ch in FORMER else "ors_html/") + ch, source)
    main = doc.xpath("//body")[0]
    former = "(Former Provisions)" in clean(main.text_content())[:170]
    printed = set()
    contents = set()
    pat = re.compile(r"^(" + ch + r"\.\d{3,4}[a-zA-Z]?)(?=\s|\[|$|\.)")
    key = "ORS Chapter " + ch
    label = key
    kind = "history" if former else "heading"
    buf = []
    # Tables of contents use plain digits. Printed section numbers in the
    # body are bold. Keep repeat versions instead of overwriting by number.
    for node in main.xpath(".//p|.//h1|.//h2|.//h3|.//li[not(.//p)]"):
        line = clean(node.text_content())
        if not line:
            continue
        m = pat.match(line)
        # Three printed headings lost their bold style across a line break.
        unstyled = (
            m and m[1] in {"818.020", "285B.664", "283.327"} and not key.startswith("ORS Chapter")
        )
        if m and (unstyled or node.xpath(".//b|.//strong")) and ch not in FORMER:
            bold = clean("".join(node.xpath(".//b//text()|.//strong//text()")))
            if unstyled:
                bold = line + " " + clean(node.getnext().text_content()).split(". (")[0]
            if bold.startswith(m[1]):
                if buf:
                    yield record(key, label, source, "\n".join(buf), kind)
                printed.add(m[1])
                key = "ORS " + m[1]
                label = bold[:350]
                kind = "history" if line[m.end() :].lstrip(". ").startswith("[") else "text"
                buf = []
        if m and key.startswith("ORS Chapter"):
            contents.add(m[1])
        buf.append(line)
    yield record(key, label, source, "\n".join(buf), kind)
    if contents - printed and not former:
        raise ValueError((ch, contents - printed))


def constitution():
    u = LEG + "/Pages/OrConst.aspx"
    doc = load("orsconst", u)
    for i in [2, 4]:
        part = doc.xpath(f'//*[@id="WebPartWPQ{i}"]//div[@class="ms-rtestate-field"]')[0]
        key = None
        body = []
        for el in part:
            if el.tag == "h2":
                if key:
                    yield record(key, key, u, "\n".join(body))
                key = "Or Const " + clean(el.text_content())
                body = []
            if key and isinstance(el.tag, str):
                body.append(blocks(el))
        yield record(key, key, u, "\n".join(body))


def procedure():
    u = LEG + "/Pages/orcp.aspx"
    doc = load("orcp", u)
    for el in doc.xpath("//details"):
        title = clean(el.xpath("./summary")[0].text_content())
        yield record("ORCP " + title.split()[1].lstrip("0"), title, u, blocks(el))


def session():
    d = load("session", LEG + "/Pages/Oregon-Laws.aspx")
    assert "2026 Regular" in clean(d.xpath('//*[@id="WebPartWPQ3"]')[0].text_content())
    for bill in ["HB3991", "HB3992"]:
        u = f"https://olis.oregonlegislature.gov/liz/2025S1/Downloads/MeasureDocument/{bill}/Enrolled"
        yield record(
            "2025S1 " + bill, bill + " enrolled", u, load("laws/2025S1-" + bill + ".pdf", u), "pdf"
        )
    for n in range(1, 143):
        u = f"{LEG}/lawsstatutes/2026orlaw{n:04}.pdf"
        text = load(f"laws/2026-{n}.pdf", u)
        yield record(f"Or Laws 2026 c.{n}", f"Oregon Laws 2026 chapter {n}", u, text, "pdf")


def rules():
    doc = load("compilation", SOS + "/displayCompilation.action?compRsn=143")
    for row in doc.xpath('//tr[td/a[contains(@href,"compDocRsn=")]]'):
        ch, name = [clean(t.text_content()) for t in row.xpath("./td")[:2]]
        num = row.xpath("./td/a/@href")[0].split("compDocRsn=")[-1]
        url = SOS + "/viewCompDocument.action?compDocRsn=" + num
        text = load("annual/" + num + ".pdf", url)
        # TOC entries share a line with their titles. Body headings are on
        # separate lines. Match in order to exclude page breaks in citations.
        text = text.replace("\f", "\n")
        toc = list(re.finditer(r"(?m)^(" + ch + r"-\d{3}-\d{4})  +\S", text))
        ids = []
        for m in re.finditer(r"(?m)^(" + ch + r"-\d{3}-\d{4})[ \t]*$", text):
            if (
                toc
                and m.start() > toc[-1].start()
                and len(ids) < len(toc)
                and m[1] == toc[len(ids)][1]
            ):
                ids.append(m)
        if len(ids) != len(toc) or (not ids and ch not in {"404", "699", "831"}):
            raise ValueError((ch, len(ids), len(toc)))
        intro = text[: ids[0].start()] if ids else text
        yield record("OAR Chapter " + ch, name, url, intro, "heading")
        for n, m in enumerate(ids):
            body = text[m.start() : ids[n + 1].start() if n + 1 < len(ids) else None]
            title = body.split("\n", 2)[1].strip()
            yield record("OAR " + m[1], title, url, body, "pdf")


def policies():
    index = load("policies", CITY + "/policies")
    for href in index.xpath('//main//a[starts-with(@href,"/policies/")]/@href'):
        doc = load("policy/" + href.split("/")[-1], CITY + href)
        for a in doc.xpath('//main//a[starts-with(@href,"/policies/")]'):
            heading = clean(a.text_content())
            code = heading.split()[0]
            if not any(c.isdigit() for c in code):
                code = heading.split(" - ")[0]
            yield record("Policy " + code, heading, CITY + a.get("href"), heading, "link")


BOOKS = {
    "CityCode": municipal,
    "Charter": lambda: municipal(True),
    "Zoning": zoning,
    "Statutes": statutes,
    "Constitution": constitution,
    "CivilProcedure": procedure,
    "SessionLaws": session,
    "AdministrativeRules": rules,
    "PolicyIndex": policies,
}


def generate(name, *, candidate=False):
    SOURCES.clear()
    records = sorted(BOOKS[name](), key=lambda r: r["citation"])
    if not records:
        raise ValueError("Empty book: " + name)
    expected = {
        "CityCode": 3525,
        "Charter": 362,
        "Zoning": 185,
        "Constitution": 41,
        "CivilProcedure": 81,
        "SessionLaws": 144,
        "AdministrativeRules": 40768,
    }
    if not candidate and name in expected and len(records) != expected[name]:
        raise ValueError(f"Recheck {name} source counts before updating snapshot")
    data = OUT / name
    data.mkdir(parents=True, exist_ok=True)
    chunks = []
    lines = []
    size = 0
    for i, r in enumerate(records):
        if not lines:
            first = r["citation"]
        line = json.dumps(r, ensure_ascii=False, separators=(",", ":")) + "\n"
        size += len(line.encode())
        lines.append(line)
        if (
            size >= 1_500_000
            and records[i + 1 : i + 2]
            and records[i + 1]["citation"] != r["citation"]
        ) or i == len(records) - 1:
            dest = data / f"{len(chunks):03}.jsonl"
            dest.write_text("".join(lines), encoding="utf-8")
            chunks.append(
                dict(
                    first=first,
                    last=r["citation"],
                    count=len(lines),
                    file=dest.name,
                    sha256=digest(dest),
                )
            )
            size = 0
            lines = []
    for stale in data.glob("*.jsonl"):
        if stale.name not in {c["file"] for c in chunks}:
            stale.unlink()
    manifest = dict(
        book=name,
        records=len(records),
        kinds=dict(Counter(r["kind"] for r in records)),
        distinct=len({r["citation"] for r in records}),
        chunks=chunks,
        sources=SOURCES,
    )
    (data / "manifest.json").write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
    print(name, manifest["records"], manifest["distinct"], manifest["kinds"], flush=True)
    with (OUT / (name + ".lean")).open("w") as out:
        print(
            "import Portland.Corpus.Model\n\n-- Generated by tools/generate.py.\nnamespace Portland.Corpus\n",
            file=out,
        )
        print("-- Manifest SHA-256: " + digest(data / "manifest.json"), file=out)
        for j, c in enumerate(chunks):
            print(f'private def part{j} : String := include_str "{name}/{c["file"]}"', file=out)
        print(f'\ndef {name[0].lower()+name[1:]} : Book := ⟨"{name}", #[', file=out)
        print(
            ",\n".join(
                f'  ⟨"{c["first"]}", "{c["last"]}", {c["count"]}, part{j}⟩'
                for j, c in enumerate(chunks)
            ),
            file=out,
        )
        print("]⟩\n\nend Portland.Corpus", file=out)


if __name__ == "__main__":
    for name in sys.argv[1:] or BOOKS:
        generate(name)
