---
name: order-cross-check
description: Compare a buyer's order with the supplier orders, job cards, goods received, carton labels, packing list and invoice, and list every mismatch. Use when a buyer order, supplier order, packing list, label proof, inspection request or invoice arrives or changes, and before any inspection or dispatch is booked.
---

# Order cross-check

This skill is PUBLIC. Do not write real names, prices or order numbers into this file. Write them only in your report to the partner.

Run the company-rules skill first. Also read the company-systems skill.

## What to collect

For one buyer order, read each paper at the source you are allowed to open. If you cannot open buyer mail, mark those checks `cannot check`. Do not guess the missing mail. Do not use a summary.

1. Buyer order and every attachment: lines, style codes, colours, sizes, quantity, ship date, label template, packaging and importer rules, hangtag, tests.
2. ERPNext Sales Order.
3. Every supplier order and in-house job card for this order.
4. Goods received (receipts, challans) and supplier bills.
5. Carton label proof or carton photos.
6. Packing list and invoice.
7. Inspection request and report, if any.

## Checks

| # | Check | Pass when |
|---|---|---|
| 1 | Quantity cover | Supplier orders + job cards = buyer quantity, per style and colour |
| 2 | Flow | ordered >= received >= checked >= packed, and packed = buyer quantity at dispatch |
| 3 | Codes | Company style code and colour are the same on every paper and on the cartons |
| 4 | Colour and size | Each paper agrees with the buyer's order, or a written buyer confirmation exists |
| 5 | Label | Every field of the buyer's template is on the label, with the correct value |
| 6 | Carton count | Carton x of total on the labels = packing list total; pieces per carton add up to the quantity |
| 7 | Weights and sizes | Packing list values agree with the buyer's limits and with the measured cartons |
| 8 | Buyer hidden | No buyer name, buyer order number or importer address on a supplier paper |
| 9 | Open buyer asks | Every question or instruction in the buyer's mails has an answer or an owner |
| 10 | Dates | Supplier delivery dates leave time for pre-QA before the ship date |

## Report

Give one table: check, result (pass, fail, cannot check), the two sources that disagree, and the level.

- **Stop-ship:** the shipment can fail inspection or customs (quantity, codes, labels, invoice against cartons).
- **This week:** it needs a fix before dispatch.
- **Tidy-up:** a record is incomplete.

Tell a partner the same day about every stop-ship item. Do not change a record to make a check pass. Do not contact a buyer or supplier yourself.
