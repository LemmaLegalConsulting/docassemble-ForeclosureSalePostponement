# Foreclosure Sale Postponement: prioritized review

Updated 2026-12-01 after the local edit/resume qualification. The counsel review set is merged in PR #8. `[x]` means the specific step is complete; `[ ]` means evidence or work is still required. Preparation, review, implementation, and verification are tracked separately. Preparing a request or passing software tests does not establish legal approval, office acceptance, or release readiness.

See [TEST_RESULTS.md](TEST_RESULTS.md) for execution evidence, [TEST_SCENARIOS.md](TEST_SCENARIOS.md) for coverage, and [FORM_SOURCES.md](FORM_SOURCES.md) for substantive questions. Automated passes do not establish legal acceptance or LHI parity.

## Completed implementation and verification

- [x] Replace the obsolete output PDF with a labeled 2026 statutory DOCX adaptation and separate printable instructions. Template labels are inventoried. Approval of the adaptation remains open below.
- [x] Implement the current supported-route gates and help screens for property/owner eligibility, proceeding date, prior owner postponement, publication, and the redemption election.
- [x] Provide recording-date help and recompute planning dates after sale-date edits. Broader help recovery and legal counting approval remain open below.
- [x] Verify repeated corrections from deadline help, saved-session recovery, 14/15/16-day correction boundaries, and updated documents in local Docker (December 1: 7 scenarios, 91 steps). The reported loop was not reproduced; its original date/site are unknown. See [TEST_RESULTS.md](TEST_RESULTS.md). Legal counting approval remains open.
- [x] Isolate each independent browser test in a fresh Chromium process and Docassemble session; bound cleanup and verify API access before setup. Local Docker passed the full 34 scenarios / 354 steps with 34 unique sessions and 34 browsers closed (December 2). See [TEST_RESULTS.md](TEST_RESULTS.md).
- [x] Remove purported electronic-notary collection and preserve manual execution fields. Require an explicit choice about the five-week redemption tradeoff.
- [x] Link the matching LawHelpMN resource in metadata, the introduction, downloads, and instructions, and include the shared branding theme.
- [x] Fix dependencies and affidavit formatting in [PR #5](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/5), restore end-to-end tests in [PR #3](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/3), and fix interrupted-test reruns in [PR #6](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/6). Verification details and limitations are in [TEST_RESULTS.md](TEST_RESULTS.md).
- [x] Prepare the counsel packet and publish the three linked [review requests](docs/counsel-review/README.md). Preparation does not close any counsel decision.

## What can move next

| Work | Who acts next | Dependency |
| --- | --- | --- |
| Resolve the remaining server dependency conflicts | Development | Compatibility remains open; edit/resume coverage is recorded in area 7 |
| Prepare a client-facing affidavit/applicability supplement and complete sample packets | Development | Can start now; see area 1 |
| Prepare office questions and usability/accessibility review scripts | Development | Can start now; see areas 4 and 5 |
| Route the [three counsel requests](docs/counsel-review/README.md) and identify reviewers | Client/project lead | Requests are ready; delivery to reviewers and assignments are not recorded |
| Approve legal rules, forms, and supported scope | Minnesota counsel and client | Written answers needed before implementing final legal behavior |
| Confirm office procedures and user success | Recording offices, sheriff, counselors, and intended-user reviewers | Review materials and reviewer participation needed |

Development can prepare proposals while review is pending. Record assumptions and keep proposed legal outcomes separate from approved acceptance criteria. Keep testing/unlisted status until release is authorized.

## Priorities by stage

All seven areas remain open overall. The completed steps below show progress without closing pending approvals. “Development” identifies work we can do; external reviewers still need to be assigned by the client/project lead.

### 1. P0 — Replacement statutory affidavit

- [x] **Preparation — Development:** Create the labeled 2026 DOCX adaptation, printable instructions, template inventory, and local counsel packet. Publish the [signatures and notarization request](docs/counsel-review/signatures-and-notarization.md) in [PR #8](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/8).
- [ ] **Preparation — Development; can start now:** Prepare a client-facing supplement covering the full affidavit, proceeding-date applicability and combined 2026 amendments, notice attachments/legal descriptions, and complete sample packets for office review. The three published requests do not cover every approval in this area.
- [ ] **Review — Minnesota counsel and recording officials; awaiting external review:** Approve the wording, applicability, required attachments, execution arrangements, and recordable packet/layout. The comparison Commerce blank still prints 2011; the adaptation is not represented as a newly issued numbered UCB form.
- [ ] **Implementation — Development; after review:** Apply approved wording and packet changes, or document that reviewed portions need no change. Record the approved form version and supported route.
- [ ] **Verification — Development and recording officials; after implementation:** Inspect complete rendered packets, test applicable proceeding-date boundaries against approved examples, and record office acceptance or required corrections.

### 2. P0 — Deadline and delivery instructions

- [x] **Preparation — Development:** Publish the [deadline and delivery request](docs/counsel-review/deadline-and-delivery.md) with current wording, official sources, examples, and a requested duty-by-duty response table in PR #8.
- [ ] **Review — Minnesota counsel; awaiting answers:** Resolve sections 645.15 and 645.151 separately for recording, sheriff filing, and attorney delivery, including what completes each act. Approve cutoff/help wording and independent boundary outcomes. The categorical no-extension assertion remains unresolved. Distinguish planning dates from legal completion deadlines and decide whether the postponed sale date should continue to require confirmation.
- [ ] **Implementation — Development; after review:** Apply approved counting rules, completion requirements, delivery instructions, and help wording consistently in the interview and printable instructions.
- [ ] **Verification — Development, with office confirmation where needed:** Test approved boundary dates, weekends, holidays, changed answers, and late/incomplete delivery scenarios; verify rendered instructions and document operational confirmation separately.

### 3. P1 — Supported scope and excluded routes

- [x] **Preparation — Development:** Implement current route gates/help and publish representative, uncertainty, and scope questions in the [eligibility and redemption request](docs/counsel-review/eligibility-and-redemption.md). The local packet also records proceeding-date questions.
- [ ] **Review — Minnesota counsel and client; awaiting decisions:** Decide whether older proceedings, estates, heirs, other representatives, and uncertain facts stay excluded or receive reviewed forms/logic. Approve useful referral and source-finding routes. Area 1 also requires proceeding-date applicability approval.
- [ ] **Implementation — Development; after review:** Implement the chosen scope and approved help routes. Expansion is required only if selected; a clearly explained, approved scope limit can close the scope decision.
- [ ] **Verification — Development and counselor/user reviewers:** Verify each supported and excluded route, unknown answers, and recovery paths against approved outcomes; confirm that users understand the next action.

### 4. P1 — Complete real-world workflow

- [x] **Preparation — Development:** Provide printable next steps and synthetic downloadable documents; current browser/PDF tests exercise downloads. This does not establish office acceptance or user success.
- [ ] **Preparation — Development and client; can start now:** Assemble complete sample packets, office questions, and a user observation script. Obtain authorized redacted proceeding documents where available; record missing evidence rather than inventing it. Identify participating offices, counselors, and intended users.
- [ ] **Review — Recording offices, sheriff, counselors, and counsel:** Confirm Abstract/Torrens and multicounty routing, fees, delivery methods, recorded-copy turnaround, recipients, receipts, and sale-date confirmation. Counsel resolves legal requirements; offices confirm their practices.
- [ ] **Implementation — Development; after review:** Incorporate confirmed operational steps, packet requirements, and usable help into the interview and instructions.
- [ ] **Verification — Offices and counselor/user reviewers, supported by development:** Review complete packets and observe intended users completing the workflow. Record whether users can explain the redemption tradeoff and that downloading does not file anything; resolve observed failures.

### 5. P2 — Publication and accessibility

- [x] **Implementation — Development, baseline only:** Add branding dependencies and matching help links, preserve testing/unlisted metadata, and provide tagged PDF output. Broader accessibility acceptance remains open.
- [ ] **Preparation — Development; can start now:** Prepare a review checklist and representative mobile, keyboard, screen-reader, and PDF tasks; identify language/translation needs with the client.
- [ ] **Review — Client, counsel for legal-help wording, and accessibility/user reviewers:** Review help/provider links, branding, language needs, and the proposed publication scope. Identify accessibility corrections and release requirements.
- [ ] **Implementation — Development; after findings:** Correct mobile, keyboard, screen-reader, PDF reading-order, wording, and presentation issues; provide agreed language support.
- [ ] **Verification — Development and appropriate reviewers:** Record accessibility and usability results and resolve material failures. Obtain client publication authorization after the other release requirements are satisfied; only then change testing/unlisted status.

### 6. P1 — Redemption and signer facts

- [x] **Preparation — Development:** Publish the [eligibility and redemption](docs/counsel-review/eligibility-and-redemption.md) and [signatures and notarization](docs/counsel-review/signatures-and-notarization.md) requests with current wording, sources, examples, and requested decisions in PR #8.
- [ ] **Review — Minnesota counsel and client; awaiting answers:** Approve statutory redemption-category collection, unknown/exceptional routes, each signer's required facts, shared versus separate notarial appearances, the redemption definition, and informed-election wording. Record related client scope choices consistently with areas 1 and 3.
- [ ] **Implementation — Development; after review:** Apply approved questions, help paths, signer/certificate changes, and completed execution arrangements. Preserve the ability to correct answers and regenerate documents.
- [ ] **Verification — Development and counselor/user reviewers:** Test independently approved examples, multiple owners, uncertain information, and changed answers; inspect execution blocks and assess understanding of the redemption tradeoff. Name/signature-count tests alone do not establish who must sign.

### 7. P1 — Edit, resume, and document verification

- [x] **Preparation — Development:** Establish the baseline scenarios and execution evidence in [TEST_SCENARIOS.md](TEST_SCENARIOS.md) and [TEST_RESULTS.md](TEST_RESULTS.md); identify remaining coverage below.
- [x] **Verification — Development, baseline only:** Pass the documented baseline checks. See [TEST_RESULTS.md](TEST_RESULTS.md) for coverage, evidence, and limitations.
- [x] **Preparation — Development:** Define technical outcomes for owner/county/proceeding-date/publication/election edits, help recovery, completed and partial saved sessions, regenerated PDFs, and old downloads. Document the scenarios in [TEST_SCENARIOS.md](TEST_SCENARIOS.md), including controlled Minnesota midnight cases in CST and CDT.
- [x] **Review — Development, technical scope:** Review expected outcomes independently of the implementation, distinguish signature-label lines from headings and affidavit output from printable instructions, and inventory the current dependency conflicts. Legal/operational outcomes remain subject to the reviews in areas 1–6.
- [x] **Implementation — Development:** Add browser and controlled-clock coverage, preserve the one-owner minimum during review and resume, and prepare a separate CI job for midnight cases. Reduce test-server worker concurrency after an out-of-memory failure. Restrict installed packages to the application namespace and check the built distribution so test/local tooling stays out of the application package.
- [x] **Verification — Development, scoped local qualification:** Pass all 30 ordinary scenarios (298 steps) in four independent feature processes, both controlled-midnight scenarios (28 steps), all six unit tests, static checks, and installed-package checks in local Docker. Inspect four rendered pages and retain hash-verified artifacts. See [TEST_RESULTS.md](TEST_RESULTS.md) and the [sanitized verification record](validation/edit-resume-results-2026-12-01.json). This qualifies the stated cases; it is not legal/office acceptance or proof that the default Windows monolithic runner is reliable.
- [ ] **Review and implementation — Development; remaining compatibility work:** Resolve or obtain an explicit supported-runtime disposition for the four `pip check` conflicts: Docassemble base/webapp 1.10.7 pin older certifi and Pillow versions than the tested installation. Passing application tests does not establish a compatible dependency set; do not undo the certificate-security requirement merely to silence the report.
- [ ] **P2 local-runner follow-up — Development:** Automate Linux-volume report storage and interrupted-export recovery for Windows Docker Desktop. Per-scenario browser/session isolation is now implemented and a complete 34-scenario run passed in one Cucumber process with Linux-volume reports. The live Windows shared-folder mode remains unqualified after earlier `ENOMEM` reporting failures. New GitHub checks are evaluated separately; this is distinct from interview and legal acceptance.

## Closure rule

Check off only the specific step supported by a linked decision, test result, reviewed artifact, or recorded acceptance. Review preparation is complete for the three published requests; their legal answers remain pending. The full local packet and raw audit evidence remain in ignored `env/`.

An area is complete when its required preparation, review, implementation, and verification steps are complete. An approved decision requiring no application change can satisfy implementation when that disposition is recorded. Shared approvals may support multiple areas, but each area's acceptance must be explicit. Final release requires legal/form approval, operational confirmation, technical verification, usability/accessibility acceptance, and client publication authorization.
