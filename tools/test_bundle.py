"""Release isolation checks using synthetic local files in a throwaway Git tree."""

import hashlib
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from zipfile import ZipFile

PACKAGER = Path(__file__).resolve().with_name("package.py")


class Release(unittest.TestCase):
    def setUp(self):
        work = tempfile.TemporaryDirectory()
        self.addCleanup(work.cleanup)
        self.repo = Path(work.name)
        self.git("init", "-q")
        (self.repo / "lakefile.toml").write_text('version = "1.2.3"\n')
        (self.repo / "audit").mkdir()
        (self.repo / "audit/record.csv").write_text("published\n")
        (self.repo / "tools").mkdir()
        (self.repo / "tools/check.py").write_text("print(123)\n")
        self.commit()

    def git(self, *args):
        subprocess.run(
            [
                "git",
                "-c",
                "user.name=Test",
                "-c",
                "user.email=test@example.org",
                "-c",
                "commit.gpgsign=false",
                *args,
            ],
            cwd=self.repo,
            check=True,
            capture_output=True,
        )

    def commit(self):
        self.git("add", ".")
        self.git("commit", "-qm", "Synthetic snapshot")

    def package(self):
        return subprocess.run(
            [sys.executable, str(PACKAGER)],
            check=False,
            cwd=self.repo,
            capture_output=True,
            text=True,
        )

    def test_only_commit_bytes(self):
        first = self.package()
        self.assertEqual(first.returncode, 0, first.stderr)
        archive = self.repo / "dist/oregon-lean-1.2.3.zip"
        expected = hashlib.sha256(archive.read_bytes()).hexdigest()
        (self.repo / "audit/record.csv").write_text("private summary\n")
        (self.repo / "audit/notes.md").write_text("private notes")
        self.git("add", "audit")
        (self.repo / "lakefile.toml").write_text('version = "9.9.9"\n')
        (self.repo / "tools/book.pdf").write_text("private book")
        (self.repo / "tools/check.py").unlink()
        (self.repo / "tools/check.py").symlink_to("book.pdf")
        archive.unlink()
        result = self.package()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(hashlib.sha256(archive.read_bytes()).hexdigest(), expected)
        self.assertEqual(
            archive.with_suffix(".zip.sha256").read_text().split()[0], expected
        )
        with ZipFile(archive) as z:
            self.assertEqual(
                z.namelist(),
                [
                    "oregon-lean/audit/record.csv",
                    "oregon-lean/lakefile.toml",
                    "oregon-lean/tools/check.py",
                ],
            )
            self.assertEqual(z.read("oregon-lean/audit/record.csv"), b"published\n")
            self.assertEqual(z.read("oregon-lean/tools/check.py"), b"print(123)\n")

    def test_reject_committed_book(self):
        (self.repo / "audit/standard.PDF").write_text("synthetic")
        self.commit()
        result = self.package()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("source-book permissions", result.stderr)
        self.assertFalse((self.repo / "dist").exists())

    def test_reject_committed_link(self):
        (self.repo / "audit/link").symlink_to("../lakefile.toml")
        self.commit()
        result = self.package()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("non-regular archive entry", result.stderr)
        self.assertFalse((self.repo / "dist").exists())
