"""Check that platform-tolerant font comparison still rejects changed fonts."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from fontTools.ttLib import TTFont

from generate import equivalent_fonts


FONT = Path(__file__).resolve().parents[1] / 'fonts/CooliconsFillRegular.otf'


class FontEquivalenceTest(unittest.TestCase):
    def test_identical_font_matches(self):
        self.assertTrue(equivalent_fonts(FONT, FONT))

    def test_changed_outline_does_not_match(self):
        with TemporaryDirectory() as directory:
            changed = Path(directory) / 'changed.otf'
            with TTFont(FONT, recalcTimestamp=False) as font:
                font.recalcBBoxes = False
                charstrings = font['CFF '].cff.topDictIndex[0].CharStrings
                first, second = font.getGlyphOrder()[1:3]
                charstrings[first] = charstrings[second]
                font.save(changed)
            self.assertFalse(equivalent_fonts(FONT, changed))

    def test_changed_metadata_does_not_match(self):
        with TemporaryDirectory() as directory:
            changed = Path(directory) / 'changed.otf'
            with TTFont(FONT, recalcTimestamp=False) as font:
                font['OS/2'].fsType = 2
                font.save(changed)
            self.assertFalse(equivalent_fonts(FONT, changed))


if __name__ == '__main__':
    unittest.main()
