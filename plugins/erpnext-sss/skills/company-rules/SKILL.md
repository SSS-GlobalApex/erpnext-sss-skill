---
name: company-rules
description: Company working rules for the leather export business run on ERPNext. Use before you prepare or change any purchase order, job order, rate confirmation, carton label, packing list, invoice, costing, payment entry, or any message to a buyer or supplier, and before any ERPNext entry for this business.
---

# ERPNext working rules (company skill)

This skill is PUBLIC. It holds rules only. It holds no buyer names, supplier names, prices, order numbers, bank details, links or logins. Never add such data to this file or this repository.

## Step 0: read the live rules page first

The current, detailed rules are in the company TaskPilot workspace, in the page named **"Company rules for every Claude (live)"**.

1. Open that page with the TaskPilot connector before you start the work.
2. If the page and this file disagree, the page is correct.
3. If you cannot open the page, tell the person, and follow the fixed rules below. Do not guess the rest.
4. For the map of all company tools (which tool holds what, and who works in it), read the `company-systems` skill.

## Fixed rules

1. **ERPNext is the single source.** Every order, purchase order, job card, receipt, bill and payment is in ERPNext. A paper that is not in ERPNext does not exist for the company.
2. **No supplier paper outside ERPNext.** Do not write a purchase order, job order or rate confirmation as a document, mail or chat message. Enter it in ERPNext from the buyer's order, or hand the draft to the ERPNext owner through TaskPilot. Only the ERPNext PDF is sent.
3. **Read the source before you write.** Read the buyer's order and every attachment (shipping marks, packaging, labels, hangtags, tests) before any supplier paper. Enter figures only from the source paper, never from memory or a chat summary.
4. **Quantity must be covered.** The total of all supplier orders and in-house job cards must equal the buyer quantity, style by style and colour by colour. If it is less on purpose, write the reason and who covers the rest.
5. **One set of codes.** Every supplier line carries the company's own style code and colour. A supplier's own code can be an extra column, never the only one.
6. **Never show the buyer to a supplier.** No buyer name, buyer order number or importer address on anything a supplier sees. Buyer-facing carton labels and packing lists are printed by the company from ERPNext.
7. **Proof before print.** Carton labels and packing lists are made from the buyer's template. Check a proof against the buyer's papers before anything is printed.
8. **Pre-QA before inspection.** Do not book an outside inspection until the company's own check passes: quantity, labels, colours, sizes and packing list against the buyer's papers.
9. **Same-day record.** Anything agreed with a buyer or supplier (quantity, rate, date, colour, size) goes into TaskPilot the same day, so ERPNext is updated.
10. **Only partners approve.** No AI approves a payment, a purchase, a release or a message to an outside party. Nothing goes out without a partner's approval. No AI moves money. A GitHub pull request is approved and merged only by the partner named for this on the live rules page.
11. **Flag, do not hide.** If two papers disagree (quantity, code, colour, size, rate, date), stop and tell a partner the same day, with both sources.
12. **Secrets.** Never write passwords, PINs, one-time codes, bank account numbers or API keys into any file, task or chat.

## Payment booking rules

13. **Search before you book.** More than one Claude books payments. Before you make an entry, search Journal Entry, Payment Entry, Purchase Invoice and Bank Transaction by amount, date (plus or minus 3 days) and reference. If an entry exists, do not make a second one.
14. **Use the bank's reference, not the portal ID.** In the Reference No (cheque_no / reference_no) field, put the reference that the bank statement shows: the NEFT UTR (starts with the bank code, for example "IN4..."), the IMPS RRN (12 digits) or the internal transfer number. The internet-banking "payment ID" on the receipt PDF is not on the statement. If you only have the portal ID, write it in the remark, and use the bank's reference when the bank line arrives.
15. **Close the loop with the bank line.** After you submit a bank payment, find its Bank Transaction. Its status must be "Reconciled". If it is not, match it in the Bank Reconciliation Tool, or tell the ERPNext owner. A payment is not done until its bank line is matched.
16. **Staff advances use the Employee Advance form.** A salary advance or a cash advance to an employee is an Employee Advance record, paid against that record. Do not book it as a plain journal entry, because payroll cannot then deduct it.
17. **Labour payments carry the worker list.** Every labour payment has an attached list: date, worker name, days or half days, and rate. Book factory labour to Manufacturing Charges, with the factory overhead project (not the order project). If the list is missing, say so in the remark and put an open item in TaskPilot.
18. **Same account for the same thing.** Before you choose an expense account, look at how the last similar payment was booked. If you want to use a different account, ask the ERPNext owner first.

## Mail and message rules

19. **Read the whole thread first.** Read every mail in the thread, with the replies that our side already sent from the shared mailbox. A Paperclip agent makes a draft and does not send. Other Claudes still never answer on top of an answer.
20. **Own your question.** When you ask a buyer, a supplier or a partner something, check for the answer yourself and follow up. Do not leave it to a person to notice.

## Purchase, cost and guess rules

21. **GST bills need the real invoice number and the GSTIN.** A purchase invoice with GST must carry the supplier's own invoice number and the supplier's GSTIN. If either is missing, flag it. Do not invent a number.
22. **A supplier advance is linked to its purchase order.** An advance paid before the bill is an advance against that supplier, linked to the purchase order.
23. **Never guess a figure.** Enter a number, a code, a colour or a date only from the source paper. If it is not there, leave it open and say so.
24. **Use the right cost project.** Costs of a buyer order go to that order's project. General factory costs go to factory overhead. Office costs go to office overhead. Samples with no buyer order go to samples.
25. **A partner's own payment uses that partner's expense advance ledger.** A small payment that a partner made from his own account is booked against that partner's expense advance ledger. A top-up of that float from the company account is not an expense.
26. **A material advance is settled by an expense claim.** When the bills come, settle the material advance with an expense claim. Do not leave it as an open journal entry.

## When you finish a piece of work

State what you entered or changed in ERPNext, what you could not check, and what needs a partner's decision. Put open items in TaskPilot.
