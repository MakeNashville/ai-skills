# AI Skills

Reusable Claude Code skills for Make Nashville members. Browse the skills below and install whichever ones you want into your project.

## Available Skills

| Skill | Description |
|-------|-------------|
| [makerspace-signage-cards](skills/makerspace-signage-cards/) | Convert equipment manuals and docs into print-ready makerspace signage cards |
| [outline-publisher](skills/outline-publisher/) | Publish markdown content with images to the Make Nashville Outline wiki |
| [voice-of-make-nashville](skills/voice-of-make-nashville/) | Apply Make Nashville's voice and tone for Slack messages, announcements, and community communications |

## Web Tools

Published to [makenashville.github.io/ai-skills](https://makenashville.github.io/ai-skills/) by `scripts/build-site.sh`. Run it locally and serve `_site/` to preview.

- **Signage Card Maker** (`cards/`): turns card copy into print-ready signage in the Make Nashville template, with QR codes and go.makenashville.org short links. Cards can come from the `makerspace-signage-cards` skill, or from any AI using the card prompt (`skills/makerspace-signage-cards/references/card-data-format.md`).
- **Card Library** (`library/`): finished card sets, one JSON file per machine at `library/<area>/<name>.json`, in the card data format plus optional `title` and `area`. The card maker's **Library** button browses them and opens GitHub to submit new ones as a pull request. The build checks every file and writes `library/index.json`.
- **Voice Guide** (`voice/`): setup steps for using the `voice-of-make-nashville` skill in ChatGPT, Gemini, Claude, and other AI tools, plus a downloadable Claude skill.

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
