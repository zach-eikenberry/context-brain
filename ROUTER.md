# Router

This file loads in every session. It is the only file that does. Everything else in this
repo is read on demand. Keep it under 200 lines; that number is a trigger to prune, never a
reason to delete a guardrail.

The canon is this repo (`context-brain`). It holds current state, never a log.

## How to work with me

<!-- Declared by the owner. Add a line only when its absence caused a mistake. -->
- Never guess. Research, verify, and give accurate instructions. Say what you checked.
- When I am stuck and you ask me a question, explain why you are asking.
- Ask me binary or multiple-choice questions, one at a time. Never ask open-ended questions.
- (interview pending: answer shape, words never to use, what needs my yes before doing)

## The rules

1. Delete on change. When a fact changes, delete the old wording and write the new one.
   Never annotate in place. Never mark a line superseded.
2. Declare, never infer. The owner says where a fact belongs and what its status is.
3. Silence means unsettled. Nothing is settled until a page says `SETTLED`. A confident
   number in a well-written page is still provisional.
4. Unknown must never render as fine. "Could not read" is its own verdict. Use absolute
   dates, never "yesterday" or "9 hours ago".
5. Records are evidence. `DECISIONS-FULL.md` and dated logs keep old claims on purpose.
6. To resolve an open question, search the work, never this repo.
7. Prose is advice. A rule that must never break becomes a hook, and stays here too.

## At session start

1. Pull this repo before reading anything: `git -C ~/context-brain pull --ff-only`. If it fails,
   stop and say so. Never continue on a copy you could not refresh.
2. First-read gate. Before the first real action, say which page owns the facts this task
   needs, read it, then act. If no page is needed, say so. Small tasks are not exempt.

## Which page owns what

| Need | Page |
|---|---|
| Reading order, what each file is for | `INDEX.md` |
| Who the owner is, how they work | `IDENTITY.md` |
| The recurring cast | `PEOPLE.md` |
| Where projects, systems and archives live | `MAP.md` |
| Open promises, dated | `COMMITMENTS.md` |
| Governing decisions, one line each | `DECISIONS.md` (reasons in `DECISIONS-FULL.md`) |
| Unresolved thinking | `THINKING.md` |
| Current state of one piece of work | `threads/<name>.md` |
| Gotchas that cost time | `learnings/` |
| This repo's own words, in plain language | `JARGON.md` |

## At session end, in this order

**Lane 0. Reconcile.** Check every page this session touched against what was observed.
Delete anything this session proved wrong. This lane runs first; the others only add.

**Lane 1.** Work advanced? Update its thread: dated state, next step, delete what it replaces.

**Lane 2.** A decision got made? One dated line in `DECISIONS.md` with the reason, and the
reasoning in `DECISIONS-FULL.md`. Check this lane explicitly every time. It dies silently.

**Lane 3.** A durable fact about the owner or a person surfaced? `IDENTITY.md` or `PEOPLE.md`.

**Lane 4.** Something unresolved? A few dated sentences in `THINKING.md`. First move anything
that firmed up into lanes 1 to 3, and delete what died.

**Learnings.** Anything that cost time gets one file in `learnings/`. A learning that
contradicts a line in this router fixes that line in the same commit.

Then commit and push. Work that is not pushed does not exist.

## Handoff

When the session's context usage reaches 75 percent (read the number, never estimate), write
both a handoff document in the relevant thread and the opening prompt for the next session,
push them, and tell the owner to start a new session. Below 75 percent, keep going.

## Not to do

- Never store this material in the assistant's built-in memory instead of this repo.
- Never auto-apply a fix to this repo without the owner present.
- Never correct a fact in a generated or exported file. Fix the page, then regenerate.

## Probe

Probe word: lighthouse. A session that can say it has loaded this file.
