"""Expand the Legislature's published Oregon Laws session groups and verify counts."""

import re
from urllib.parse import quote, urljoin

from fetch import CACHE, LEG
from lxml import html

from oregon import BASE, batch


def groups():
    page = (CACHE / "session").read_text()
    table = html.fromstring(page).xpath('//*[@id="WebPartWPQ3"]')[0]
    view = table.get("webpartid")
    if not view:
        view = table.xpath(".//input[@webpartid]")[0].get("webpartid")
    view = view.strip("{}").upper()
    listid = re.search(
        r'ctx.listName = "\{([^}]+)\}";[\r\n ]+ctx.view = "\{' + re.escape(view) + r'\}"',
        page,
        re.I,
    )
    if not listid:
        start = page.lower().index('ctx.view = "{' + view.lower() + "}")
        guid = re.findall(r'ctx.listName = "\{([^}]+)\}"', page[:start])[-1]
    else:
        guid = listid[1]
    for el in table.xpath(".//tbody[@groupstring]"):
        year, name, count = re.search(
            r"Session\s*:\s*(\d{4}) (Regular|Special(?: \d+)?)\s*\u200e?\((\d+)\)",
            el.text_content(),
        ).groups()
        ctx = el.get("id").split("-")[0][4:]
        key = year + (
            "R1" if name == "Regular" else "S" + (name[-1] if name[-1].isdigit() else "1")
        )
        endpoint = (
            LEG
            + "/_layouts/15/inplview.aspx?List="
            + quote("{" + guid + "}")
            + "&View="
            + quote("{" + view + "}")
            + "&ViewCount="
            + ctx
            + "&IsGroupRender=TRUE&DrillDown=1&GroupString="
            + el.get("groupstring")
        )
        yield int(year), name, int(count), key, "session_index/" + key, endpoint


def entries():
    for y, name, count, key, p, url in groups():
        docs = html.parse(str(BASE / p)).xpath('//a[contains(@href,"/lawsstatutes/")]')
        if len(docs) != count:
            raise ValueError((key, len(docs), count))
        for a in docs:
            label = " ".join(a.text_content().split())
            source = urljoin(LEG + "/", a.get("href")).replace("http://", "https://")
            yield y, name, key, label, source


if __name__ == "__main__":
    batch([(p, url) for y, name, count, key, p, url in groups()], 3)
    print(len(list(entries())))
