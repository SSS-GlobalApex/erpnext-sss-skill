# erpnext-sss-skill

One plugin with the company's working rules, the map of all company tools, and the order checks. Every Claude that works for the company loads it: partners, staff, and later other agents.

**This repository is public.** It holds rules only. Never commit buyer or supplier names, prices, order numbers, bank details, mail addresses, links with tokens, or logins. `scripts/check_public_safe.sh` runs on every push and fails when it finds such data.

The detailed, private rules are in the company TaskPilot page "Company rules for every Claude (live)". The skill reads that page at the start of the work.

## What is inside

| Skill | Use |
|---|---|
| `company-rules` | The fixed rules. Read before any order, label, packing list, payment entry or outside message. |
| `company-systems` | The map of all company tools: what each one is for, which one holds the truth, who works in it. Read at the start of the work. |
| `order-cross-check` | Compare the buyer's order with supplier orders, receipts, labels, packing list and invoice. |

## Install

### Claude desktop app (no terminal)

1. Open **Customize** in the sidebar, then **Plugins**.
2. Select **Add marketplace** and enter `SSS-GlobalApex/erpnext-sss-skill`.
3. Install the plugin **erpnext-sss** from that marketplace.

The plugin is saved to your account, so its skills also work in chat and in Claude Code.

### Claude Code (terminal)

```
claude plugin marketplace add SSS-GlobalApex/erpnext-sss-skill
claude plugin install erpnext-sss@sss-globalapex
```

Inside a Claude Code session, the same with slash commands:

```
/plugin marketplace add SSS-GlobalApex/erpnext-sss-skill
/plugin install erpnext-sss@sss-globalapex
```

Check: `claude plugin list` shows `erpnext-sss@sss-globalapex` as enabled.

### Get updates

```
claude plugin marketplace update sss-globalapex
```

### Other agents

Each skill is a plain `SKILL.md` folder under `plugins/erpnext-sss/skills/` and can be copied as it is.

## Update

The Paperclip project "Company Skill" keeps this repository up to date. After a merge to `main`, the Paperclip copies follow by themselves.

- Day-to-day rules: change the TaskPilot page. No re-install is needed.
- Fixed rules or a new skill: change the files, raise `version` in `plugins/erpnext-sss/.claude-plugin/plugin.json`, add a line to `CHANGELOG.md`, push.
