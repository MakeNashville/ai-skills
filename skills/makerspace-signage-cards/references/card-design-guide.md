# MakeNashville Signage Card System — Design Reference

## Card Types and Colors (Print-Optimized CMYK-Safe)

| Card Type | Hex | RGB | Use |
|---|---|---|---|
| Orientation | `#0099CC` | (0, 153, 204) | First-time machine use instructions |
| Captain & Guild | `#0099CC` | (0, 153, 204) | Who runs the area: photo, name, Slack name, and title per person |
| Before / After Every Use | `#0099CC` | (0, 153, 204) | Pre-use checks, cleanup, or both on one card |
| Maintenance | `#E8891E` | (232, 137, 30) | Weekly, monthly, quarterly upkeep |
| Safety | `#CC2222` | (204, 34, 34) | Non-negotiable rules, solid background |
| Store | `#2D9B3A` | (45, 155, 58) | Purchasing consumables |
| Feedback | `#9B40B0` | (155, 64, 176) | Member input on acquisitions |
| Skill Up | `#2B6CC4` | (43, 108, 196) | Advanced techniques and tips |

### Supporting Neutrals

- Header bar fill: `#FFF8E1`
- Table borders: `#D1D5DB`
- Body text: `#1F2937`
- Background: `#FFFFFF`

---

## Layout Anatomy

Every card follows this structure:

1. **Header bar** — light cream rectangle spanning full width. Bold caps title on the left, MN logo on the right.
2. **Content area** — tables for maintenance cards, emoji-prefixed bullet points for all others.
3. **QR code block** — lower-right, framed in category color. URL text below, "SCAN FOR DETAILS" call-to-action beneath.
4. **Footer note** — italicized, lower-left. Friendly reminder or Slack channel reference.
5. **Border** — rounded rectangle stroke in the category color.

---

## Card Sizes

- **Full card:** 8.5 × 11 in (US Letter)
- **Half card:** 8.5 × 5.5 in (two per page)

---

## Writing Style

- 3–6 points per section maximum
- Declarative, imperative sentences: "Clean the bed" not "You should clean the bed"
- Emoji prefix on each task line for quick visual scanning. The emoji is the bullet; do not prepend a hyphen, asterisk, or other list marker
- Keep each point to one sentence when possible
- Italic footer for soft reminders or Slack channel callouts
- Bracket placeholders for machine-specific content: `[MACHINE NAME]`, `[slack-channel]`

---

## Placeholder Templates

### Orientation
```
ORIENTATION: [MACHINE NAME]
🔴 Do not use until you have completed an orientation.
💧 [Key setup step]
🎯 [Safety practice]
🧯 [Emergency info]
📄 [Reference to documentation]
🗑️ [Cleanup expectation]
```

### Before Every Use
```
BEFORE EVERY USE: [MACHINE NAME]
👀 [Inspection check]
🦺 [PPE to put on]
⚙️ [Setup step]
🌬️ [Dust collection or ventilation on]
*[Friendly reminder]*
```

### After Every Use
```
AFTER EVERY USE: [MACHINE NAME]
🧹 [Cleanup task]
🗑️ [Waste removal]
🔌 [Shutdown step]
📝 [Logging instruction]
*[Friendly reminder]*
```

### Before & After Every Use
```
BEFORE & AFTER EVERY USE: [MACHINE NAME]
BEFORE
👀 [Inspection check]
🦺 [PPE or setup step]
AFTER
🧹 [Cleanup task]
🔌 [Shutdown step]
*[Friendly reminder]*
```

### Weekly Maintenance
```
WEEKLY MAINTENANCE: [MACHINE NAME]
[Table: Week | Completed By (slack handle) | Notes]
🧽 [Task 1]
🛢️ [Task 2]
⚙️ [Task 3]
📝 Record your maintenance above.
*[Friendly note]*
```

### Monthly Maintenance
```
MONTHLY MAINTENANCE: [MACHINE NAME]
[Table: Month | Completed By (slack handle) | Issues]
🔍 [Task 1]
🎯 [Task 2]
💧 [Task 3]
💨 [Task 4]
📝 Record your maintenance below.
*Report supply needs in #[slack-channel]*
```

### Quarterly Maintenance
```
QUARTERLY MAINTENANCE: [MACHINE NAME]
[Table: Quarter | Completed By (slack handle) | Issues]
💧 [Task 1]
⚡ [Task 2]
🔧 [Task 3]
🏷️ [Task 4]
📝 Record your maintenance below.
*When in doubt, ask in #[slack-channel]*
```

### Safety
```
REQUIRED SAFETY: [AREA OR MACHINE NAME]
⚠️ [Rule 1]
⚠️ [Rule 2]
⚠️ [Rule 3]
QR → REPORT VIOLATIONS
```

### Store
```
STORE: [ITEM CATEGORY]
[Brief description]
[Pricing tiers if applicable]
How it works:
1. [Step 1]
2. [Step 2]
3. [Step 3]
⚠️ [Important caveat]
```

### Feedback / Acquisition
```
FEEDBACK: [PROMPT QUESTION]
[Large bold equipment name]
[Optional image]
QR → SCAN TO SUBMIT
```

### Skill Up
```
SKILL UP: [TECHNIQUE OR TOPIC]
🔴 Do not use until you have completed an orientation.
💧 [Tip 1]
🎯 [Tip 2]
🧯 [Tip 3]
📄 [Reference]
```

