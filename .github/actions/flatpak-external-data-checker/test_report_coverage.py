import json
import tempfile
import unittest
from pathlib import Path

from report_coverage import count_coverage


def result(*error_types, status="failed", **fields):
    return {
        "status": status,
        "delivery": "no_changes",
        "sources": [],
        "errors": [{"type": kind, "message": "Test error"} for kind in error_types],
        **fields,
    }


def report(*error_types, **fields):
    return {
        "schema_version": 1,
        "manifest": "/workspace/app.json",
        "started_at": "2026-12-04T20:25:32+00:00",
        "finished_at": "2026-12-04T20:25:33+00:00",
        "mode": "check",
        **result(*error_types, **fields),
    }


class ReportCoverageTest(unittest.TestCase):
    def test_counts_invocations_with_coverage_errors(self):
        branch = result("ManifestFileTooLarge", branch="branch/25.08")
        wrapped = {
            "type": "ManifestLoadError",
            "message": "Cannot validate update groups in an incomplete manifest: Can't open manifest file",
        }
        cases = [
            (report("ManifestFileTooLarge", "ManifestFileTooLarge"), (1, 0)),
            (report("ManifestFileTooLarge", "CheckerQueryError"), (1, 0)),
            (report("ManifestFileOpenError"), (1, 0)),
            (report("ManifestScopeError"), (1, 0)),
            (report(errors=[wrapped]), (1, 0)),
            (report(branches=[branch]), (1, 0)),
            (report("ManifestLoadError"), (0, 0)),
            (report("CheckerQueryError"), (0, 0)),
            (report(status="completed"), (0, 0)),
            (report(status="skipped"), (0, 0)),
            ({}, (0, 1)),
            (report(schema_version=2), (0, 1)),
            (report(started_at="yesterday"), (0, 1)),
            (report(pull_request={"url": "not a URI", "outcome": "created"}), (0, 1)),
            (report(sources=[None]), (0, 1)),
            (report(errors=[{"message": "Missing error type"}]), (0, 1)),
            (report(branches=[{"branch": "branch/25.08"}]), (0, 1)),
            (report(branches=None), (0, 1)),
        ]
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "report.json"
            for value, expected in cases:
                with self.subTest(value=value):
                    path.write_text(json.dumps(value))
                    self.assertEqual(count_coverage([path]), expected)

    def test_missing_and_invalid_reports(self):
        with tempfile.TemporaryDirectory() as directory:
            invalid = Path(directory) / "invalid.json"
            invalid.write_text("{} {}")
            missing = Path(directory) / "missing.json"
            self.assertEqual(count_coverage([invalid, missing]), (0, 2))


if __name__ == "__main__":
    unittest.main()
