# AI Skills

Reusable Claude Code skills for Make Nashville members. Browse the skills below and install whichever ones you want into your project.

## Available Skills

| Skill | Description |
|-------|-------------|
| [makerspace-signage-cards](skills/makerspace-signage-cards/) | Convert equipment manuals and docs into print-ready makerspace signage cards |
| [outline-publisher](skills/outline-publisher/) | Publish markdown content with images to the Make Nashville Outline wiki |
| [voice-of-make-nashville](skills/voice-of-make-nashville/) | Apply Make Nashville's voice and tone for Slack messages, announcements, and community communications |

## Web Tools

- **Signage Card Maker and card library** (`cards/`, `server/`): live at [cards.makenashville.org](https://cards.makenashville.org/), served by the Node service in `server/`. It turns card copy into print-ready signage in the Make Nashville template, with QR codes and go.makenashville.org short links. Members sign in with Slack to save cards to the shared library. Cards can come from the `makerspace-signage-cards` skill, or from any AI using the card prompt (`skills/makerspace-signage-cards/references/card-data-format.md`).
- **Voice Guide** (`voice/`): setup steps for using the `voice-of-make-nashville` skill in ChatGPT, Gemini, Claude, and other AI tools, plus a downloadable Claude skill. Live at [cards.makenashville.org/voice](https://cards.makenashville.org/voice/), served by the card library along with `voice.txt`, the skill zip, and `card-prompt.txt`. `scripts/build-site.sh` assembles these files with the card maker; the image build runs it. Run the script locally and serve `_site/` to preview.

## Run the card library locally

Needs Node 22 and Docker.

```
docker run -d --name cards-db -e POSTGRES_PASSWORD=pw -p 5432:5432 postgres:16
export DATABASE_URL=postgres://postgres:pw@localhost:5432/postgres
export PUBLIC_URL=http://localhost:3000
export SESSION_SECRET=$(openssl rand -hex 32)
export PHOTO_DIR=/tmp/card-photos
export DEV_FAKE_LOGIN=1
cd server && npm install && npm start
```

`DEV_FAKE_LOGIN=1` skips Slack sign-in (the server refuses it when `NODE_ENV=production`). `PHOTO_DIR` stores photos on disk; production uses the `CARDS_S3_*` variables, and Slack sign-in needs `SLACK_CLIENT_ID`, `SLACK_CLIENT_SECRET`, and `SLACK_TEAM_ID`. Then open http://localhost:3000.

Run the tests against the same database:

```
cd server && DATABASE_URL=postgres://postgres:pw@localhost:5432/postgres npm test
```

## Installation

This repo is private, so installing needs a GitHub account with access to the Make Nashville GitHub org, signed in to `gh` or git. Members without access can still use the voice guide and card prompt at [cards.makenashville.org](https://cards.makenashville.org/).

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
