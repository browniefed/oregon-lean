import unittest

from expansion import anchors, references


class ExpansionTest(unittest.TestCase):
    def test_unicode_offsets_duplicate_numbers_and_contents(self):
        text = ("Contents\n1.10.005 Title ........ 1\n"
                "  1.10.005 Title\nThe city’s first rule applies to cafés.\n"
                "§ 1.10.005 Title\nA second edition retains the same number.")
        hits = list(anchors(dict(kind="city_ocr", citation="test", source="", text=text)))
        self.assertEqual([n for n, _, _ in hits], ["1.10.005", "1.10.005"])
        self.assertIn("cafés", text[hits[0][1]:hits[0][2]])
        self.assertEqual(hits[0][2], hits[1][1])
        self.assertEqual(hits[1][2], len(text))

    def test_explicit_reference_and_external_authority(self):
        t = ("   § 1.10.005 Title\nSee section 1.20.030, Chapter 3.10, "
             "ORS 90.300 and OAR 123-001-0001. Also 4.20.010.")
        rows = list(references({"text": t}))
        self.assertEqual([n for n, _, _ in rows], ["1.20.030", "3.10", "4.20.010"])
        self.assertEqual(rows[0][1], t.index("section"))

    def test_publisher_body_is_not_split_at_an_internal_number(self):
        t = "1.05.010 Statement\n2.10.030 is referenced by this section."
        self.assertEqual(list(anchors(dict(kind="web_section", number="1.05.010", text=t))),
                         [("1.05.010", 0, len(t))])


if __name__ == "__main__":
    unittest.main()
