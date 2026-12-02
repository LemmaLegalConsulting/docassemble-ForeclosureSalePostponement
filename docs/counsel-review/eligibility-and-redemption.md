# Minnesota foreclosure sale postponement eligibility and redemption review

For Minnesota counsel and client review | Updated December 2, 2026

[All review requests](README.md)

Please review eligibility and redemption in our Minnesota foreclosure-sale postponement interview. We need supported rules, approved wording, and answers to the examples below.

## Current behavior and wording

The property screen asks:

> Is the property your homestead for property taxes?
>
> Do you live in the property?
>
> Does the property have 4 or fewer homes or apartments?
>
> Do you own the property or did you sign the mortgage?

The last question includes: "If you are acting for an owner who died or for an estate, choose No."

These fields require yes/no answers; any No leads to help. Added owners provide names without separate eligibility facts. The interview does not collect or verify the statutory redemption category.

The introduction states:

> After the foreclosure sale, there is a limited time when you can keep your home by paying the amount required to redeem it. Ask a foreclosure counselor or lawyer to explain that amount and your options.

The election screen states:

> If your original redemption period is 6 months, the sale is postponed 5 months.
>
> If your original redemption period is 12 months, the sale is postponed 11 months.
>
> In exchange, you will have only 5 weeks after the sale to redeem your home.

Its yes/no field reads: "Postpone the sale and shorten my redemption period to 5 weeks". There is no unsure choice; declining leads to help.

**December 2 local wording update:** The screen and printable instructions explain that the original period determines the postponement length, with the two examples above. The earlier categorical statement that the sale notice supplies the period has been removed. Users are told to seek help before deciding if the period is missing or their papers disagree. No redemption-category collection or verification rule has been added. The amount explanation is a plain-language draft, not an approved payment formula.

The affidavit collectively declares:

> The Property is classified as homestead under Minnesota Statutes, section 273.124, is occupied by Owner as a homestead, and is improved with not more than four dwelling units.

## Decisions requested

**December 1 call follow-up:** Determining the original statutory redemption period was raised on the call. Counsel will follow up; the answer and approved interview requirements remain pending.

**Clarification for review:** For the statutory postponement route in [section 580.07, subdivision 2(a)](https://www.revisor.mn.gov/statutes/cite/580.07#stat.580.07.2), a six-month original statutory redemption period corresponds to a five-month postponement; a twelve-month period corresponds to an eleven-month postponement. The homeowner does not freely choose between five and eleven months. We first need to establish the applicable original redemption period under [section 580.23](https://www.revisor.mn.gov/statutes/cite/580.23), including relevant exceptions. The interview currently explains the relationship but does not establish the category.

1. Property and signers: Approve the screening questions, including partly homestead property, mortgage signers without title, uncertainty, and mixed occupancy. Who may or must sign, and which facts must be established for each signer?

2. Representatives: Which deceased-owner representatives, heirs, or successors may qualify? Specify authority documents, necessary form changes, and approved referral language for routes the product excludes.

3. Redemption category and supporting evidence: Which documents and facts establish the applicable original statutory redemption period? May the interview rely on the period stated in the Notice of Mortgage Foreclosure Sale, or must it verify additional mortgage, debt, or property facts? Specify the exact screening questions, required documents, and who should confirm the period if evidence is incomplete or inconsistent. Address other, shortened, unknown, or disputed periods and relevant reverse-mortgage, agricultural, or waiver facts. Approve an "I do not know - get help" route, exact referral/source-finding wording, and proceed/help outcomes rather than requiring users to guess a five- or eleven-month postponement.

4. Election: Approve or replace the current explanation of paying the amount required to redeem (which replaces the earlier "full amount owed") and the five-week explanation. Specify required understanding, uncertainty/correction routes, and referrals. Approve the controlling sale date and weekend/holiday treatment; should we continue requiring confirmation rather than calculating the postponed date?

## Examples requiring answers

- Notice states six months, twelve months, another period, or no clear period; documents disagree.
- User believes they can choose either five or eleven months of postponement. Approve the explanation that the applicable original redemption period determines the length.
- Notice states six months, but other facts/documents suggest a twelve-month category. Identify the controlling evidence and confirmation needed.
- User knows the sale date but cannot identify the original redemption period or supply the necessary supporting documents. Specify the help and recovery route.
- Property is partly homestead, or an additional signing owner does not occupy it.
- User signed the mortgage but is not a titled owner; or acts for an estate or as an heir.
- User is unsure about the election or believes redemption means paying the remaining mortgage balance.
- A later postponement notice changes the scheduled sale date.

## Sources for review

- [Minn. Stat. section 580.07, especially subdivisions 2 and 3](https://www.revisor.mn.gov/statutes/cite/580.07)

- [Minn. Stat. section 580.23, redemption payment, periods, and waiver provisions](https://www.revisor.mn.gov/statutes/cite/580.23)

- [Minn. Stat. section 273.124, homestead classification](https://www.revisor.mn.gov/statutes/cite/273.124)

- [Minn. Stat. section 582.032, shortened redemption for certain abandoned properties](https://www.revisor.mn.gov/statutes/cite/582.032)

Please return a decision table with required facts/documents, proceed/help outcomes, authority, and approved wording. Answer the examples, identify remaining uncertainty and scope/comprehension decisions, and include the reviewing attorney's name and date.

## Current implementation references

[Introduction and eligibility screens](../../docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml#L211), [Redemption election and help screens](../../docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml#L415), [Owner-name screen](../../docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml#L81), [Affidavit template](../../docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement.docx).
