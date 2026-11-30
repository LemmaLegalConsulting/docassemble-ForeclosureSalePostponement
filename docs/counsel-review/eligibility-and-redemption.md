# Minnesota foreclosure sale postponement eligibility and redemption review

For Minnesota counsel and client review | November 30, 2026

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

> To redeem means to pay the full amount owed after the sale so you can keep your home.

The election screen states:

> If your redemption period is 6 months, the sale is postponed 5 months.
>
> If your redemption period is 12 months, the sale is postponed 11 months.
>
> In exchange, you will have only 5 weeks after the sale to redeem your home.

Its yes/no field reads: "Postpone the sale and shorten my redemption period to 5 weeks". There is no unsure choice; declining leads to help.

The affidavit collectively declares:

> The Property is classified as homestead under Minnesota Statutes, section 273.124, is occupied by Owner as a homestead, and is improved with not more than four dwelling units.

## Decisions requested

1. Property and signers: Approve the screening questions, including partly homestead property, mortgage signers without title, uncertainty, and mixed occupancy. Who may or must sign, and which facts must be established for each signer?

2. Representatives: Which deceased-owner representatives, heirs, or successors may qualify? Specify authority documents, necessary form changes, and approved referral language for routes the product excludes.

3. Redemption category: How should we establish six versus twelve months? Is the notice sufficient? Address other, shortened, unknown, or disputed periods and relevant reverse-mortgage, agricultural, or waiver facts. Specify evidence and proceed/help outcomes.

4. Election: Approve or replace "full amount owed" and the five-week explanation. Specify required understanding, uncertainty/correction routes, and referrals. Approve the controlling sale date and weekend/holiday treatment; should we continue requiring confirmation rather than calculating the postponed date?

## Examples requiring answers

- Notice states six months, twelve months, another period, or no clear period; documents disagree.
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

[Introduction and eligibility screens](../../docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml#L200), [Redemption election and help screens](../../docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml#L387), [Owner-name screen](../../docassemble/ForeclosureSalePostponement/data/questions/foreclosure_sale_postponement.yml#L76), [Affidavit template](../../docassemble/ForeclosureSalePostponement/data/templates/foreclosure_sale_postponement.docx).
