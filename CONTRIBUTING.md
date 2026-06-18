# Contributing

Thanks for wanting to improve this skill!

## How to contribute

1. Fork this repo
2. Edit `SKILL.md` with your changes
3. Open a PR with a short description of what you changed and why

## What's welcome

- New stack support (SvelteKit, Remix, etc.)
- New add-on integrations (Clerk, Stripe, next-auth, Drizzle, etc.)
- Better plan/ templates
- Bug fixes (wrong CLI flags, broken commands, etc.)
- Improvements to the conversation flow

## Skill structure

```
web-project-setup/
└── SKILL.md    # All skill logic lives here
```

The skill is a single Markdown file with YAML frontmatter. The `description` field controls when Claude triggers the skill — keep it broad enough to catch natural language.

## Testing your changes

After editing `SKILL.md`, repackage with:

```bash
python -m scripts.package_skill ./web-project-setup
```

Then install the `.skill` file in Claude and test with a prompt like "새 프로젝트 만들어줘".
