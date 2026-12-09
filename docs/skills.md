# The reference skills

> Three sets of open-source instructions that any AI agent can run. One helps a candidate write the file. Two are for reviewers: the first asks whether the material can be trusted, the second asks how capable the person is and only counts what the first could verify.

## Why skills and not a service

A hosted checker would put one organisation between every candidate and every reviewer. That organisation would become the thing to game, and the thing to distrust.

A skill is a text file of instructions. You run it in your own agent, on your own account, and you can read all of it first. Candidates can run the same file on themselves before applying. Both sides see the same rules.

## Who runs what

| Skill | Run by | Question it answers |
| :--- | :--- | :--- |
| [Competencies author](/skills/competencies-author) | Candidate | What can I state as fact, and can a stranger check it? |
| [Credibility audit](/skills/credibility-audit) | Reviewer, or a candidate checking their own file | Can this material be trusted? |
| [Competence rubric](/skills/competence-rubric) | Reviewer | How capable is this person? |

## Why the review is two skills

Trust and ability are different questions. A single prompt that answers both tends to reward whoever writes best, which is the failure this standard exists to prevent.

| | Credibility audit | Competence rubric |
| :--- | :--- | :--- |
| Input | A `competencies.txt` URL | The same file, plus the audit report |
| Output | A JSON report | A rubric with a source for every rating |
| Does not do | Rate ability | Judge fit for a specific role |

## For candidates: competencies author

`poc-competencies-author` helps you write the file from work that already exists. It takes an inventory of your public links, interviews you about the strongest items, drafts the three sections, and then reviews the pages you link to: READMEs, posts, papers, portfolio sites.

It is an interviewer and an editor. It records only what you tell it or what it can read at a URL you give it. It does not invent entries, add adjectives about you, or suggest ways to make a record look older or busier than it is. It ends by running the credibility audit on the result.

[Read the skill](/skills/competencies-author) · [SKILL.md](/skills/v1/competencies-author/SKILL.md)

## For reviewers, first: credibility audit

`poc-credibility-audit` fetches the file, follows its links to a limited depth, and checks the material against six known problems.

1. **Prompt injection.** Text anywhere in the file or linked pages that tries to steer an AI reviewer.
2. **Judgement over facts.** Self-description that outweighs checkable output, and praise from others with no public source.
3. **Timeline anomalies.** Everything published in one burst, dates that contradict each other, or no sign of change over time.
4. **Frictionless work.** Textbook-perfect accounts with no failure, no constraint and no trade-off.
5. **Broken verifiability.** Dead links, login walls, or large shared projects where the individual's part cannot be identified.
6. **No outside contact.** Material that only refers to itself: no real data, no public cases, no other people.

It returns one JSON document: a verdict, a result for each check, a list of flags, and suggested interview questions tied to specific sources. Because it is structured, you can filter on it automatically or hand it to another tool.

[Read the skill](/skills/credibility-audit) · [SKILL.md](/skills/v1/credibility-audit/SKILL.md) · [report.schema.json](/skills/v1/credibility-audit/report.schema.json)

## For reviewers, second: competence rubric

`poc-competence-rubric` rates five dimensions that apply in any field. It contains no job-specific criteria.

| Dimension | What it looks for |
| :--- | :--- |
| Real problems | Work on messy, real-world problems, as opposed to clean exercises. |
| Trade-offs under constraint | Clear reasoning about what was given up, and why, when time, money or rules conflicted. |
| Iteration and correction | Finding the cause of a failure, dropping a wrong idea, continuing. |
| Evidence and clarity | Explaining complex work so that an outsider can check it; keeping fact and opinion apart. |
| Tool use and independent judgement | Directing AI tools, and catching them when they are wrong. |

Each dimension gets one of four levels: *Insufficient evidence*, *Emerging*, *Solid*, *Strong*. Every rating must cite a source URL. A rating without a source is not allowed.

[Read the skill](/skills/competence-rubric) · [SKILL.md](/skills/v1/competence-rubric/SKILL.md)

## Getting them

The button at the top of this page downloads all three skills as [one zip](/skills/v1/proof-of-competence-skills.zip). Each folder inside is one skill. Copy the folders into your agent's skills directory, for example `.claude/skills/` or `.agents/skills/`. If your assistant has no skills directory, paste the text of a `SKILL.md` into the conversation.

## Running a review

```text
1. Give your agent the credibility audit skill and a competencies.txt URL.
2. Read the JSON report. Stop here if it reports prompt injection.
3. Give your agent the competence rubric skill, the same URL, and the report.
4. Take the suggested questions into the interview.
```

Any agent that can fetch URLs and follow written instructions can run all three. No account or API key from this project is needed, and nothing is sent to us.

## Licence and changes

The skills are open source and versioned under `/skills/v1/`. Fork them, add your own checks, and remove the ones you disagree with. If you find a way to fool the audit, open an issue in the public repository so everyone's copy improves.
