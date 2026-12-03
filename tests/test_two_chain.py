"""Run the exact certificates for the actual two-chain research candidate.

These checks exercise Stokes identities, the closed differential system and
direct-integral jets, character-ring equations, and parameter inequalities.
They are not tests of the analytic or differential-Galois theorem inputs.
"""

import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]
CANDIDATE = ROOT / "notes/candidates/2026-12-03-two-chain-presentations"


class TwoChainCertificates(unittest.TestCase):
    def test_fixed_example_and_committed_certificate(self):
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "certificate.json"
            result = subprocess.run(
                [sys.executable, str(CANDIDATE / "check_eit_two_chain.py"),
                 "--output", str(output)],
                check=True, capture_output=True, text=True, timeout=180,
            )
            summary = json.loads(result.stdout)
            self.assertEqual(summary["status"], "PASS")
            self.assertEqual(summary["checks"], 407)
            expected = json.loads((CANDIDATE / "eit_two_chain_certificate.json").read_text())
            actual = json.loads(output.read_text())
            # The provenance field may differ between local and CI SymPy.
            expected.pop("sympy_version")
            actual.pop("sympy_version")
            self.assertEqual(actual, expected)

    def test_parameter_family(self):
        result = subprocess.run(
            [sys.executable, str(CANDIDATE / "check_two_chain_family.py")],
            check=True, capture_output=True, text=True, timeout=60,
        )
        certificate = json.loads(result.stdout)
        self.assertEqual(certificate["status"], "PASS")
        self.assertEqual(certificate["checks"], 41)


if __name__ == "__main__":
    unittest.main()
