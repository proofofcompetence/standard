# Proof of Competence

An open standard for showing, and checking, what a person can actually do.

Producing a convincing claim about yourself now costs almost nothing. Checking one still costs hours. This standard closes that gap from both sides: candidates publish facts and links to evidence in one plain-text file, `competencies.txt`, and reviewers check it with open-source skills they run in their own AI agent. It was written for hiring, and it works wherever someone has to judge work they did not see.

Read it at **https://proofofcompetence.org**. This repository is the source of everything published there.

## What is here

| Path | Contents |
| :--- | :--- |
| `docs/` | The standard and its guides, one Markdown file per page of the site |
| `examples/` | Sample `competencies.txt` files from four fields |
| `skills/v1/` | The reference skills: `competencies-author` (for candidates), `credibility-audit` and `competence-rubric` (for reviewers) |
| `assets/` | The mark |
| `VERSION` | The version of the standard. Each release is the git tag `v<VERSION>` |
| `scripts/` | `build-skills-zip.sh`, which packs every skill into one archive |

## Using the skills

Download the zip from the [latest release](https://github.com/proofofcompetence/standard/releases) or from [the site](https://proofofcompetence.org/skills), and copy the folders into your agent's skills directory (for example `.claude/skills/` or `.agents/skills/`). Each skill is a plain `SKILL.md`; you can also paste its text into any AI assistant.

Nothing here needs an account, and nothing is sent to this project.

## Contributing

Corrections, new examples from other fields, and ways to fool the credibility audit are all welcome. Read [CONTRIBUTING.md](./CONTRIBUTING.md) first: this project holds its own text to the rule it sets for candidates.

## Maintaining

```bash
mise run check
```

```bash
mise run zip
```

`mise run release` tags the current commit as `v<VERSION>`, pushes the tag and publishes a GitHub release with the zip attached. Edit `VERSION`, commit and push before running it.
