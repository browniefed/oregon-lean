"""Write a source ZIP with stable timestamps, permissions and ordering."""

import re
import shutil
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from pdftext import digest


def bundle(name, root, files):
    Path("dist").mkdir(exist_ok=True)
    version = re.search(r'(?m)^version = "([0-9.]+)"', Path("lakefile.toml").read_text())[1]
    archive = Path(f"dist/{name}-{version}.zip")
    with ZipFile(archive, "w", compression=ZIP_DEFLATED, compresslevel=5) as out:
        for relative, path in sorted(files.items()):
            entry = ZipInfo(root + "/" + relative)
            entry.compress_type = ZIP_DEFLATED
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            with path.open("rb") as f, out.open(entry, "w") as destination:
                shutil.copyfileobj(f, destination, 1024 * 1024)
    with ZipFile(archive) as result:
        if result.testzip() is not None:
            raise RuntimeError("Bad archive")
    archive.with_suffix(".zip.sha256").write_text(digest(archive) + "  " + archive.name + "\n")
    print(archive, len(files), "files")
