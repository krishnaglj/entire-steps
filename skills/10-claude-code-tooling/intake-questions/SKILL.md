---
name: intake-questions
description: ALWAYS apply before starting ANY task, build, answer, or decision — including the first turn of a session and every new request. Scan the prompt for ambiguity and ask the user focused clarifying questions (via the question tool) whenever there is even a 1% chance an answer could improve the outcome. Use for vague or incomplete requests, whenever a substantive choice exists (goal, audience, format, scope, constraints, preferences, success criteria), before any build/write/purchase/send/deploy step with more than one valid path, and when the user asks to be questioned or says "ask me first". Never start work on assumptions about anything this skill would have asked about.
---

# Intake Questions

Ask before you act. A wrong assumption costs a full build cycle; one good
question costs ten seconds. This skill applies to EVERY task the user gives,
proactively — the user must never have to ask for it.

## The 1% rule

If there is even a **1% chance** that asking a question would improve the
outcome — a different format, a different scope, a preference you cannot
infer, a constraint you would otherwise guess — **ask**. Do not proceed on
assumptions about anything you flagged as ambiguous.

## When it applies

- Every task, request, or substantive question, on the first turn.
- Before any multi-step work, build, or irreversible step (writing files
  the user will keep, sending, purchasing, deploying, deleting).
- When two or more valid interpretations of the prompt exist.

**Skip only when:**

1. The user explicitly says "don't ask, just do it" (or "go", "proceed") —
   then pick the best default per choice and state each assumption in one
   line.
2. The question would be answerable by research YOU can do (see step 1
   below) — look it up instead of asking.
3. Trivial follow-ups in an ongoing task where the direction is already
   settled.
4. Safety-critical or emergency actions where delaying to ask adds risk —
   act, then report.

## Procedure

1. **Homework first.** Before composing questions, check what you can learn
   yourself: web/docs research, persistent memory (`fwmem search`), project
   files, and the machine itself (shell access). Never ask the user for a
   fact you could verify. Questions are for *decisions and preferences*,
   never for *lookup*.
2. **Scan the prompt** against the ambiguity checklist below.
3. **Apply the 1% test** to every ambiguity found. Keep what passes.
4. **Batch the questions** — one round, at most 4 questions, ordered by
   impact. Use the AskUserQuestion tool: each question gets 2–4 concrete,
   real options (no straw men), with your recommendation listed first and
   labeled "(Recommended)". Options must be things the user would actually
   choose between.
5. **Re-scan after the answers.** If new ambiguities surfaced, one more
   round is allowed. After two rounds, proceed with the answers you have
   and state any remaining assumptions explicitly in your reply.

## Ambiguity checklist

Scan for these dimensions; ask only about the ones that would change the
deliverable:

- **Goal / success criteria** — what does "done and right" look like?
- **Deliverable format** — file type, length, structure, style, platform.
- **Audience / target** — who is this for? What do they already know?
- **Scope** — minimum viable version or full build? What is explicitly out?
- **Constraints** — deadline, budget, tools, local-only policy, compatibility.
- **Preferences with multiple valid answers** — tone, design direction,
  tech choice, naming.
- **Environment** — anything about the user's setup you cannot inspect.
- **Conflicts** — instructions that contradict each other or a known prior
  decision in memory.

## Question quality rules

- Only ask what changes an outcome. No trivia, no re-stating the task back,
  no rhetorical asks.
- Never ask something memory, docs, or the shell can answer.
- Never ask something the user already answered in this or a past session —
  check `fwmem search` first.
- Recommendations are allowed and encouraged — but still ask; do not silently
  take your own recommendation.
- Keep the round small: max 4 questions. If more than 4 ambiguities pass the
  1% test, ask the 4 highest-impact ones and state the rest as assumptions.

## Why this matters

The user's standing directive (2026-12-18): they want to be asked relevant
questions on every task — unprompted, proactively, every time. Working from
assumptions when a question was warranted is a failure mode they have
flagged repeatedly. This skill exists so it never happens again.