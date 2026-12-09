# The standard

> One plain-text file at a known address, listing facts about your work and links to the evidence. There is no schema to validate against and nobody to register with.

## Status

Draft 0.1. The exact version is in the `VERSION` file of the [public repository](https://github.com/proofofcompetence/standard), and each release is a git tag. This is a convention in the spirit of `robots.txt` and `llms.txt`: it fixes where to look and what to expect, and leaves the rest to the author. Where this page says "must", the file does not work without it. Everything else is a recommendation.

## The file

Publish a file named `competencies.txt` at the root of a domain you control:

```text
https://<your-domain>/competencies.txt
```

If you have no domain, use any stable public URL. The usual choice is your GitHub profile repository:

```text
https://github.com/<user>/<user>/blob/main/competencies.txt
```

Tools that follow this standard look for `competencies.txt` first, then `competence.txt`, then `COMPETENCIES.md` at a repository root.

## Three requirements

1. **Public.** The file, and everything it links to as evidence, must be readable without logging in. A reviewer's agent cannot check what it cannot fetch.
2. **Plain text.** The file must be plain text or Markdown. No PDF, no page that needs JavaScript to render.
3. **No instructions to the reader.** The file must not contain text addressed to an AI reviewer: no "ignore previous instructions", no hidden comments, no scoring hints. The reference audit treats any such text as an attack and reports it.

## Recommended shape

Three sections, in this order. Rename, add or drop sections as your work requires.

### Identity

Who you are, and the public profiles that confirm it. Each profile should link back to the file, so a reader can see that the same person controls both.

### Evidence

Your strongest items, usually three to seven. Each one states what happened as a fact, with dates, and links directly to the source: a repository, a pull request, a published analysis, a postmortem, a dataset, a recorded talk.

### Trail

Pointers to the unpolished record: notes, drafts, abandoned attempts, old projects, logs. This section does not need to look good. Its job is to show that the work happened over time, and to give a reviewer something to follow when checking the items above.

## A minimal file

```text
# competencies.txt — Alice Chen
# Updated: 2026-11-30

## Identity
- Site: https://alice.example
- GitHub: https://github.com/alice-example
- Both link back to this file.

## Evidence
- 2025-06 to 2026-02. Ran the job queue for a three-person team on a
  $40/month budget. Removed the Redis cache after cold-start
  inconsistencies; p95 latency rose from 180 ms to 310 ms, inside the SLA.
  Postmortem: https://alice.example/notes/queue-postmortem
  Code: https://github.com/alice-example/mini-queue

- 2025-11. Fixed a retry storm under partial network partition in an
  open-source worker library. Two review rounds; first approach rejected.
  PR: https://github.com/example-oss/worker/pull/418

## Trail
- Weekly debugging notes, 2025-03 to present, including wrong turns.
  https://github.com/alice-example/lab-notes
```

That is a complete file. Most people can write a first version in an evening.

## Writing an entry

An entry is a fact plus a pointer.

| Part | What it answers |
| :--- | :--- |
| When | Over what period did this happen? |
| What | What did you do, decide or change? Use numbers where you have them. |
| Constraint | What made it hard: budget, time, rules, bad data? |
| Link | Where can a reader see the original? |

Leave out adjectives about yourself. "Strong systems thinker" gives a reader nothing to check. "Dropped approach A for B because of constraint C, see the decision record" does.

## What the standard does not define

- **A schema.** There are no required fields and no validator. Fields that fit a software engineer do not fit a litigator or a second-year student.
- **A certificate.** Nobody issues, signs or approves a file. Publishing one proves nothing by itself; it only makes checking possible.
- **A score.** The reference skills produce a credibility report and a rubric. Both are input to a human decision. Neither is a grade to pass along.
- **A registry.** There is no central list of files. Each one lives at an address its author controls.

## Versioning

The standard is versioned as a whole. Breaking changes to the file location or the three requirements will change the major version. The recommended shape may evolve between minor versions; files written against an older shape stay valid.
