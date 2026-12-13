"""Offline checks for city handoff and progress, without requiring Playwright."""

import csv
import io
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest.mock import AsyncMock, Mock, patch

import city_browser as cb


class CityBrowserTests(unittest.IsolatedAsyncioTestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.directory = Path(tmp.name)
        output = patch.object(cb, "OUT", self.directory)
        output.start()
        self.addCleanup(output.stop)
        self.job = ("Albany", "https://example.org/code", "entry")

    def test_roster(self):
        jobs = list(cb.inventory())
        self.assertEqual(len({city for city, _, _ in jobs}), 241)
        self.assertEqual(len(jobs), len({job[:2] for job in jobs}))
        self.assertTrue(all(url.startswith("https://") for _, url, _ in jobs))
        self.assertIn("state_profile", {job[2] for job in jobs})

    def test_classification(self):
        for status, title, body, widget, expected in [
            (403, "Just a moment...", "", False, "challenge"),
            (200, "", "Verify you are human", False, "challenge"),
            (200, "", "", True, "challenge"),
            (429, "Just a moment...", "", True, "rate_limited"),
            (
                403,
                "Attention Required! | Cloudflare",
                "Sorry, you have been blocked",
                False,
                "denied",
            ),
            (403, "", "", False, "denied"),
            (404, "", "", False, "http_error"),
            (200, "", "", False, "inspect"),
            (200, "Code", "City code " * 100, True, "loaded"),
        ]:
            with self.subTest(expected=expected):
                self.assertEqual(cb.classify(status, title, body, widget), expected)

    async def test_rate_limit_defers_only_same_host(self):
        jobs = [
            self.job,
            ("Other", "https://example.org/new", "entry"),
            ("Third", "https://other.example.org/", "entry"),
        ]
        context = Mock(new_page=AsyncMock(return_value=Mock(http=429, close=AsyncMock())))
        browser = Mock(new_context=AsyncMock(return_value=context))
        with (
            patch.object(cb, "navigate", AsyncMock(return_value=("rate_limited", []))) as nav,
            redirect_stdout(io.StringIO()),
        ):
            await cb.scan(browser, jobs, RuntimeError)
        self.assertEqual(nav.await_count, 2)
        self.assertEqual(
            [cb.read(j)["state"] for j in jobs], ["rate_limited", "deferred", "rate_limited"]
        )

    async def test_shared_url_is_opened_once_without_assigning_leads(self):
        jobs = [self.job, ("Other", *self.job[1:])]
        guide = Mock(is_closed=Mock(return_value=False), set_content=AsyncMock())
        guide.locator.return_value.evaluate = AsyncMock()
        page = Mock(
            http=200,
            bring_to_front=AsyncMock(),
            close=AsyncMock(),
            is_closed=Mock(return_value=False),
        )
        context = Mock(new_page=AsyncMock(side_effect=[guide, page]))
        browser = Mock(new_context=AsyncMock(return_value=context))
        nav = AsyncMock(return_value=("loaded", ["https://example.org/ordinances"]))
        with patch.object(cb, "navigate", nav), redirect_stdout(io.StringIO()):
            await cb.review(browser, jobs, RuntimeError)
            cb.report(jobs)
        nav.assert_awaited_once()
        self.assertEqual([cb.read(job)["state"] for job in jobs], ["loaded", "loaded"])
        self.assertNotIn("ordinances", (self.directory / "links.csv").read_text())
        with (self.directory / "report.csv").open() as f:
            self.assertEqual([r["shared_with"] for r in csv.DictReader(f)], ["Other", "Albany"])

    async def test_skip_then_resume(self):
        guide = Mock(is_closed=Mock(return_value=False), set_content=AsyncMock())
        guide.locator.return_value.evaluate = AsyncMock()
        page = Mock(
            http=200,
            bring_to_front=AsyncMock(),
            close=AsyncMock(),
            is_closed=Mock(return_value=True),
        )
        context = Mock(new_page=AsyncMock(side_effect=[guide, page, guide, page]))
        browser = Mock(new_context=AsyncMock(return_value=context))
        link = "https://example.org/ordinances"
        with (
            patch.object(cb, "navigate", AsyncMock(return_value=("challenge", []))),
            patch.object(cb.asyncio, "sleep", AsyncMock()),
            patch.object(
                cb,
                "inspect",
                AsyncMock(side_effect=[("challenge", []), ("loaded", [link]), ("loaded", [link])]),
            ),
            redirect_stdout(io.StringIO()),
        ):
            cb.save(self.job, "challenge", 403)
            await cb.review(browser, [self.job], RuntimeError)
            self.assertEqual(cb.read(self.job)["state"], "challenge")
            cb.report([self.job])
            self.assertIn("Albany", (self.directory / "challenges.csv").read_text())
            page.is_closed.return_value = False
            await cb.review(browser, [self.job], RuntimeError)
            cb.report([self.job])
        self.assertEqual(cb.read(self.job)["state"], "loaded")
        self.assertNotIn("Albany", (self.directory / "challenges.csv").read_text())
        with (self.directory / "links.csv").open() as f:
            self.assertEqual(
                list(csv.DictReader(f)),
                [{"city": "Albany", "source": self.job[1], "candidate": link}],
            )
