# Foreclosure form source and revision history

## Replacement decision — 2026-10-04

Quinten explicitly requested the new form. The original package used Form 60.8.1 (2011) and embedded obsolete, contradictory instruction pages in the same PDF. LawHelpMN’s September 2026 fact sheet still links a blank PDF whose printed revision is **2011**; a new upload date is not a new legal form version.

The replacement `foreclosure_sale_postponement.docx` is a **Lemma adaptation of the 2026 statutory affidavit**, not a claim that Commerce has issued a new numbered UCB form. It follows 2026 chapter 51, section 2: Notice of Sale or Postponement Notice, an explicit scheduled-sale date, the three sworn statements, owner signatures, and notary acknowledgment. It uses “They are” from the form’s pronoun alternatives for one or more owners. The first page reserves three inches for recording data. Drafter information is retained from the prior recording form. Witnessing/notarization fields remain blank for actual execution.

## Primary sources

- [2026 chapter 51, sections 1–2](https://www.revisor.mn.gov/laws/2026/0/51/laws.0.1.0), signed April 21, 2026. A source copy is in `data/sources/2026-chapter-51.html`.
- [2026 chapter 88, article 1, sections 219 and 225](https://www.revisor.mn.gov/laws/2026/0/88/laws.1.219.0). Section 225 expressly gives other overlapping 2026 amendments priority regardless of enactment order. Do not read section 219 alone as restoring the older language.
- [Current consolidated section 580.07](https://www.revisor.mn.gov/statutes/cite/580.07), which incorporates the 2026 amendments. This supports the statutory-form approach; it does not establish client approval of this adaptation or every supported workflow.
- [Section 645.15](https://www.revisor.mn.gov/statutes/cite/645.15) and [section 645.151](https://www.revisor.mn.gov/statutes/cite/645.151), general time-computation and government-filing provisions requiring review alongside the postponement deadline.
- [LawHelpMN Your Rights in Foreclosure, updated September 2026](https://www.lawhelpmn.org/self-help-library/fact-sheet/your-rights-foreclosure).
- [Blank linked from that fact sheet](https://www.lawhelpmn.org/sites/default/files/2026-09/60.8.1AffidavitofPostponement_0.pdf), saved as `data/sources/lawhelpmn-september-2026-affidavit.pdf`. Its printed date is 2011.

The old automated PDF remains under `reference/legacy/` for comparison and is no longer an output template.

## Local wording alignment — December 2, 2026

Compared the interview with both actual DOCX templates and checked the official [section 580.07](https://www.revisor.mn.gov/statutes/cite/580.07) and [section 580.23](https://www.revisor.mn.gov/statutes/cite/580.23). This is an editorial alignment pass, not counsel approval. The statutory affidavit and its shared certificate remain unchanged.

| Finding | Local correction | Decision still open |
| --- | --- | --- |
| Intro/download summaries omitted sheriff filing or described attorney delivery vaguely | Show recording, sheriff filing, and attorney delivery of recorded copies in the same sequence as the instructions; include notice attachment, receipt, and sale-date confirmation | Counsel's counting/completion rules and office-specific methods |
| Help narrowed a No ownership/mortgage answer to not being an owner; name-entry text implied a status the form has not separately verified | Describe the actual answer, explain the form's collective Owner label, signature lines, and printed notarial names, and ask users to seek help about proposed signers | Legal eligibility, required signers, individual sworn facts, and separate appearances |
| Redemption text could suggest the notice always establishes the period or that users select the postponement length | Explain original versus shortened redemption periods, retain the form's two examples, and ask users to get help with unknown/conflicting information; include the same explanation in printable instructions | Evidence needed to establish the original category, exceptional periods, and an approved unsure route; no new category field or validation is implemented |
| The introduction's full-amount-owed phrase could be mistaken for a payment calculation | Use a limited-period explanation referring to the amount required to redeem, with counseling/legal help | Counsel approval of the definition and required payment explanation; no redemption-amount calculation is provided |
| Notice recording, current sale, desired postponement, and signing/property county could be confused | Add a labeled recording-stamp example, date-entry help, an explanation that editing an answer does not reschedule the sale, and property-county help | Proceeding-date applicability and confirmation of the actual postponed sale date |

Cutoff arithmetic, calendar rules, eligibility gates, required answer types, and the five-week election are retained. The no-extension and last-day-was assertions below remain unresolved; matching wording across documents does not validate those legal conclusions. Remaining decisions are recorded below and in [IMPROVEMENTS.md](IMPROVEMENTS.md). Personal counsel review requests and call materials are kept locally under ignored `env/`.

## Decisions still requiring substantive review

**Status update — December 11, 2026:** The developer relayed client direction to use the relevant notice for dates and treat existing wording as approved unless otherwise specified. Existing wording is therefore client-approved for the team review candidate; another blanket wording approval is not a prerequisite to that handoff. The specific method for establishing the original six-/twelve-month category remains for client-team/SME disposition. The questions below preserve the earlier source-review history; client wording approval is not a record that every legal interpretation has been independently resolved. See [IMPROVEMENTS.md](IMPROVEMENTS.md) for current completion status. Detailed personal communications remain in ignored `env/`.

Chapter 51 applies according to the recording date of the notice of pendency or lis pendens (effective the day after enactment), not merely the sale date. Counsel must approve older-proceeding treatment and the application of the combined amendments to exceptional cases.

The technical repairs on November 13, 2026 do not resolve these release questions:

- **Deadline counting:** reconcile sections 645.15 and 645.151 with the backward-counted postponement period. Determine whether recording, sheriff filing, and delivery to a private attorney receive different treatment. The existing calendar subtraction and categorical no-extension wording remain unchanged pending counsel review; passing arithmetic tests does not validate that legal assertion.
- **Eligibility and redemption:** approve how to establish the statutory redemption category, handle unknown or exceptional periods, and explain the redemption amount and five-week tradeoff.
- **Signers and notarization:** approve who should sign, the facts each added signer must attest to, and execution before different notaries or on different dates. Representative and deceased-owner routes remain unsupported.
- **Complete filing packet:** confirm notice attachments and legal descriptions, rescheduled sales, Abstract/Torrens or multicounty recording, local fees and delivery methods, and evidence that the sale was actually postponed.

Keep testing/unlisted metadata until substantive and operational acceptance. A successful render or technical check is not approval to publish.
