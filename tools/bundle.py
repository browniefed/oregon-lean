"""Build reproducible source ZIPs from a committed tree, never local review files."""

import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from pdftext import digest


def release_tree(select):
    """Pin both the version and selected file contents to one Git tree."""
    if subprocess.check_output(["git", "rev-parse", "--show-prefix"]).strip():
        raise ValueError("Build archives at the root of the Oregon Lean Git checkout")
    tree = subprocess.check_output(["git", "ls-tree", "-rz", "--full-tree", "HEAD"])
    files = {}
    version_blob = None
    for record in tree.split(b"\0"):
        if not record:
            continue
        info, filename = record.split(b"\t", 1)
        mode, kind, blob = info.split()
        path = Path(filename.decode("utf-8"))
        if path == Path("lakefile.toml"):
            version_blob = blob
        relative = select(path)
        if relative is None:
            continue
        if kind != b"blob" or mode not in (b"100644", b"100755"):
            raise ValueError(f"Unexpected non-regular archive entry: {path}")
        if path.suffix.lower() in {".pdf", ".epub", ".mobi", ".djvu"}:
            raise ValueError(f"Review source-book permissions before packaging: {path}")
        if relative in files:
            raise ValueError(f"Duplicate archive entry: {relative}")
        files[relative] = blob
    if not version_blob or not files:
        raise ValueError("No committed release tree")
    config = subprocess.check_output(["git", "cat-file", "blob", version_blob]).decode()
    version = re.search(r'(?m)^version = "([0-9.]+)"', config)[1]
    return version, files


def copy_blob(git, blob, destination):
    git.stdin.write(blob + b"\n")
    git.stdin.flush()
    oid, kind, size = git.stdout.readline().split()
    if oid != blob or kind != b"blob":
        raise ValueError("Unexpected release object")
    remaining = int(size)
    while remaining:
        chunk = git.stdout.read(min(remaining, 1024 * 1024))
        if not chunk:
            raise EOFError("Incomplete release object")
        destination.write(chunk)
        remaining -= len(chunk)
    if git.stdout.read(1) != b"\n":
        raise ValueError("Missing release object delimiter")


def bundle(name, root, select):
    version, files = release_tree(select)
    Path("dist").mkdir(exist_ok=True)
    archive = Path(f"dist/{name}-{version}.zip")
    with TemporaryDirectory(dir="dist") as tmp:
        draft = Path(tmp) / archive.name
        with subprocess.Popen(
            ["git", "cat-file", "--batch"],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
        ) as git, ZipFile(draft, "w", compression=ZIP_DEFLATED, compresslevel=5) as out:
            for relative, blob in sorted(files.items()):
                entry = ZipInfo(root + "/" + relative)
                entry.compress_type = ZIP_DEFLATED
                entry.create_system = 3
                entry.external_attr = 0o100644 << 16
                with out.open(entry, "w") as destination:
                    copy_blob(git, blob, destination)
            git.stdin.close()
            if git.wait():
                raise RuntimeError("Could not read committed release objects")
        with ZipFile(draft) as result:
            if result.testzip() is not None:
                raise RuntimeError("Bad archive")
        draft.replace(archive)
    archive.with_suffix(".zip.sha256").write_text(
        digest(archive) + "  " + archive.name + "\n"
    )
    print(archive, len(files), "files")
