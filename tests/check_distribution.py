"""Check the actual installed application distribution in the disposable server."""
from importlib.metadata import distribution
from pathlib import PurePosixPath


def main():
    package = distribution("docassemble.ForeclosureSalePostponement")
    files = {str(file) for file in package.files or []}
    metadata_root = next(
        PurePosixPath(file).parts[0]
        for file in files
        if file.endswith(".dist-info/METADATA")
    )
    unexpected = {
        PurePosixPath(file).parts[0]
        for file in files
        if not file.startswith("docassemble/")
        and PurePosixPath(file).parts[0] != metadata_root
    }
    assert not unexpected, f"Unexpected installed package roots: {sorted(unexpected)}"
    required = {
        "docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml",
        "docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement.docx",
        "docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement_next_steps.docx",
    }
    assert required <= files, f"Missing application resources: {sorted(required - files)}"
    assert not any("clock_resume.yml" in file or "foreclosure_test_clock.py" in file for file in files)
    print("Installed-package check passed: application resources present; tests and local tooling excluded")


if __name__ == "__main__":
    main()
