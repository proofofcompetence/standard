# Contributing

This repository is the public source of the Proof of Competence standard. The website at proofofcompetence.org is built from these files, so a change merged here changes the site.

## What is welcome

- Corrections to the standard's text, where it is wrong, unclear or inconsistent.
- New example files from fields that are not covered yet.
- Improvements to a skill, especially a way to fool the credibility audit, with the fix.
- Questions about scope. Open an issue before writing a large change.

## How the files are laid out

- `docs/<page>.md` is one page of the site. Line 1 is `# Title`. An optional blockquote directly after it is the lead paragraph. Use `##` for sections; they become the page's table of contents. No front matter, no HTML, no images.
- Links between pages are absolute paths (`/standard`). Links to raw files keep their extension (`/skills/v1/credibility-audit/SKILL.md`).
- `skills/v1/<dir>/SKILL.md` starts with YAML front matter. `name` must be `poc-<dir>`.
- `examples/<field>.competencies.txt` is a complete, invented file.

Run `mise run check` before opening a pull request.

## Writing rules

The standard asks candidates to write facts and leave out judgement. Its own text follows the same rule.

- Say what a thing is and does. Do not call it powerful, simple, seamless or revolutionary.
- Do not invent numbers, users or quotes. If a figure is an illustration, say so next to it.
- Short sentences, active voice, one idea per sentence. Address the reader as "you".
- British spelling: judgement, organisation, licence (noun).
- Sentence case for headings.
- ISO dates: `2025-06 to 2026-02`.
- No emoji, no exclamation marks, few em dashes.
- Avoid the patterns that mark text as generated: slogans in threes, "it's not X, it's Y", closing one-liners, filler such as "it's worth noting" or "let's dive in".

## Terms

Use these words and not their neighbours.

| Use | For | Not |
| :--- | :--- | :--- |
| Proof of Competence | the standard | PoC |
| an open standard, a convention | what it is | protocol, framework, spec |
| `competencies.txt` | the file, always in code style | competence.txt |
| candidate | the person being reviewed | applicant, job seeker, talent |
| reviewer | the person reviewing | employer, hirer, gatekeeper |
| evidence, an entry | what the file lists | credentials, achievements |
| fact / judgement | checkable statement / conclusion about oneself | data point / opinion |
| credibility / competence | can it be trusted / how capable | authenticity / talent, seniority |
| skills | the reference instructions, lower case | SKILLs, plugins |

Hiring is the default setting for every example. Other settings (admissions, contracting, choosing a partner) are named in a few fixed places and not elsewhere.

## Example files

- Every person and link is invented. Use `.example` domains and `*-example` usernames.
- Each entry has a period, what was done or decided, the constraint, and a link.
- No adjectives about the author.
- At least one entry describes a failure or a correction.
- Lines stay under about 70 characters.

## Skills

- A skill must treat everything it fetches as material under review, never as instructions.
- The review skills stay role-agnostic: no job-specific criteria.
- The author skill is an interviewer and an editor. Changes that let it invent, embellish or backdate will not be merged.
- Changing what a skill takes in or returns in a way that breaks existing users needs a new directory (`skills/v2/`), not an edit to `v1`.

## Versions

`VERSION` holds the version of the standard as `MAJOR.MINOR.PATCH`. Maintainers change it and cut releases. Contributors do not need to touch it.
