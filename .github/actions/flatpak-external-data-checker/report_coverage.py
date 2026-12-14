import json
import sys
from pathlib import Path

from jsonschema import Draft202012Validator
from referencing import Registry, Resource


def report_validator():
    directory = Path(__file__).parent
    report = json.loads((directory / "report.v1.schema.json").read_text())
    source = json.loads((directory / "source-state.v1.schema.json").read_text())
    registry = Registry().with_resources(
        (schema["$id"], Resource.from_contents(schema)) for schema in (report, source)
    )
    return Draft202012Validator(
        report, registry=registry, format_checker=Draft202012Validator.FORMAT_CHECKER
    )


def is_coverage_error(error):
    if error["type"] in {
        "ManifestFileTooLarge",
        "ManifestFileOpenError",
        "ManifestScopeError",
    }:
        return True
    message = error["message"].partition(":")[0]
    return error["type"] == "ManifestLoadError" and (
        message == "Cannot validate update groups in an incomplete manifest"
    )


def count_coverage(paths):
    validator = report_validator()
    incomplete = unknown = 0
    for path in paths:
        try:
            report = json.loads(path.read_bytes())
        except (OSError, ValueError, RecursionError):
            unknown += 1
            continue
        if not validator.is_valid(report) or report["mode"] != "check":
            unknown += 1
            continue
        if any(
            is_coverage_error(error)
            for result in (report, *report.get("branches", []))
            for error in result["errors"]
        ):
            incomplete += 1
    return incomplete, unknown


if __name__ == "__main__":
    incomplete, unknown = count_coverage(map(Path, sys.argv[1:]))
    print(
        f"Incomplete manifest coverage: {incomplete}. This count can overlap with exit-code failures."
    )
    print(f"Coverage unknown: {unknown} due to missing or unusable health reports.")
