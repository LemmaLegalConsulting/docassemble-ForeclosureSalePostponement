# Foreclosure sale postponement: completion plan

Updated December 11, 2026, following client direction reported by the developer. PRs #13 and #14 are merged with passing checks.

Done means an approved interview, affidavit, and instructions that agree with each other, make the user's decisions clear, and support the agreed postponement workflow, followed by written client acceptance. The three completion steps below define the remaining work. Docker improvements and extra review scripts are in a separate follow-up backlog.

`[x]` means the stated work or approval is recorded; `[ ]` means a decision, change, or acceptance is still needed. Existing wording is client-approved as reported on December 11. This records client direction, not a separate attorney opinion or completed release acceptance.

## Current focus and owners

The current interview is ready for the client team to review for go-live. Existing wording is approved unless the client requests a change. The specific six-/twelve-month verification question remains visible for team disposition; it does not prevent handing over the current candidate for review.

| Work | Owner | Status / next action |
| --- | --- | --- |
| Playground and downloaded-packet review | Developer and client | **Ready now.** Review latest main, correct/edit answers, resume, and inspect the affidavit and instructions together. Report confusing wording or layout; personal review notes stay in ignored `env/`. |
| Original six-/twelve-month redemption period | Client team / SME | **One specific decision remains.** Establish how the category is verified, or explicitly approve retaining the current explanation/help route and record its limitations. The interview does not verify the category. |
| Wording and notice-based dates | Development | **Approved existing approach.** Use the relevant notice for each requested date; no new date-counting rule or general timeline calculator is requested. Fix confirmed defects and specific team findings. |
| Practical filing procedures | Client team, with relevant offices as needed | **Team review.** Confirm the selected workflow's methods, fees, turnaround, and acceptance; obtain office confirmation where needed. |
| Final acceptance and publication | Client team, supported by development / SME | **Next milestone.** Review a representative case, disposition the remaining redemption question and blocking findings, then explicitly approve the final version and go-live. |

## Completed foundation

- [x] Replace the obsolete output with a labeled adaptation of the 2026 statutory affidavit and separate printable instructions; preserve manual signatures and notarization fields.
- [x] Provide the current eligibility/help routes, explicit five-week redemption election, review/edit controls, branding, and matching help links.
- [x] Prepare the three review requests. Personal review requests, replies, and call materials stay in ignored `env/`. The December 11 direction approves existing wording; the specific original-period verification question remains below.
- [x] Complete the technical edit/resume, deadline-recovery, document-regeneration, and browser/session-isolation work in [PR #10](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/10), merged with all four GitHub checks passing. See [TEST_RESULTS.md](TEST_RESULTS.md) and [TEST_SCENARIOS.md](TEST_SCENARIOS.md) for coverage and limits.
- [x] Complete interview/instruction wording alignment and examples in [PR #11](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/11). Editorial consistency is complete; existing wording is client-approved under the December 11 direction.
- [x] Fix DA 1.10.18 checkbox/radio icon overlap in the shared LawHelpMN theme via [theme PR #2](https://github.com/LemmaLegalConsulting/docassemble-LawHelpMNBranding/pull/2), then adopt merged revision `28accdd6a491edef748a404f5c3275d973028641` in [PR #13](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/13), merged with all four GitHub checks passing. The temporary interview-level workaround is removed. Local full theme qualification passed 34 ordinary scenarios, two midnight/resume scenarios, and nine unit tests on each of DA 1.10.7 / AssemblyLine 4.9.0 and DA 1.10.18 / AssemblyLine 4.10.0. Targeted adoption and actual shared-theme layout/keyboard checks also passed on both. Raw evidence stays in ignored `env/`; the older runtime's dependency warnings remain separate from this completed layout fix.

## 1. Record client direction and the remaining redemption decision

**Owner: Client team / SME, with development recording the outcome.** Existing wording approval closes the blanket wording-review wait. Reopen a specific point when the client requests a change or review identifies a defect.

- [x] **Existing wording approved:** On December 11 the developer instructed that existing wording be treated as client-approved unless otherwise specified. Retain the current deadline/delivery, eligibility, signer/notarization, supported-scope, affidavit, and instruction wording. This does not establish new execution arrangements or expand supported users.
- [x] **Notice-based dates:** Record the client's direction to use the foreclosure notice for dates. The interview already asks for the scheduled sale in the current Notice of Mortgage Foreclosure Sale or a later Postponement Notice. The separate proceeding-version question asks for the recording stamp on the notice of pendency/lis pendens. Keep those distinct; do not substitute one notice's date for another field.
- [x] **No new counting rule:** Retain existing behavior under the wording approval. The earlier tentative suggestion to exclude all weekends/holidays is not a new instruction to convert periods to business days. No postponed-sale-date or redemption-expiry calculator is requested.
- [ ] **Original six-/twelve-month category — specific remaining question:** Decide which pre-sale evidence establishes the original period and how missing, conflicting, other, or exceptional periods are handled. The existing screen explains the alternatives and directs uncertain users to help, but does not collect or verify the category. Do not choose a default period or treat the general requirement to give notice as proof of a particular category. The client team/SME must either specify a verification change or explicitly accept the current explanation/referral approach and its limitation for the final supported scope.
- [x] **Approval provenance recorded:** Client direction is recorded through the developer's December 11 instruction; no separate reviewing-attorney identity or legal opinion was supplied. Earlier local requests remain historical review material. Final team acceptance and go-live authorization remain separate.

## 2. Apply the decisions and align the interview with the forms

**Next owner: Development, responding to specific client-team findings.** The comparison, wording alignment, and theme repairs are complete. No general wording rewrite is pending. Apply a new category-verification rule only when its requirements are specified.

- [x] Compare the decision screens with the actual affidavit and printable instructions and apply clear editorial corrections. The December 2 changes, merged in PR #11, align the filing steps, original-period explanation, signer help, and date-entry guidance. See [FORM_SOURCES.md](FORM_SOURCES.md) for the comparison and unresolved legal questions. Existing wording is client-approved; remaining work is the category decision and final team review.

| Decision or fact | Compare side by side | Review focus for the current supported route |
| --- | --- | --- |
| Which notice and dates apply? | Proceeding-date, current-sale-date, and deadline screens; affidavit paragraph 1; attachment directions and dated instructions | Distinguish the recording date, publication date, scheduled sale date, and completion cutoff. Identify the correct current notice and explain a later postponement notice consistently. |
| Which postponement applies? | Redemption screen; affidavit paragraphs 1 and 3 | Resolve the specific original-period verification decision in step 1. Explain why it determines the postponement length; users should not have to guess or believe five versus eleven months is a free choice. |
| What is the user agreeing to? | Introduction and redemption election; affidavit paragraph 3; shorter-redemption instructions | Explain redemption and the five-week tradeoff consistently, with a clear choice and useful help for uncertainty. |
| Which sworn facts and signers are required? | Property/owner questions and additional-owner list; affidavit paragraphs 1 and 2 and signature lines | Ask the approved facts for the relevant signers. Explain ownership/mortgage status, homestead, occupancy, and dwelling limits without allowing assumptions to substitute for required facts. |
| How is the document executed? | Signing explanations; affidavit oath/notarial certificate; review-and-sign instructions | Identify the approved signers and execution arrangements, including separate appearances when supported. Leave actual execution attestations for signing/notarization. |
| What happens after download? | Download screen; printable recording, filing, and delivery instructions; attached notice | Give the same approved sequence, recipients, deadlines, attachment requirements, recorded-copy requirements, receipts, and sale-date confirmation. Make clear that downloading does not complete those acts. |

- [x] Draft short examples/help for the existing affidavit's redemption alternatives, unknown/conflicting periods, notice date versus recording stamp, correcting the sale-date answer, listed signers, and property versus signing county. Keep the complete redemption explanation together in the printable instructions. No eligibility, date-counting, or sworn-affidavit rule was changed.
- [x] Record approval of the existing explanations/examples under the December 11 client direction. Users still receive help when information is missing; approval does not justify inventing facts or changing a true date to continue.
- [ ] Apply any specific changes requested by the client team, including a category-verification change if selected. If no change is requested, record that disposition instead of creating another rewrite task. Keep screens, forms, and help consistent.
- [ ] Verify affected behavior if review leads to changes. Retain the passing technical evidence; repeat relevant checks for new findings or changes. Confirm regenerated documents reflect edited answers and preserve resume behavior.

Implementation references: [interview screens and download instructions](docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml), [affidavit](docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement.docx), [printable instructions](docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement_next_steps.docx). Outstanding source questions are retained in [FORM_SOURCES.md](FORM_SOURCES.md).

## 3. Accept one complete, representative case and hand off

**Next owner: Client team, supported by development, the SME, and relevant offices.** Hand over the current review candidate now. Final acceptance requires disposition of the specific redemption question and blocking findings, followed by explicit go-live approval. No new round of standalone review scripts is required.

### Client review — ready now

- [ ] Complete the developer's DA playground walkthrough using latest main with the shared-theme update. Check the terms checkbox and property Yes/No controls, completion, answer edits, saved-session resume, and fresh downloads. Record actual review results; automated passes do not check off this walkthrough.
- [ ] Walk through one representative case with the client within the currently proposed scope, using authorized redacted proceeding documents where available. Record missing evidence and specific questions for the SME. Inspect the rendered affidavit, required attachments, and instructions together; revisit affected parts if the team requests changes.
- [ ] Confirm that the user can understand the postponement/redemption choice, answer the required facts truthfully, identify who signs and how, correct mistakes or seek help, and explain the steps after downloading. Check usability/accessibility for the agreed users, including relevant mobile, keyboard, screen-reader, and PDF reading-order needs; fix findings that prevent completion.

### Before final acceptance — team disposition and go-live

- [ ] Have the client team confirm practical acceptance and procedures for the selected recording office and sheriff, obtaining office confirmation where needed: appropriate recorder/registrar routing, multicounty handling where supported, packet layout, fees, recorded-copy turnaround, delivery methods/recipients, receipts, and confirmation of the postponed sale date. Record office practice separately from counsel's legal decisions.
- [ ] Correct blocking findings and verify the affected screens, rendered documents, and approved example outcomes. Record the final form version, supported scope, and any limitations.
- [ ] Confirm the agreed hosting/delivery environment works. Local DA 1.10.18 testing reports no broken dependency requirements; if the older tested stack remains supported, record a disposition for its four existing certifi/Pillow dependency-metadata conflicts or correct a blocking compatibility failure. Passing application tests alone does not resolve those conflicts; preserve the certificate-security requirement.
- [ ] Obtain written client acceptance of the final interview, affidavit, attachments, and instructions for the agreed use and handoff. Obtain publication authorization before changing testing/unlisted status.

**Completion rule:** Existing wording approval is recorded and does not remain a blanket blocker. Close the remaining work with client-team review, a documented disposition of the six-/twelve-month question, any necessary corrections/verification, and explicit acceptance/publication approval. Keep test/unlisted status until go-live is authorized.

## Follow-up backlog

These items are separate from the interview/form completion milestone. Bring any demonstrated defect that prevents the agreed use back into step 3.

- [ ] **Docker testing convenience:** Automate Linux-volume report storage and interrupted-export recovery; improve Windows live-bind report reliability. Existing test results and raw evidence remain available; this does not reopen completed edit/resume or session-isolation work.
- [ ] **Extra review materials:** Create reusable office questionnaires, facilitation scripts, expanded review packets, and broader usability/accessibility review scripts if useful for later rounds. The actual decisions and practical acceptance required above remain part of completion; producing more scripts is follow-up work.

Personal counsel drafts, call checklists, call PDFs, previews, and raw audit/testing evidence belong in ignored `env/`. Keep this checklist focused on the three completion steps; retain project verification history and sanitized evidence in TEST_RESULTS.md and `validation/`.
