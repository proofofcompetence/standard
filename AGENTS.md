# proofofcompetence/standard

Public repository and single source of truth for the **Proof of Competence** standard: the text of every page on https://proofofcompetence.org, the example files, the reference skills, the mark, and the version number. It is plain text. It has no build of its own.

## How this repo is used

- The private `proofofcompetence/website` repo is checked out next to this one (`../website`). Every website build copies this directory exactly as it is on disk, so an edit here shows up in the site preview without a commit.
- A task often changes both repos. Edit each in place, report changes per repo, and commit them separately: this repo first, then `website`.
- The internal design documents (why the standard exists, terminology, copy rules, brand identity, architecture) live in the private repo at `../website/.agents/skills/website-base/`. Read them before changing wording, structure or the mark. `CONTRIBUTING.md` here is the public summary of the rules that apply to this repo's files.

## Conventions

- Follow `CONTRIBUTING.md` for file layout, writing rules and terms. They are requirements, not style suggestions.
- `docs/<slug>.md` maps one-to-one to a page of the site. Adding, renaming or reordering a document also needs a change in `../website` (page registry and sync order).
- `skills/v1/<dir>/SKILL.md`: front matter `name` must be `poc-<dir>`. Adding a skill also means updating `docs/skills.md`, the README text inside `scripts/build-skills-zip.sh`, and the registry in `../website`.
- `assets/icon.svg` is the mark. Its geometry and colours are specified in the internal brand document; do not change it by eye.
- `VERSION` is the only place the version lives. Do not hard-code it elsewhere.
- This repo is public. Never add anything private: no internal notes, no secrets, nothing from `../website/.agents/`.

## Commands

- `mise run check` — validate `VERSION` and every skill's name. Run after any change.
- `mise run zip` — build `dist/proof-of-competence-skills.zip` (ignored by git).
- `mise run release` — tag the current commit `v<VERSION>`, push the tag, create a GitHub release with the zip. It changes the public repository: run it only when the user explicitly asks.
