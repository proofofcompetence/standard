# For reviewers

> Your part of the trade is to do the checking, with tools you control. A candidate who publishes evidence has done their share. Reading it is yours.

## Who this is for

Mostly, people who hire: hiring managers, interviewers, recruiters, founders, and the engineers who build screening agents for them. The same applies to anyone deciding whether another person can do the work: a professor choosing students, a client choosing a contractor, someone choosing a business partner. This page calls all of them reviewers, and uses hiring for its examples.

## Four obligations

### 1. Read what is published before asking for more

If a candidate has a `competencies.txt`, read it, or have your agent read it, before assigning a take-home project or scheduling a fourth round. Asking someone to prove from scratch what they have already documented wastes their time. It also wastes yours, since the documented record is harder to fake than a weekend exercise.

Being the one who pays does not remove this obligation. You need a person who can do the job, and a process that only makes demands will lose the candidates who have other offers.

### 2. Own the judge

Never run an evaluation prompt that a candidate supplies. Never let the material under review tell your tools how to review it.

Use the open [reference skills](/skills), or your own prompts, inside an agent you control. The skills are open so that you can read every line before trusting them, and change the parts you disagree with.

### 3. Check credibility first, competence second

These are separate questions and should be answered separately.

- **Credibility:** can this material be trusted? Are the claims facts or self-description? Do the links work? Does the timeline hold together? Does anything try to manipulate the reader?
- **Competence:** given what can be trusted, how capable is this person?

If you ask both at once, good writing gets mistaken for good work. Run the [credibility audit](/skills/credibility-audit) first, and pass its output to the [competence rubric](/skills/competence-rubric), which discounts whatever the audit could not verify.

### 4. Use the result to ask questions

The output of an audit is a set of leads. Do not treat it as a decision, even when it is favourable.

Have your agent pull two or three specific decisions out of the evidence, and open the interview with them: "You removed the cache because of cold-start inconsistency. If the latency target got five times tighter tomorrow, what breaks first?" Someone who did the work will have a lot to say. Someone who did not will run out of answers within a few minutes.

Those few minutes are the cheapest strong check available, and you can only run them after reading the file.

## Three ways to start

**By hand, no setup.** Open the skill text, paste it into the AI assistant you already use, and give it the candidate's `competencies.txt` URL.

**In an agent.** [Download the skills](/skills) and install the two reviewer skills in your coding agent or internal screening agent. Run the audit, feed its JSON to the rubric, then compare the result with your own job requirements.

**Forked.** Copy the skills and add your own red lines and dimensions. The standard has no objection; the skills are a reference and you are free to diverge from them.

## What the skills leave to you

The rubric is role-agnostic on purpose. It rates how a person handles real problems, trade-offs and mistakes, and says nothing about whether they know your stack, your market or your jurisdiction. Fit for a specific role is your call, and your job description is the place to define it.

## What you can ask of candidates

You may reasonably ask for a `competencies.txt`, and decline to review material that hides instructions for your tools. You may also discount anything you cannot verify.

In return, tell candidates that you follow this standard and which tools you run. A process they can inspect is one they can prepare for honestly.
