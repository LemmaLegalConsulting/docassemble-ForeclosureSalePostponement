# Foreclosure sale postponement: completion plan

Updated December 7, 2026, after PR #13 merged with all four GitHub checks passing.

Done means an approved interview, affidavit, and instructions that agree with each other, make the user's decisions clear, and support the agreed postponement workflow, followed by written client acceptance. The three completion steps below define the remaining work. Docker improvements and extra review scripts are in a separate follow-up backlog.

`[x]` means the stated work is supported by evidence; `[ ]` means a decision, change, or acceptance is still needed. Preparing a review request or passing software tests does not establish legal approval.

## Current focus and owners

The current interview is ready for client review. Final release still requires the outstanding decisions, any resulting corrections, and written acceptance.

| Work | Owner | Status / next action |
| --- | --- | --- |
| Playground and downloaded-packet review | Developer and client | **Ready now.** Review latest main, correct/edit answers, resume, and inspect the affidavit and instructions together. Report confusing wording or layout; personal review notes stay in ignored `env/`. |
| Original redemption period and other legal rules | Minnesota counsel, with client scope decisions | **Waiting on counsel.** The December 1 original-period follow-up remains unanswered in the available record. Step 1 lists the required decisions. |
| Apply approved legal decisions | Development | **Waiting on recorded answers.** Existing wording alignment is complete; confirmed technical/usability defects can still be fixed now. |
| Practical filing procedures | Client/developer with recording offices and sheriff | **Needs office confirmation.** Confirm methods, fees, turnaround, and acceptance separately from legal approval. |
| Final acceptance and publication | Client and counsel, supported by development | **Pending.** Complete the representative-case review and resolve blocking findings before written acceptance/publication approval. |

## Completed foundation

- [x] Replace the obsolete output with a labeled adaptation of the 2026 statutory affidavit and separate printable instructions; preserve manual signatures and notarization fields.
- [x] Provide the current eligibility/help routes, explicit five-week redemption election, review/edit controls, branding, and matching help links.
- [x] Prepare the three counsel review requests. Personal review requests and call checklists are now kept locally under ignored `env/`; the substantive decisions remain in this plan. The December 1 call raised how to establish the original redemption period; counsel's follow-up answer remains pending.
- [x] Complete the technical edit/resume, deadline-recovery, document-regeneration, and browser/session-isolation work in [PR #10](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/10), merged with all four GitHub checks passing. See [TEST_RESULTS.md](TEST_RESULTS.md) and [TEST_SCENARIOS.md](TEST_SCENARIOS.md) for coverage and limits.
- [x] Complete interview/instruction wording alignment and examples in [PR #11](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/11). Editorial consistency is complete; counsel approval of the legal explanations remains open below.
- [x] Fix DA 1.10.18 checkbox/radio icon overlap in the shared LawHelpMN theme via [theme PR #2](https://github.com/LemmaLegalConsulting/docassemble-LawHelpMNBranding/pull/2), then adopt merged revision `28accdd6a491edef748a404f5c3275d973028641` in [PR #13](https://github.com/LemmaLegalConsulting/docassemble-ForeclosureSalePostponement/pull/13), merged with all four GitHub checks passing. The temporary interview-level workaround is removed. Local full theme qualification passed 34 ordinary scenarios, two midnight/resume scenarios, and nine unit tests on each of DA 1.10.7 / AssemblyLine 4.9.0 and DA 1.10.18 / AssemblyLine 4.10.0. Targeted adoption and actual shared-theme layout/keyboard checks also passed on both. Raw evidence stays in ignored `env/`; the older runtime's dependency warnings remain separate from this completed layout fix.

## 1. Obtain and record counsel's decisions

**Waiting on: Minnesota counsel, with the client confirming supported scope.** Follow up on the existing requests and review the actual interview and forms together; a new round of review scripts is not required. No substantive approval is recorded for the decisions below.

- [ ] **Original redemption period and tradeoff — main call follow-up:** Decide which documents and facts establish the original period, whether the sale notice is sufficient, and how to handle missing, conflicting, shortened, or exceptional periods. Approve how the interview explains the five- or eleven-month postponement, the five-week redemption consequence, and what redemption requires. The interview currently explains the relationship without establishing the category; counsel's follow-up answer remains pending.
- [ ] **Deadline and delivery:** Approve counting rules, weekends/holidays, the distinction between a planning date and a legal cutoff, and what completes recording, sheriff filing, and attorney delivery. Resolve the existing categorical no-extension wording and treatment of changed sale dates. Approve how the postponed sale date is determined and confirmed. Personal review examples and questions remain in ignored `env/`.
- [ ] **Eligibility, signers, and execution:** Approve the distinction between an owner, a mortgage signer, and a representative; the publication and prior-postponement gates; the facts required for each signer; and the signature, oath/affirmation, certificate, venue, and separate-appearance arrangements. Personal eligibility/redemption and signatures/notarization review requests remain in ignored `env/`.
- [ ] **Full affidavit and packet:** Approve the complete affidavit wording, combined 2026 amendments and proceeding-date applicability, required notice/legal-description attachments, and supported execution arrangements. Review an actual generated packet. The template is an adaptation, not a claim that Commerce issued a new numbered form.
- [ ] **Supported scope and useful help:** Confirm which users, property/proceeding types, languages, and exceptional situations the finished product supports. Record approved handling of older proceedings, estates/heirs/representatives, and uncertain answers. An approved scope limit with useful referrals can close this decision; expansion is not automatically required.
- [ ] Record each answer, reviewing attorney/date, authority, approved wording, and example outcome. Record an explicit no-change decision where appropriate. Unanswered questions remain open; do not treat the December 1 call as blanket approval.

## 2. Apply the decisions and align the interview with the forms

**Next owner: Development, after counsel's answers.** The comparison and editorial alignment are complete. Fix confirmed technical/usability defects found in client review now; implement unresolved legal rules only after the decisions in step 1 are recorded.

- [x] Compare the decision screens with the actual affidavit and printable instructions and apply clear editorial corrections. The December 2 changes, merged in PR #11, align the filing steps, original-period explanation, signer help, and date-entry guidance. See [FORM_SOURCES.md](FORM_SOURCES.md) for the comparison and unresolved legal questions. Final approval of the legal wording below remains pending.

| Decision or fact | Compare side by side | What completion must establish |
| --- | --- | --- |
| Which notice and dates apply? | Proceeding-date, current-sale-date, and deadline screens; affidavit paragraph 1; attachment directions and dated instructions | Distinguish the recording date, publication date, scheduled sale date, and completion cutoff. Identify the correct current notice and explain a later postponement notice consistently. |
| Which postponement applies? | Redemption screen; affidavit paragraphs 1 and 3 | Use counsel's approved method to establish the original period. Explain why it determines the postponement length; users should not have to guess or believe five versus eleven months is a free choice. |
| What is the user agreeing to? | Introduction and redemption election; affidavit paragraph 3; shorter-redemption instructions | Explain redemption and the five-week tradeoff consistently, with a clear choice and useful help for uncertainty. |
| Which sworn facts and signers are required? | Property/owner questions and additional-owner list; affidavit paragraphs 1 and 2 and signature lines | Ask the approved facts for the relevant signers. Explain ownership/mortgage status, homestead, occupancy, and dwelling limits without allowing assumptions to substitute for required facts. |
| How is the document executed? | Signing explanations; affidavit oath/notarial certificate; review-and-sign instructions | Identify the approved signers and execution arrangements, including separate appearances when supported. Leave actual execution attestations for signing/notarization. |
| What happens after download? | Download screen; printable recording, filing, and delivery instructions; attached notice | Give the same approved sequence, recipients, deadlines, attachment requirements, recorded-copy requirements, receipts, and sale-date confirmation. Make clear that downloading does not complete those acts. |

- [x] Draft short examples/help for the existing affidavit's redemption alternatives, unknown/conflicting periods, notice date versus recording stamp, correcting the sale-date answer, listed signers, and property versus signing county. Keep the complete redemption explanation together in the printable instructions. No eligibility, date-counting, or sworn-affidavit rule was changed.
- [ ] Obtain counsel approval of the draft legal explanations and any substantive example outcomes, and complete the original-period verification and uncertainty route once counsel decides them. Do not require users to invent facts or change a true date to continue.
- [ ] Apply approved screening, uncertainty/help routes, form wording, and instruction changes together. Give users a useful next action when information is missing or the route is unsupported.
- [ ] Verify the revised decisions and their outputs with targeted examples, including corrections, relevant date boundaries, unknown information, and multiple signers. Confirm regenerated documents reflect the answers and retain existing edit/resume behavior.

Implementation references: [interview screens and download instructions](docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml), [affidavit](docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement.docx), [printable instructions](docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement_next_steps.docx). Outstanding source questions are retained in [FORM_SOURCES.md](FORM_SOURCES.md).

## 3. Accept one complete, representative case and hand off

**Next owners: Client and counsel, supported by development and the relevant offices.** Client review can start now. Final acceptance waits for the recorded legal decisions and resolution of blocking findings; acceptance does not depend on producing extra standalone review scripts.

### Client review — ready now

- [ ] Complete the developer's DA playground walkthrough using latest main with the shared-theme update. Check the terms checkbox and property Yes/No controls, completion, answer edits, saved-session resume, and fresh downloads. Record actual review results; automated passes do not check off this walkthrough.
- [ ] Walk through one representative case with the client within the currently proposed scope, using authorized redacted proceeding documents where available. Record missing evidence and questions for counsel. Inspect the rendered affidavit, required attachments, and instructions together; revisit any affected parts after counsel's decisions are implemented.
- [ ] Confirm that the user can understand the postponement/redemption choice, answer the required facts truthfully, identify who signs and how, correct mistakes or seek help, and explain the steps after downloading. Check usability/accessibility for the agreed users, including relevant mobile, keyboard, screen-reader, and PDF reading-order needs; fix findings that prevent completion.

### Before final acceptance — decisions and confirmations still needed

- [ ] Confirm practical acceptance and procedures with the relevant recording office and sheriff: appropriate recorder/registrar routing, multicounty handling where supported, packet layout, fees, recorded-copy turnaround, delivery methods/recipients, receipts, and confirmation of the postponed sale date. Record office practice separately from counsel's legal decisions.
- [ ] Correct blocking findings and verify the affected screens, rendered documents, and approved example outcomes. Record the final form version, supported scope, and any limitations.
- [ ] Confirm the agreed hosting/delivery environment works. Local DA 1.10.18 testing reports no broken dependency requirements; if the older tested stack remains supported, record a disposition for its four existing certifi/Pillow dependency-metadata conflicts or correct a blocking compatibility failure. Passing application tests alone does not resolve those conflicts; preserve the certificate-security requirement.
- [ ] Obtain written client acceptance of the final interview, affidavit, attachments, and instructions for the agreed use and handoff. Obtain publication authorization before changing testing/unlisted status.

**Completion rule:** Close each step only when its decisions, implemented wording (or approved no-change disposition), and acceptance evidence are recorded. Required legal answers, office confirmation, usable access, and corrections needed to complete the workflow stay in these completion steps.

## Follow-up backlog

These items are separate from the interview/form completion milestone. Bring any demonstrated defect that prevents the agreed use back into step 3.

- [ ] **Docker testing convenience:** Automate Linux-volume report storage and interrupted-export recovery; improve Windows live-bind report reliability. Existing test results and raw evidence remain available; this does not reopen completed edit/resume or session-isolation work.
- [ ] **Extra review materials:** Create reusable office questionnaires, facilitation scripts, expanded review packets, and broader usability/accessibility review scripts if useful for later rounds. The actual decisions and practical acceptance required above remain part of completion; producing more scripts is follow-up work.

Personal counsel drafts, call checklists, call PDFs, previews, and raw audit/testing evidence belong in ignored `env/`. Keep this checklist focused on the three completion steps; retain project verification history and sanitized evidence in TEST_RESULTS.md and `validation/`.
