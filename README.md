# erpnext-sss-skill

One plugin with the company's working rules for ERPNext work. Every Claude that works for the company loads it: partners, staff, and later other agents.

**This repository is public.** It holds rules only. Never commit buyer or supplier names, prices, order numbers, bank details, mail addresses, links with tokens, or logins. `scripts/check_public_safe.sh` runs on every push and fails when it finds such data.

The detailed, private rules are in the company TaskPilot page "Company rules for every Claude (live)". The skill reads that page at the start of the work.

## What is inside

| Skill | Use |
|---|---|
| `company-rules` | The fixed rules. Read before any order, label, packing list, payment entry or outside message. |
| `order-cross-check` | Compare the buyer's order with supplier orders, receipts, labels, packing list and invoice. |

## Install

Claude Code:

```
claude plugin marketplace add SSS-GlobalApex/erpnext-sss-skill
claude plugin install erpnext-sss@sss-globalapex
```

Claude app: zip the folder `plugins/erpnext-sss/skills/company-rules` (and `order-cross-check`) and upload each under Skills.

Other agents: each skill is a plain `SKILL.md` folder and can be copied as it is.

## Update

- Day-to-day rules: change the TaskPilot page. No re-install is needed.
- Fixed rules or a new skill: change the files, raise `version` in `plugins/erpnext-sss/.claude-plugin/plugin.json`, add a line to `CHANGELOG.md`, push.
