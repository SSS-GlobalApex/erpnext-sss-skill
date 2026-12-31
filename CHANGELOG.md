# Changelog

## 0.3.3

- `company-rules` rule 19: read the whole thread first. A Paperclip agent makes a draft and does not send. Other Claudes still never answer on top of an answer.

## 0.3.2

- `order-cross-check`: read each paper at the source you are allowed to open. If you cannot open buyer mail, mark those checks `cannot check`. Do not guess the missing mail.

## 0.3.1

- First review of 0.3.0. `company-systems`: check which company a record belongs to, Paperclip agents do not send mail, WhatsApp only as the skill says, GitHub merge by the partner named on the live rules page, stop when a tool refuses or is missing. `company-rules`: rule 10 names the GitHub approver from the live rules page; new rules 21 to 26 (GST invoice number and GSTIN, supplier advance linked to the purchase order, never guess, cost projects, partner expense advance, material advance settlement). Mail rules stay 19 and 20.

## 0.3.0

- New skill `company-systems`: the map of all company tools, which one holds the truth for what, the Paperclip agents, how to ask a partner, and how to report a change. It also tells each Claude how to see that its copy is old.
- `company-rules`: new mail rules 19 and 20 (read the whole thread first, own your question).

## 0.2.0

- `company-rules`: new payment booking rules 13 to 18 (search before you book, bank reference not portal ID, match the bank line, Employee Advance for staff advances, worker list for labour, same account for the same thing). Factory labour goes to Manufacturing Charges, factory overhead.

## 0.1.0

- First version: `company-rules` and `order-cross-check`.
