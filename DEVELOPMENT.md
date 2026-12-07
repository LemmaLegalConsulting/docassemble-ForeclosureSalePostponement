# Development setup

Working repo: https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement
Original (`upstream`): https://github.com/AmandaSauber/docassemble-ForeclosureSalePostponement
The original local baseline used branch `setup/validation-and-review` and `http://localhost`. Use the isolated Docker runner below to test the current working tree without changing an existing server. No public deployment is performed by these checks.

## Static and template checks

```sh
uv venv .venv
uv pip install --python .venv/bin/python -r requirements-dev.txt
.venv/bin/dayamlchecker --style .
.venv/bin/python -m unittest discover -s tests -p 'test_*.py'
```

DAYamlChecker is pinned to source commit `5676a949ebca269325eb0d8bf0abad52eda4aa61` (source version 1.7.0). URL and accessibility checks stay enabled. Errors fail CI; warnings remain review work. GitHub Actions also runs template regression tests. Use `uv run --no-project --with-requirements requirements-dev.txt ...` if running tools without installing this interview's runtime dependencies.

`requirements-dev.txt` also pins PyYAML, ALToolbox, and Docassemble base for the deadline tests. Those tests use the actual runtime date and business-day helpers. They verify the current calculation and printable output, not the unresolved legal counting rules in [FORM_SOURCES.md](FORM_SOURCES.md).

Docassemble imports `pyzbar` even for these date tests. On Ubuntu 24.04, install its native library before running the suite:

```sh
sudo apt-get update
sudo apt-get install -y --no-install-recommends libzbar0t64
export NLTK_DATA="$PWD/.venv/nltk_data"
python -c 'import nltk, os; [nltk.download(name, download_dir=os.environ["NLTK_DATA"], raise_on_error=True) for name in ("omw-1.4", "wordnet", "wordnet_ic", "sentiwordnet")]'
python -c 'import os, pathlib, zipfile; p = pathlib.Path(os.environ["NLTK_DATA"]) / "corpora"; zipfile.ZipFile(p / "wordnet.zip").extractall(p)'
```

CI uses Ubuntu 24.04 and installs the native library and language data explicitly. On Windows, pyzbar's bundled DLLs require the matching Visual C++ 2013 runtime; see [Microsoft's runtime downloads](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist/). The November 13 local run used DLLs extracted from Microsoft's signed bundle into ignored `env/technical-fixes/`, with a process-local DLL search path; it did not install a system runtime or mock Docassemble.

The interview requires the LemmaLegalConsulting branding fork. Both package metadata declarations pin revision `28accdd6a491edef748a404f5c3275d973028641` (version 0.0.2), which supplies `theme.yml`, its assets, and shared checkbox/radio spacing compatible with the tested DA 1.10.7 and 1.10.18 runtimes. No interview-level layout stylesheet is required.

## Run the interview locally

```sh
/home/quinten/venv/bin/dainstall --server localhost .
```

Open `http://localhost/interview?i=docassemble.ForeclosureSalePostponement:data/questions/foreclosure_sale_postponement.yml&new_session=1`.
Installing a package may restart the server; finish installations before starting browser suites. Use only synthetic test data.

## ALKiln story tables

### Isolated Docker run used by CI

With Docker Desktop running Linux containers, run this from the repository root:

```sh
python tests/run_docker_e2e.py
# Optional: leave the disposable server available for a browser walkthrough.
python tests/run_docker_e2e.py --port 8091 --keep-server
# Optional representative smoke test; the default runs every feature.
python tests/run_docker_e2e.py --tags '@e2e'
# Edit, help-recovery, saved-session, and regenerated-document regressions.
python tests/run_docker_e2e.py --tags '@edit_resume'
# Deadline-help corrections, cutoff boundaries, and refreshed sale-date documents.
python tests/run_docker_e2e.py --tags '@deadline_recovery or @cutoff_today or @too_late or @sale_document_edit'
# Opt-in browser tests of saved sessions across controlled Minnesota midnight.
python tests/run_docker_e2e.py --clock-tests
```

This needs only Python, Git, and Docker on the host. It builds from tracked and unignored working-tree files, including uncommitted changes. Ignored `env/` audit material is excluded. The server and browser images are pinned by digest; ALKiln is pinned to 5.17.1. Chromium and Poppler run in a separate test container.

The interview package and dependencies are installed while building the server image, before web workers start. The isolated config preloads `docassemble.ALToolbox.ThreePartsDate`, then readiness is checked at `/health_check?ready=1`. This replaces PR #3's asynchronous API install followed by a worker restart and root-page polling. It keeps the verified Lemma branding fork, so the older PR's duplicate local theme wrapper is unnecessary.

Package discovery is restricted to the `docassemble` namespace in both declarations. After installation, the image build runs `tests/check_distribution.py` against the actual distribution inventory: the interview and both templates must be present, while test/local-tool namespaces and controlled-clock fixtures must be absent. Test scripts still exist in the disposable source snapshot for verification; they are not installed as application packages.

The runner uses unique container/network names and binds the demo only to localhost. By default it removes its containers and network after testing; `--keep-server` prints the retained server's name and URL. It does not stop or alter existing Docassemble containers. Raw reports and downloads go to ignored `.alkiln-artifacts/ci/`. Disposable configuration and credentials go to `.alkiln-artifacts/docker/` and are excluded from the CI artifact upload. Source hashes and the exit code are retained in `run-metadata.json`.

The disposable server limits background Celery concurrency to one to reduce memory pressure during repeated PDF generation. This does not change application answers or assertions.

Both browser runners register `browser_lifecycle.cjs` before ALKiln so its cleanup runs after ALKiln's reports, sign-out, and interview deletion. Each scenario gets a new Chromium process and profile. New interview loads require a unique Docassemble session ID; deliberate resume steps reopen the saved session within that same scenario. `browser-lifecycle.jsonl` records browser shutdown and session-ID hashes without raw session URLs. Browser shutdown is bounded at 15 seconds, followed by a bounded process-exit check. A failed shutdown terminates only its owned browser process and fails the cleanup hook. The Docker browser uses `--init` to reap orphaned child processes. Setup retains its 90-second limit; no scenario or assertion is retried or suppressed.

Before Cucumber starts, both runners check authenticated access to `/api/user` with a bounded timeout. A rejected test credential stops the run with its HTTP status, without printing the key. This prevents ALKiln's server-status polling from waiting indefinitely on an unauthorized API.

The browser image build runs `node --test tests/browser_cleanup.test.cjs`. The explicit fault fixture `tests/fixtures/browser_lifecycle.feature` is outside the ordinary feature glob. Against a configured test server, select it with `ALKILN_FEATURE_GLOB=/workspace/tests/fixtures/browser_lifecycle.feature` and `ALKILN_BROWSER_LIFECYCLE_PROBE=1` when running `tests/run_alkiln_ci.py`. Tag `@tab_cleanup` must pass with a different browser after unclosable tabs; tag `@cleanup_failure` deliberately stalls shutdown and must return a failed cleanup hook and nonzero exit. Keep that negative probe separate from accepted interview runs.

`--clock-tests` runs only `tests/fixtures/midnight_resume.feature`. It installs a test-only wrapper interview and date provider into the disposable server; neither is included in the shipped interview. The browser writes explicit UTC instants to a shared test file, and the wrapper's `today()` converts them to Minnesota dates. The scenarios close the original tab and reopen the same persisted session across standard-time and daylight-time midnight boundaries, require deadline help without download links, and recover after correcting the sale date. Host, browser, and database clocks remain unchanged. These are controlled-date integration tests, not an overnight endurance test or legal approval of the cutoff rule.

The default run uses the ordinary interview and every feature under `data/sources/`; clock fixtures live outside that directory and require the separate opt-in run. The workflow includes a separate `clock_resume` job to run them automatically when published. `ALKILN_FEATURE_GLOB` selects the fixture for that run. Preserve each run's reports before another run overwrites the output filenames. Keep private configuration and raw session/download URLs in ignored local storage; publish only sanitized summaries.

Both browser runners explicitly select `tests/cucumber.cjs` and write JSON results as
`cucumber-results.json`. Cucumber otherwise discovers `cucumber.json` as configuration;
an empty or truncated report left by an interruption can then prevent startup. The
explicit configuration also lets reruns tolerate old `cucumber.json` artifacts without
deleting them. A partial report remains evidence of an incomplete run until a new run
finishes successfully; use the matching console output, summary, and exit code.

On Docker Desktop for Windows, a long local run returned `ENOMEM` while ALKiln wrote reports through the shared-folder mount. All interview assertions passed, but two reporting hooks failed, so that run was not accepted. Accepted local qualification uses one Cucumber process per feature, a Docker named volume at `/workspace/.alkiln-artifacts/ci`, and a `tar` export after each browser exits. Every copied file is SHA-256 verified before removing its volume; the aggregate must exactly match all original feature reports. Setup/reporting hooks are bounded at 90 seconds, matching the feature steps, rather than ALKiln's earlier 30-second default.

The exact local scripts and both failed and successful evidence remain under ignored `env/edit-resume/2026-11-30/`. The final clock-only retry kept both Celery queues active with `--pool=solo` in that disposable server to reduce memory use; original and modified worker scripts are preserved locally. No shipped application code or host clock is changed by that override. The default runner still uses one Cucumber process and a live bind mount; automating volume storage and interrupted-export recovery remains a follow-up. The December 2 browser/session isolation qualification passed all 34 ordinary scenarios in one process using Linux-volume reports; its evidence is under ignored `env/browser-isolation/2026-12-02/`. PR #10's initial GitHub clock job passed, while the ordinary job hit a setup timeout; follow-up GitHub results are separate from local qualification. Reporting/setup failures must not be treated as passing interview tests.

### Existing installed-server runner

Fixtures: `docassemble/ForeclosureSalePostponement/data/sources/scenarios.feature`.
Narratives and expected behavior: [TEST_SCENARIOS.md](TEST_SCENARIOS.md).

```sh
# Requires a checkout of ALKiln with its npm dependencies and Chromium installed.
# Defaults to ~/ALKiln; override ALKILN_PATH if needed.
.venv/bin/python tests/run_alkiln.py .
# Optional second argument is a Cucumber tag expression.
```

The runner uses the `localhost` entry in `~/.docassemblecli`, without printing or storing its key in tracked files. Install the package first. It tests the installed package rather than uploading a Playground. Reports, screenshots, and synthetic downloads go to ignored `.alkiln-artifacts/`. It requires Node, Chromium/Puppeteer, PyYAML, and `pdftotext` (Poppler).

Tested ALKiln checkout: `d7e4f42aa8a828013a8a229067697decf1322e5f`. `tests/steps.cjs` contains PDF assertions and narrow compatibility fixes for current Docassemble: button containers are divs, checkbox state is read from the native input, and Resume may change the question without changing the URL. Read-only error queries retry briefly if navigation replaces the DOM; input actions and assertion failures are never ignored. It also stops promptly on AssemblyLine's custom error screen. These are test-harness changes, not suppressed application failures. Reassess them when upgrading ALKiln.

## Template audit and decisions

`validation/template-labels.json` records the current labels and control tags. `validation/template-verification.json` records strict synthetic rendering and PDF checks. The workspace scripts `audit_current_templates.py` and `verify_templates.py` refresh them. Early one-time migration scripts are historical and should not be rerun against the edited templates.

Keep wet signatures, initials, execution dates, and witness/notarial attestations manual. Record substantive choices and sources in [DECISIONS.md](DECISIONS.md); keep the remaining release decisions in [IMPROVEMENTS.md](IMPROVEMENTS.md).
