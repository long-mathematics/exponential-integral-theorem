"""Run the finite formula checks for the December 12 candidate notes."""

import subprocess
import sys
import unittest
from pathlib import Path


class CandidateIdentities(unittest.TestCase):
    def test_exact_formulas(self):
        note = Path(__file__).resolve().parents[1] / "notes" / "candidates" / "2026-12-12-two-level-relations"
        subprocess.run([sys.executable, str(note / "verify.py")], check=True)


if __name__ == "__main__":
    unittest.main()
