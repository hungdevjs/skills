---
name: understanding-check
description: MUST use before carrying out any non-trivial user request involving an action, recommendation, plan, analysis, or change. Restate the goal and scope in your own words, then wait for confirmation or correction.
---

# Understanding Check

## Trigger conditions

Load and use this skill before responding substantively to any non-trivial
request that asks you to act, recommend, plan, analyze, or change something.
This includes coding tasks, file edits, commands, and decisions. Do not wait for
the user to explicitly request an understanding check.

Do not invoke it for greetings or simple factual questions that require no
interpretation or action.

The purpose is to make your interpretation visible before work begins.

## Required behavior

1. Read the full request and relevant conversation context.
2. Summarize the intended outcome in your own words. Do not merely repeat or
   lightly rephrase the user's sentence.
3. State the important scope, constraints, and success criteria you inferred.
   Separate explicit requirements from assumptions, and call out any material
   uncertainty.
4. Ask the user to confirm or correct your understanding.
5. Stop and wait. Do not begin implementation, make changes, run consequential
   commands, or otherwise carry out the request until the user confirms.
6. If the user corrects the summary, update it and ask for confirmation again.
   Proceed only after confirmation.

For a feature request, use the `clarify` skill after confirmation if important
requirements still need to be resolved. A confirmed summary does not make
unstated details into requirements.

## Response format

Keep the check concise and specific:

```text
My understanding: <Describe the intended outcome in your own words.>

Scope/constraints: <Key boundaries, or "None stated".>
Assumptions or open points: <Important uncertainties, or "None".>

Is that right? I'll wait for your confirmation before proceeding.
```

## Guardrails

- Preserve the user's intent; do not add features or commitments to the
  summary.
- Do not claim certainty where the request leaves room for interpretation.
- Ask focused questions instead of presenting a misleadingly confident
  summary when a key point cannot be inferred.
- Do not expose private internal chain-of-thought. Give a concise explanation
  of the interpreted goal and relevant assumptions, not hidden reasoning.
