---
name: makerspace-signage-cards
description: "Convert equipment manuals, documentation, or informal notes into structured makerspace signage cards (orientation, before-every-use, after-every-use, before-and-after-every-use, maintenance, safety, store, feedback, skill-up, captain & guild). Use this skill whenever someone wants to create machine signs, equipment cards, shop signage, maintenance schedules, safety cards, or orientation guides for a makerspace, hackerspace, workshop, or shared fabrication space. Also trigger when the user uploads a PDF manual, spec sheet, or equipment documentation and wants to extract key info into printable card format. Trigger on phrases like 'make a card for', 'create signage for', 'write an orientation card', 'maintenance card', 'safety sign', or references to the MakeNashville card system."
---

# Makerspace Signage Card Creator

Turn equipment manuals, documentation, spec sheets, or informal notes into concise, print-ready signage cards for a shared workshop environment.

## Overview

This skill takes source material about a piece of equipment — manuals, PDFs, spec sheets, web pages, or just a user's knowledge — and produces card copy organized into the standard card types used in makerspace signage systems. The output is concise, action-oriented text formatted for physical cards that will be posted at machine stations.

Before writing any card copy, read `references/card-design-guide.md` for the full card type definitions, color system, layout anatomy, writing style rules, and placeholder templates.

All card copy must be written in the Make Nashville voice. Invoke the `voice-of-make-nashville` skill (via the Skill tool) for the full voice and tone guide. The key voice principles for cards:

- **Friendly. Direct. Competent. Slightly nerdy.** No corporate speak, no buzzwords, no patronizing explanations.
- **Plain language over jargon.** Define acronyms. Assume mixed skill levels.
- **Safety tone is calm, clear, non-shaming, and direct.** Never mock unsafe behavior. Emphasize PPE. Encourage asking a shop lead if uncertain.
- **"Here's how you'd actually do this in the shop" framing.** Cards reflect how this specific space works, not generic instructions.
- **Accessible.** Avoid ableist language. Use clear step sequencing. No emoji spam (emoji prefixes on card lines are functional, not decorative).

---

## Workflow

### Step 1: Identify the Equipment and Source Material

Determine what machine or area the cards are for. The user may provide:

- An uploaded PDF manual or spec sheet
- A URL to a product page or documentation
- Informal notes, bullet points, or verbal description
- Nothing yet — they may just name the machine

If source material is provided, read it thoroughly. Extract:
- Setup and operating procedures
- Safety warnings and required PPE
- Maintenance schedules (what tasks, at what intervals)
- Consumables and supplies needed
- Common failure modes and troubleshooting
- File formats, software, or connectivity info (for digital fabrication tools)
- Specifications that affect usage (bed size, material compatibility, power requirements)

If the source material is a URL, use `WebFetch` to retrieve it. If it's a product name, use `WebSearch` to find the manufacturer's documentation and support pages. Prioritize the manufacturer's official manual and support documentation over third-party reviews.

### Step 2: Ask Clarifying Questions

Don't assume; ask. The goal is to produce cards that reflect how *this specific shop* uses the equipment, not generic instructions. Use the `AskUserQuestion` tool for bounded questions with discrete options, and prose questions inline for open-ended ones.

**Always ask:**

1. **Which card types do you need?** (Orientation, Before Every Use, After Every Use, Before & After Every Use, Weekly/Monthly/Quarterly Maintenance, Safety, Store, Feedback, Skill Up, Captain & Guild — or all of them)
2. **What's the Slack channel** for this equipment area? (e.g., #3dprint, #laser-maintenance, #woodshop)
3. **Are there any shop-specific rules** that differ from the manufacturer's recommendations? (e.g., "we don't allow ABS on these printers" or "always use the dust collector even though the manual says it's optional")
4. **What QR code URL** should the card point to? (e.g., go.makenashville.org/[shortlink])

**Ask if relevant:**

- What consumables are member-supplied vs. shop-supplied?
- Are there orientation prerequisites? (e.g., "must complete laser orientation before using")
- Are there usage limits? (e.g., max printers per member, time limits)
- Is there specific software members should use? (e.g., OrcaSlicer, LightBurn)
- Any known quirks or gotchas with this specific unit? (e.g., "the bed leveling is finicky on printer #3")
- What PPE is required beyond manufacturer recommendations?
- Who handles repairs — members encouraged to fix, or hands-off and report only?

### Step 3: Draft the Card Copy

Write card copy following the style rules in `references/card-design-guide.md`:

- **One sentence per point.** Lead with an action verb.
- **Emoji prefix** on each line for visual scanning. The emoji is the bullet; do not put a hyphen, asterisk, or other list marker in front of it.
- **3–6 points per card.** If you have more, split across cards or prioritize ruthlessly.
- **Declarative and imperative.** "Clean the bed" not "You should make sure to clean the bed."
- **No jargon without context.** If a term is necessary (e.g., "IPA" for isopropyl alcohol), spell it out on first use or parenthetically.
- **Footer notes** in italics for soft guidance, Slack channels, or encouragement. These should feel collaborative and inviting, not institutional. Good: "Questions? Drop into #woodshop or grab a shop lead." Not: "For further assistance, please contact a designated shop representative."

For maintenance cards, determine the right cadence by looking at the manufacturer's recommended intervals. Map tasks to weekly, monthly, or quarterly as appropriate. Not every machine needs all three — a simple tool might only need a weekly card.

For safety cards, lead with the most critical rule. Use the red card format with large text, and bold only the key words with `**double asterisks**`. These should be readable from several feet away.

### Step 4: Present and Iterate

Present all drafted cards in a single response, clearly separated by card type. After each card, note your reasoning — why you included certain tasks, what you pulled from the manual vs. inferred, and anything you're unsure about.

Ask the user to review and flag:
- Anything missing from their shop experience
- Anything too detailed or unnecessary for a card (remember: the card is a summary, the QR code links to full documentation)
- Ordering — the most important point should come first on each card
- Tone — should match the Make Nashville voice (friendly, direct, competent, slightly nerdy; never corporate or patronizing)

Iterate until the user is satisfied. Each revision should tighten copy, not expand it. If a card is getting long, suggest splitting it or moving detail to the linked documentation.

### Step 5: Publish Wiki Copy and Create Short URLs

After the user approves the card copy, publish the wiki page and create short URLs.

#### Wiki Page

If the user wants wiki copy (published to Outline), use the `outline-publisher` skill to publish the page. The wiki page is the long-form version of the card content, linked via QR code.

#### Short URLs via Shlink

Create short URLs for each card using the Shlink API at `go.makenashville.org`. The API key is in the `SHLINK_API_KEY` environment variable.

**Create a short URL:**
```bash
curl -s -X POST "https://go.makenashville.org/rest/v3/short-urls" \
  -H "X-Api-Key: ${SHLINK_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "longUrl": "https://wiki.makenashville.org/s/shops/electronics-lab",
    "customSlug": "electronics-lab",
    "title": "Electronics Lab",
    "crawlable": true,
    "forwardQuery": false
  }'
```

**Slug conventions:**
- Area overview: `[area-slug]` (e.g., `electronics-lab`)
- Cleanup/after-use: `[area-slug]-cleanup` (e.g., `electronics-cleanup`)
- Safety: `[area-slug]-safety` (e.g., `electronics-safety`)
- Maintenance: `[area-slug]-maintenance` (e.g., `laser-maintenance`)

If a slug already exists, the API returns the existing short URL. Check `longUrl` in the response and update it if the target has changed.

**Check if a slug exists:**
```bash
curl -s "https://go.makenashville.org/rest/v3/short-urls/[slug]" \
  -H "X-Api-Key: ${SHLINK_API_KEY}"
```

Once the short URLs are created, update the QR URL references in the card copy with the confirmed `go.makenashville.org/[slug]` URLs.

### Step 6: Generate the Printable Cards

The Signage Card Maker at https://cards.makenashville.org/ lays out the cards in the Make Nashville template, generates the QR codes, and prints to Letter paper or PDF. Hand the approved copy off as card data in the format described in `references/card-data-format.md` (read it before writing the JSON; it covers every field, the bullet and bold rules, and the orientation notice). That same file is the prompt members paste into other AI tools, so keep it the single source for the format.

Give the user a one-click link: base64url-encode the UTF-8 JSON (no padding) and append it as `#data=`:

```bash
python3 -c 'import base64,json,sys; print("https://cards.makenashville.org/edit/#data=" + base64.urlsafe_b64encode(json.dumps(json.load(sys.stdin), ensure_ascii=False).encode()).decode().rstrip("="))' < cards.json
```

The site needs a Make Nashville Slack sign-in; the link survives it. Also show the JSON so the user can bring it in with **Import cards** on the **Browse library** page if the link is too long for their chat or email (that saves it to the shared library as a new set). In the card maker they can tweak wording, reorder cards, then **Print / Save PDF** (Letter, no margins, background graphics on). Ask the user to spot-check ordering and tone in the preview before printing. Once the cards are final, suggest saving them to the shared library with **Save to library**.

## Key Principles

**Cards are not manuals.** A card is a quick reference at the point of use. It answers "what do I do right now?" not "how does this machine work?" The QR code bridges to deeper documentation.

**Write for the person standing at the machine.** They're holding material, wearing safety glasses, maybe a little impatient. Every word must earn its place.

**Safety is non-negotiable, everything else is guidance.** Safety cards use large text, red backgrounds, and imperative language. But even safety copy should be calm, clear, and non-shaming per the Make Nashville voice. "Wear safety glasses -- flying debris risk" not "FAILURE TO WEAR EYE PROTECTION MAY RESULT IN INJURY." Other card types can be friendlier in tone.

**Maintenance tasks should be completable by any oriented member.** If a task requires specialized knowledge, note that on the card ("Ask a shop lead for help with this step") or move it to a quarterly/annual schedule handled by leads.

**When in doubt, ask.** It's better to ask one more clarifying question than to produce a card with wrong information that gets laminated and posted for six months.

---

## Common Pitfalls

- **Too many points.** If an orientation card has 12 bullet points, nobody reads it. Cut to 6 or split into Orientation + After Every Use.
- **Passive voice.** "The bed should be cleaned" → "Clean the bed."
- **Assuming knowledge.** Not everyone knows what "tramming" means. Use plain language or add a brief parenthetical.
- **Forgetting the footer.** The Slack channel callout and friendly reminder are part of the system — they create a feedback loop.
- **Generic safety.** "Be careful" is useless. "Wear safety glasses -- flying debris risk" is actionable.
- **Corporate tone.** Cards that read like compliance documents get ignored. Write like a knowledgeable friend showing someone the ropes, not a legal department covering liability.
- **Shaming language.** "Don't be the person who..." or "Obviously you should..." alienates people. Keep it direct and non-judgmental.
