# Narrative scenarios and acceptance coverage

All people and addresses are synthetic. Story tables describe the current implementation; passing them does not establish legal completeness or LHI parity. See `validation/` for actual execution results, not an assumed pass.

| Tag | Persona / scenario | Purpose and expectation | Destination |
| --- | --- | --- | --- |
| `foreclosure_one_owner` | Rosa prepares an affidavit with time to file | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `download foreclosure forms` |
| `foreclosure_two_owners` | Rosa and Luis both sign | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `download foreclosure forms` |
| `cutoff_today` | Rosa acts exactly 15 days before sale | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `download foreclosure forms` |
| `too_late` | Rosa has only 14 days before sale | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `deadline help` |
| `old_proceeding` | Elena has an April 21 proceeding | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `older proceeding help` |
| `effective_date` | Elena has an April 22 proceeding | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `download foreclosure forms` |
| `not_homestead` | Kai asks about an investment property | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `unsupported property or representative` |
| `not_occupied` | Kai does not occupy the property | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `unsupported property or representative` |
| `five_units` | Kai owns a five-unit building | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `unsupported property or representative` |
| `deceased_owner` | Nia is acting for a deceased parent | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `unsupported property or representative` |
| `already_postponed` | Morgan already used owner postponement | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `prior postponement help` |
| `unpublished` | Avery has no published notice yet | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `publication help` |
| `declines_redemption` | Jordan declines the five-week tradeoff | Verify the supported route or a specific help screen without losing the session or preparing an inappropriate affidavit. | `redemption help` |

## Invalid-date scenario

- `future_recording_date`: Rosa enters a notice recording date in the future. The interview must reject that date on the question screen instead of generating an affidavit.

## Additional review

Inspect long-answer pagination, signatures, mobile/keyboard navigation, and PDF reading order. Compare output with source forms and client-approved examples. Test limitations that require manual extra sheets as limitations, not as automated completion.

- `sale_date_review`: Rosa corrects the sale date to within 14 days. Edit existing answers and assert the changed document or help screen.
- `unknown_recording_date`: Rosa does not know the recording date. Assert the help screen that explains how to find it.

## Edit, resume, and document regression expectations

These expectations follow technical invariants and the existing supported route. They do not establish that the screening or deadline rules are legally approved.

Every independent scenario must start a fresh Chromium browser and Docassemble session. The runner rejects a reused server session ID when starting a new interview. Resume steps intentionally retain the same saved session within their scenario. Cleanup follows ALKiln reporting and must stop the owned browser process before the next scenario; a failed cleanup remains a failed hook.

API-readiness tests require authenticated access before browser setup, reject HTTP 403 without exposing the credential, and bound an unresponsive API request. A failed preflight must stop the runner before Cucumber begins polling server status.

| Tag | Expected outcome |
| --- | --- |
| `gate_recovery` | Changing the proceeding date to April 21, publication to No/unknown, redemption election to No, prior postponement to Yes, or homestead to No leads to the matching help screen without download links. Correcting that answer restores downloads while retaining the completed owner and county answers. |
| `county_document_edit` | A new affidavit uses the corrected county and omits the old county; the earlier downloaded PDF retains its original contents. |
| `owner_document_edit` | A corrected owner's name replaces the old name in the regenerated affidavit and execution block; the old downloaded copy is preserved. |
| `owner_list_edit` | Adding a second owner creates two names and two signature lines; removing that owner removes their name and restores one signature line. |
| `last_owner_guard` | Owner review retains at least one required owner instead of offering deletion of the sole owner. |
| `sale_document_edit` | An August 20, 2030 sale produces an August 5 cutoff; changing it to September 20 produces September 5 in the separate printable instructions. The new affidavit contains the new sale date, and old downloads retain their prior values. |
| `deadline_recovery` | Repeated late-date corrections refresh the displayed cutoff and retain help without downloads. Reopening that saved session and correcting to a timely date reaches the filing notice and documents. A subsequent review edit to a late date blocks downloads again; correction restores documents with the new sale/cutoff while old downloads remain unchanged. Corrections from help to sales 14, 15, and 16 days away respectively reach help, the filing notice, and the filing notice under the current rule. |
| `persisted_resume` | Closing the original tab and reopening the same server session preserves completed answers and supports edits and fresh downloads. |
| `partial_resume` | Reopening recording-date help preserves the unfinished session; entering the found date permits completion. |
| `server_clock` (opt-in) | With an isolated date provider, the saved session changes from downloads to deadline help across Minnesota midnight in both CST and CDT, even though the UTC calendar date stays unchanged. A corrected sale date restores the supported route. |

PDF assertions inspect actual downloads, including separate affidavit and instruction files, and count exact signature-label lines rather than matching the signatures heading. Clock cases use `tests/fixtures/clock_resume.yml`, which includes the ordinary interview and overrides only the date provider in the disposable server. See [DEVELOPMENT.md](DEVELOPMENT.md) for commands and [TEST_RESULTS.md](TEST_RESULTS.md) for execution evidence.

The Docker build also checks the installed package inventory: required interview/template resources must be present and test/local-tool namespaces and clock fixtures must be excluded. This check inspects the built distribution rather than assuming that source-directory placement keeps test files out of the wheel.

The separate `tests/fixtures/browser_lifecycle.feature` injects browser faults without changing interview answers. `@tab_cleanup` leaves extra tabs whose individual close calls never resolve; the next scenario must use a different browser with one page. `@cleanup_failure` stalls browser shutdown and must fail its cleanup hook after the owned process is terminated. Node cleanup tests additionally verify normal exit, rejected/unfinished shutdown, and that an unrelated child process remains untouched. This negative probe is not a passing interview scenario and is excluded from the ordinary feature glob.

## Remaining review limitations

No live LHI parity comparison, production deployment, full screen-reader audit, or client legal-content acceptance is claimed. See IMPROVEMENTS.md for the ordered remaining work. Extra-sheet workflows must be reviewed as manual steps.
