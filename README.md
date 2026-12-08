# AI Skills

Reusable Claude Code skills for Make Nashville members. Browse the skills below and install whichever ones you want into your project.

## Available Skills

| Skill | Description |
|-------|-------------|
| [makerspace-signage-cards](skills/makerspace-signage-cards/) | Convert equipment manuals and docs into print-ready makerspace signage cards |
| [outline-publisher](skills/outline-publisher/) | Publish markdown content with images to the Make Nashville Outline wiki |
| [voice-of-make-nashville](skills/voice-of-make-nashville/) | Apply Make Nashville's voice and tone for Slack messages, announcements, and community communications |

## Web Tools

The Signage Card Maker, the shared card library, and the voice guide live at [cards.makenashville.org](https://cards.makenashville.org/) (voice guide at [/voice](https://cards.makenashville.org/voice/)). Their code is in [MakeNashville/card-library](https://github.com/MakeNashville/card-library), which copies the voice skill and the card prompt (`skills/makerspace-signage-cards/references/card-data-format.md`) from this repo when it builds, so edits here reach the site within a day.

## Installation

Each skill is its own plugin in the `make-nashville` marketplace. In Claude Code, install the ones you want:

```
/plugin install makerspace-signage-cards --marketplace MakeNashville/ai-skills
/plugin install outline-publisher --marketplace MakeNashville/ai-skills
/plugin install voice-of-make-nashville --marketplace MakeNashville/ai-skills
```

On Claude Code older than 2.1.275, add the marketplace first, then install by name:

```
/plugin marketplace add MakeNashville/ai-skills
/plugin install makerspace-signage-cards@make-nashville
```

Get updates with `/plugin marketplace update make-nashville`. Remove a skill with `/plugin uninstall <name>`.

## Adding a New Skill

1. Create a directory under `skills/` with a `SKILL.md` (with `name` and `description` frontmatter) and optional `references/` subdirectory
2. Add a plugin entry to `.claude-plugin/marketplace.json`
3. Add the skill to the table and install list in this README
4. Run `claude plugin validate --strict .` (CI runs this on every push and PR)
