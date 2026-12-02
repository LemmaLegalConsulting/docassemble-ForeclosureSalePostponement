"""Install an opt-in clock wrapper into this disposable test server only."""
from pathlib import Path
import shutil
import sysconfig
import docassemble.ForeclosureSalePostponement as package

def main():
    fixtures = Path(__file__).resolve().parent / "fixtures"
    questions = Path(package.__file__).resolve().parent / "data/questions"
    shutil.copyfile(fixtures / "clock_resume.yml", questions / "clock_resume.yml")
    shutil.copyfile(
        fixtures / "foreclosure_test_clock.py",
        Path(sysconfig.get_path("purelib")) / "foreclosure_test_clock.py",
    )
    print("Installed test-only date wrapper in the disposable server")


if __name__ == "__main__":
    main()
