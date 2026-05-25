# AI Skills

Reusable Claude Code skills for Make Nashville members. Browse the skills below and install whichever ones you want into your project.

## Available Skills

| Skill | Description |
|-------|-------------|
| [makerspace-signage-cards](skills/makerspace-signage-cards/) | Convert equipment manuals and docs into print-ready makerspace signage cards |
| [outline-publisher](skills/outline-publisher/) | Publish markdown content with images to the Make Nashville Outline wiki |
| [voice-of-make-nashville](skills/voice-of-make-nashville/) | Apply Make Nashville's voice and tone for Slack messages, announcements, and community communications |

## Installation

Clone this repo somewhere persistent, then symlink the skill folders you want into your project's `.claude/skills/` directory:

```bash
git clone https://github.com/MakeNashville/ai-skills.git
mkdir -p /path/to/your-project/.claude/skills
ln -s "$(pwd)/ai-skills/skills/makerspace-signage-cards" \
  /path/to/your-project/.claude/skills/makerspace-signage-cards
```

Symlinking (rather than copying) means updates to the marketplace propagate to every project that uses it. To remove a skill, delete the symlink.

## Adding a New Skill

1. Create a directory under `skills/` with a `SKILL.md` and optional `references/` subdirectory
2. Add an entry to `manifest.json`
3. Update the skills table in this README
